extends Node
## Local game-pack manager. Packages are validated before extraction.
## Initial importer accepts declarative assets/data only; it never executes pack scripts.

signal library_changed
signal operation_finished(success: bool, message: String)

const GAMES_DIR := "user://games"
const FORMAT_VERSION := 1
const MAX_PACKAGE_FILES := 2000
const MAX_PACKAGE_BYTES := 128 * 1024 * 1024
const ID_PATTERN := "^[a-z0-9]+(?:-[a-z0-9]+)*$"
var current_game_id := ""
var current_level_index := 0

func _ready() -> void:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(GAMES_DIR))
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("user://saves"))
	_install_bundled_games()

func _install_bundled_games() -> void:
	# First launch: install the playable 2D packs embedded by the Android build.
	var bundled := [
		"pixel-hero.tata-game",
		"super-pixel-adventure.tata-game",
		"snake-classic.tata-game",
		"tata-adventure.tata-game"
	]
	for package_name in bundled:
		var source_path := "res://bundled_games".path_join(package_name)
		if not FileAccess.file_exists(source_path):
			continue
		var game_id := package_name.trim_suffix(".tata-game")
		if FileAccess.file_exists(GAMES_DIR.path_join(game_id).path_join("manifest.json")):
			continue
		var temp_path := "user://".path_join(package_name)
		var output := FileAccess.open(temp_path, FileAccess.WRITE)
		if output == null:
			push_warning("Tidak dapat menyalin paket game bawaan: " + package_name)
			continue
		output.store_buffer(FileAccess.get_file_as_bytes(source_path))
		output.close()
		install_from_tata_game(temp_path)
		DirAccess.remove_absolute(ProjectSettings.globalize_path(temp_path))

func get_installed_games() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	var dir := DirAccess.open(GAMES_DIR)
	if dir == null:
		return result
	dir.list_dir_begin()
	var item := dir.get_next()
	while item != "":
		if dir.current_is_dir() and not item.begins_with("."):
			var manifest_path := GAMES_DIR.path_join(item).path_join("manifest.json")
			if FileAccess.file_exists(manifest_path):
				var parsed := _read_manifest(manifest_path)
				if parsed.get("ok", false):
					result.append(parsed["manifest"])
		item = dir.get_next()
	dir.list_dir_end()
	result.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return str(a.get("title", a.get("id", ""))).to_lower() < str(b.get("title", b.get("id", ""))).to_lower()
	)
	return result

func install_from_tata_game(tata_path: String) -> bool:
	if tata_path.get_extension().to_lower() != "tata-game":
		return _finish(false, "Format tidak didukung. Pilih file .tata-game.")
	if not FileAccess.file_exists(tata_path):
		return _finish(false, "File paket tidak ditemukan.")
	var reader := ZIPReader.new()
	var open_error := reader.open(tata_path)
	if open_error != OK:
		return _finish(false, "File .tata-game tidak valid atau rusak.")
	var files := reader.get_files()
	if files.is_empty() or files.size() > MAX_PACKAGE_FILES:
		reader.close()
		return _finish(false, "Jumlah file paket tidak valid.")
	if not files.has("manifest.json"):
		reader.close()
		return _finish(false, "manifest.json tidak ditemukan.")
	var total_bytes := 0
	for file_name in files:
		var normalized_name := file_name.trim_suffix("/")
		if not _is_safe_relative_path(normalized_name):
			reader.close()
			return _finish(false, "Paket berisi jalur file yang tidak aman.")
		if file_name.ends_with("/"):
			continue
		var bytes := reader.read_file(file_name)
		total_bytes += bytes.size()
		if total_bytes > MAX_PACKAGE_BYTES:
			reader.close()
			return _finish(false, "Ukuran paket melewati batas 128 MB.")
	var manifest_bytes := reader.read_file("manifest.json")
	var json := JSON.new()
	if json.parse(manifest_bytes.get_string_from_utf8()) != OK or not json.data is Dictionary:
		reader.close()
		return _finish(false, "Manifest bukan JSON yang valid.")
	var manifest: Dictionary = json.data
	var validation := _validate_manifest(manifest)
	if not validation["ok"]:
		reader.close()
		return _finish(false, validation["message"])
	var game_id := str(manifest["id"])
	var final_path := GAMES_DIR.path_join(game_id)
	if DirAccess.dir_exists_absolute(ProjectSettings.globalize_path(final_path)):
		reader.close()
		return _finish(false, "Game sudah terpasang. Hapus versi lama sebelum memasang ulang.")
	var staging := GAMES_DIR.path_join("." + game_id + ".installing")
	var staging_abs := ProjectSettings.globalize_path(staging)
	_remove_directory(staging_abs)
	var make_error := DirAccess.make_dir_recursive_absolute(staging_abs)
	if make_error != OK:
		reader.close()
		return _finish(false, "Folder sementara tidak dapat dibuat.")
	for file_name in files:
		if file_name.ends_with("/"):
			continue
		var destination := staging.path_join(file_name)
		var destination_abs := ProjectSettings.globalize_path(destination)
		var parent_abs := destination_abs.get_base_dir()
		if DirAccess.make_dir_recursive_absolute(parent_abs) != OK:
			reader.close()
			_remove_directory(staging_abs)
			return _finish(false, "Folder isi paket gagal dibuat.")
		var output := FileAccess.open(destination, FileAccess.WRITE)
		if output == null:
			reader.close()
			_remove_directory(staging_abs)
			return _finish(false, "File paket gagal ditulis.")
		output.store_buffer(reader.read_file(file_name))
		output.close()
	reader.close()
	var entry_path := staging.path_join(str(manifest["entry_scene"]))
	if not FileAccess.file_exists(entry_path):
		_remove_directory(staging_abs)
		return _finish(false, "Scene utama yang tercantum di manifest tidak ditemukan.")
	for level_info in manifest.get("levels", []):
		var level_scene := staging.path_join(str(level_info.get("scene", "")))
		if not FileAccess.file_exists(level_scene):
			_remove_directory(staging_abs)
			return _finish(false, "File level kampanye tidak ditemukan: " + str(level_info.get("scene", "")))
	if manifest.has("banner") and not str(manifest.get("banner", "")).is_empty():
		if not FileAccess.file_exists(staging.path_join(str(manifest["banner"]))):
			_remove_directory(staging_abs)
			return _finish(false, "File banner game tidak ditemukan.")
	for preview_path in manifest.get("previews", []):
		if not FileAccess.file_exists(staging.path_join(str(preview_path))):
			_remove_directory(staging_abs)
			return _finish(false, "File preview game tidak ditemukan: " + str(preview_path))
	var rename_error := DirAccess.rename_absolute(staging_abs, ProjectSettings.globalize_path(final_path))
	if rename_error != OK:
		_remove_directory(staging_abs)
		return _finish(false, "Pemasangan gagal saat memindahkan paket.")
	library_changed.emit()
	return _finish(true, "Game " + str(manifest["title"]) + " berhasil dipasang.")

func play_game(game_id: String, selected_level: int = -1) -> bool:
	if not _is_valid_id(game_id):
		return _finish(false, "ID game tidak valid.")
	var game_path := GAMES_DIR.path_join(game_id)
	var manifest_result := _read_manifest(game_path.path_join("manifest.json"))
	if not manifest_result.get("ok", false):
		return _finish(false, "Manifest game tidak dapat dibaca.")
	var manifest: Dictionary = manifest_result["manifest"]
	var content_type := str(manifest.get("content_type", "2d"))
	if content_type != "2d":
		return _finish(false, "Jenis game tidak didukung.")
	var data_path := game_path.path_join(str(manifest.get("entry_scene", "")))
	if not FileAccess.file_exists(data_path):
		return _finish(false, "Data level game tidak ditemukan.")
	current_game_id = game_id
	var unlocked_level := get_unlocked_level(game_id)
	current_level_index = unlocked_level if selected_level < 0 else clampi(selected_level, 0, unlocked_level)
	var runtime_scene := "res://scenes/game_center/game_runtime.tscn"
	match str(manifest.get("game_mode", "")):
		"snake":
			runtime_scene = "res://scenes/game_center/snake_classic.tscn"
	var runtime_error := get_tree().change_scene_to_file(runtime_scene)
	if runtime_error != OK:
		return _finish(false, "Runtime game gagal dibuka: " + error_string(runtime_error))
	return true

func get_unlocked_level(game_id: String) -> int:
	var save_path := "user://saves/%s.json" % game_id
	if not FileAccess.file_exists(save_path):
		return 0
	var file := FileAccess.open(save_path, FileAccess.READ)
	if file == null:
		return 0
	var parsed := JSON.new()
	if parsed.parse(file.get_as_text()) != OK or not parsed.data is Dictionary:
		return 0
	return maxi(0, int(parsed.data.get("unlocked_level", 0)))

func save_campaign_progress(game_id: String, unlocked_level: int, completed: bool = false) -> void:
	if not _is_valid_id(game_id):
		return
	var path := "user://saves/%s.json" % game_id
	var current := get_unlocked_level(game_id)
	var data := {"unlocked_level": maxi(current, unlocked_level), "completed": completed, "updated_at": Time.get_unix_time_from_system()}
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file != null:
		file.store_string(JSON.stringify(data, "  "))
		file.close()

func get_wallet_coins() -> int:
	var path := "user://saves/wallet.json"
	if not FileAccess.file_exists(path):
		return 0
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return 0
	var parsed := JSON.new()
	if parsed.parse(file.get_as_text()) != OK or not parsed.data is Dictionary:
		return 0
	return maxi(0, int(parsed.data.get("coins", 0)))

func get_owned_cosmetics() -> Array:
	var path := "user://saves/cosmetics.json"
	if not FileAccess.file_exists(path):
		return ["red"]
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return ["red"]
	var parsed := JSON.new()
	if parsed.parse(file.get_as_text()) != OK or not parsed.data is Dictionary:
		return ["red"]
	var owned: Array = parsed.data.get("owned", ["red"])
	if not owned.has("red"):
		owned.append("red")
	return owned

func get_equipped_car_color() -> String:
	var path := "user://saves/cosmetics.json"
	if not FileAccess.file_exists(path):
		return "red"
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return "red"
	var parsed := JSON.new()
	if parsed.parse(file.get_as_text()) != OK or not parsed.data is Dictionary:
		return "red"
	return str(parsed.data.get("equipped", "red"))

func purchase_cosmetic(item_id: String, price: int) -> bool:
	var prices := {"blue": 50, "green": 75, "gold": 120, "purple": 150}
	if not prices.has(item_id) or int(prices[item_id]) != price:
		return false
	var owned := get_owned_cosmetics()
	if owned.has(item_id):
		return equip_cosmetic(item_id)
	if get_wallet_coins() < price:
		return false
	var wallet_path := "user://saves/wallet.json"
	var wallet_file := FileAccess.open(wallet_path, FileAccess.WRITE)
	if wallet_file == null:
		return false
	wallet_file.store_string(JSON.stringify({"coins": get_wallet_coins() - price}, "  "))
	wallet_file.close()
	owned.append(item_id)
	return _save_cosmetics(owned, item_id)

func equip_cosmetic(item_id: String) -> bool:
	var owned := get_owned_cosmetics()
	if not owned.has(item_id):
		return false
	return _save_cosmetics(owned, item_id)

func _save_cosmetics(owned: Array, equipped: String) -> bool:
	var file := FileAccess.open("user://saves/cosmetics.json", FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify({"owned": owned, "equipped": equipped}, "  "))
	file.close()
	return true


func get_owned_character_skins() -> Array:
	var file := FileAccess.open("user://saves/character_skins.json", FileAccess.READ)
	if file == null:
		return ["default"]
	var parsed := JSON.new()
	if parsed.parse(file.get_as_text()) != OK or not parsed.data is Dictionary:
		return ["default"]
	var owned: Array = parsed.data.get("owned", ["default"])
	if not owned.has("default"):
		owned.append("default")
	return owned

func get_equipped_character_skin() -> String:
	var file := FileAccess.open("user://saves/character_skins.json", FileAccess.READ)
	if file == null:
		return "default"
	var parsed := JSON.new()
	if parsed.parse(file.get_as_text()) != OK or not parsed.data is Dictionary:
		return "default"
	return str(parsed.data.get("equipped", "default"))

func purchase_character_skin(item_id: String, price: int) -> bool:
	var prices := {"ocean": 60, "forest": 90, "royal": 140, "sunset": 180}
	if not prices.has(item_id) or int(prices[item_id]) != price:
		return false
	var owned := get_owned_character_skins()
	if owned.has(item_id):
		return equip_character_skin(item_id)
	if get_wallet_coins() < price:
		return false
	var wallet := FileAccess.open("user://saves/wallet.json", FileAccess.WRITE)
	if wallet == null:
		return false
	wallet.store_string(JSON.stringify({"coins": get_wallet_coins() - price}, "  "))
	wallet.close()
	owned.append(item_id)
	return _save_character_skins(owned, item_id)

func equip_character_skin(item_id: String) -> bool:
	if not get_owned_character_skins().has(item_id):
		return false
	return _save_character_skins(get_owned_character_skins(), item_id)

func _save_character_skins(owned: Array, equipped: String) -> bool:
	var file := FileAccess.open("user://saves/character_skins.json", FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify({"owned": owned, "equipped": equipped}, "  "))
	file.close()
	return true

func claim_level_reward(game_id: String, level_index: int, reward: int) -> int:
	if not _is_valid_id(game_id) or reward <= 0:
		return 0
	var claims_path := "user://saves/reward_claims.json"
	var claims: Dictionary = {}
	if FileAccess.file_exists(claims_path):
		var claims_file := FileAccess.open(claims_path, FileAccess.READ)
		if claims_file != null:
			var claims_json := JSON.new()
			if claims_json.parse(claims_file.get_as_text()) == OK and claims_json.data is Dictionary:
				claims = claims_json.data
	var claim_id := "%s:%d" % [game_id, level_index]
	if bool(claims.get(claim_id, false)):
		return 0
	var wallet_path := "user://saves/wallet.json"
	var new_balance := get_wallet_coins() + reward
	var wallet_output := FileAccess.open(wallet_path, FileAccess.WRITE)
	if wallet_output == null:
		return 0
	wallet_output.store_string(JSON.stringify({"coins": new_balance}, "  "))
	wallet_output.close()
	claims[claim_id] = true
	var claims_output := FileAccess.open(claims_path, FileAccess.WRITE)
	if claims_output == null:
		return 0
	claims_output.store_string(JSON.stringify(claims, "  "))
	claims_output.close()
	return reward

func remove_game(game_id: String) -> bool:
	if not _is_valid_id(game_id):
		return _finish(false, "ID game tidak valid.")
	var target := GAMES_DIR.path_join(game_id)
	var target_abs := ProjectSettings.globalize_path(target)
	if not DirAccess.dir_exists_absolute(target_abs):
		return _finish(false, "Game tidak ditemukan.")
	var result := _remove_directory(target_abs)
	if result != OK:
		return _finish(false, "Game tidak dapat dihapus.")
	library_changed.emit()
	return _finish(true, "Game berhasil dihapus. Data simpanan akan dipisahkan dari folder paket pada sistem save mendatang.")

func _validate_manifest(manifest: Dictionary) -> Dictionary:
	var required := ["format_version", "id", "title", "version", "engine_compatibility", "entry_scene", "orientation", "content_type"]
	for field in required:
		if not manifest.has(field):
			return {"ok": false, "message": "Manifest tidak memiliki field: " + field}
	if int(manifest["format_version"]) != FORMAT_VERSION:
		return {"ok": false, "message": "Versi format paket belum didukung."}
	var game_id := str(manifest["id"])
	if not _is_valid_id(game_id):
		return {"ok": false, "message": "ID game hanya boleh huruf kecil, angka, dan tanda hubung."}
	for field in ["title", "version", "engine_compatibility", "entry_scene"]:
		if str(manifest[field]).strip_edges().is_empty():
			return {"ok": false, "message": "Field " + field + " tidak boleh kosong."}
	if not ["landscape", "portrait"].has(str(manifest["orientation"])):
		return {"ok": false, "message": "Orientasi paket tidak didukung."}
	if str(manifest["content_type"]) != "2d":
		return {"ok": false, "message": "Tata Game saat ini hanya mendukung game 2D."}
	if not ["", "snake"].has(str(manifest.get("game_mode", ""))):
		return {"ok": false, "message": "Mode game arcade belum didukung."}
	if not _is_safe_relative_path(str(manifest["entry_scene"])):
		return {"ok": false, "message": "Jalur scene utama tidak aman."}
	if manifest.has("controls"):
		if not manifest["controls"] is Array or manifest["controls"].size() > 3:
			return {"ok": false, "message": "Daftar kontrol harus berupa array maksimal 3 aksi."}
		for action in manifest["controls"]:
			if not ["move", "jump", "fire"].has(str(action).to_lower()):
				return {"ok": false, "message": "Aksi kontrol tidak didukung: " + str(action)}
	if manifest.has("levels"):
		if not manifest["levels"] is Array or manifest["levels"].is_empty() or manifest["levels"].size() > 100:
			return {"ok": false, "message": "Daftar level kampanye tidak valid (maksimal 100 level)."}
		for level_info in manifest["levels"]:
			if not level_info is Dictionary or str(level_info.get("title", "")).strip_edges().is_empty():
				return {"ok": false, "message": "Setiap level harus memiliki judul."}
			var scene_path := str(level_info.get("scene", ""))
			if not _is_safe_relative_path(scene_path):
				return {"ok": false, "message": "Jalur scene level kampanye tidak aman."}
	if manifest.has("banner"):
		var banner_path := str(manifest.get("banner", ""))
		if not banner_path.is_empty() and not _is_safe_relative_path(banner_path):
			return {"ok": false, "message": "Jalur banner tidak aman."}
	if manifest.has("previews"):
		if not manifest["previews"] is Array or manifest["previews"].size() > 8:
			return {"ok": false, "message": "Daftar preview harus berupa array maksimal 8 gambar."}
		for preview_path in manifest["previews"]:
			if not preview_path is String or not _is_safe_relative_path(preview_path):
				return {"ok": false, "message": "Jalur preview tidak aman."}
	return {"ok": true, "message": "OK"}

func _is_valid_id(value: String) -> bool:
	var regex := RegEx.new()
	regex.compile(ID_PATTERN)
	return regex.search(value) != null

func _is_safe_relative_path(path: String) -> bool:
	if path.is_empty() or path.begins_with("/") or path.contains("\\") or path.contains(":"):
		return false
	for segment in path.split("/"):
		if segment == ".." or segment == "." or segment.is_empty():
			return false
	return true

func _read_manifest(path: String) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {"ok": false}
	var json := JSON.new()
	if json.parse(file.get_as_text()) != OK or not json.data is Dictionary:
		return {"ok": false}
	var manifest: Dictionary = json.data
	var validation := _validate_manifest(manifest)
	return {"ok": validation["ok"], "manifest": manifest}

func _remove_directory(path: String) -> Error:
	if not DirAccess.dir_exists_absolute(path):
		return OK
	var dir := DirAccess.open(path)
	if dir == null:
		return ERR_CANT_OPEN
	dir.list_dir_begin()
	var item := dir.get_next()
	while item != "":
		if item != "." and item != "..":
			var child := path.path_join(item)
			var error: Error
			if dir.current_is_dir():
				error = _remove_directory(child)
			else:
				error = DirAccess.remove_absolute(child)
			if error != OK:
				dir.list_dir_end()
				return error
		item = dir.get_next()
	dir.list_dir_end()
	return DirAccess.remove_absolute(path)

func _finish(success: bool, message: String) -> bool:
	operation_finished.emit(success, message)
	return success

# SmackDown 3D — standar aset pegulat

SmackDown harus memakai karakter manusia 3D utuh yang di-rig, bukan tubuh prosedural dari SphereMesh/CapsuleMesh.

## Kontrak model

Setiap karakter pegulat disimpan sebagai scene Godot yang diimpor dari .glb/.gltf dan wajib memiliki:
- Root Node3D.
- Mesh manusia utuh dengan anatomi, kepala/wajah, rambut, tangan, jari, kaki, sepatu, dan kostum.
- Skeleton3D serta mesh yang memakai Skin (skinning).
- AnimationPlayer dengan animasi bernama konsisten: idle, walk, run, punch, kick, grapple, fall, get_up, victory, defeat.
- Material dan tekstur yang sudah terpasang di aset.

## Struktur aset yang dituju

```
app/assets/wrestlers/
  README.md
  player/wrestler_player.glb
  opponents/wrestler_opponent_01.glb
  opponents/wrestler_opponent_02.glb
```

File model biner belum tersedia di repo saat standar ini ditambahkan. Jangan mengganti file yang belum ada dengan model kapsul dan jangan mengklaim karakter realistis sudah selesai sebelum aset .glb benar-benar ditambahkan dan diuji di Godot.

## Loader

app/scripts/wrestler_model.gd menyediakan TataWrestlerModel untuk memuat PackedScene, memeriksa Skeleton3D dan mesh berskin, lalu memutar animasi melalui AnimationPlayer. Pasang script pada node Node3D pegulat dan isi wrestler_scene dengan scene hasil impor .glb.

## Catatan kompatibilitas Android

Project memakai Godot 4.5 dan renderer GL Compatibility. Pertahankan material/tekstur yang ringan, batasi jumlah tulang dan material unik, kompres tekstur, dan uji frame rate pada perangkat Android sasaran.

## Nama klip animasi yang didukung

Loader memetakan nama state pertandingan ke beberapa nama klip umum:
- Diam: `idle`, `Idle`, `Armature|Idle`
- Berjalan/berlari: `walk`, `Walk`, `run`, `Run`
- Serangan: `punch`, `Punch`, `attack`
- Bergulat/bantingan: `grapple`, `grab`, `slam`, `throw`
- Jatuh/bangun: `fall`, `knockdown`, `get_up`, `getup`, `stand_up`
- Menang/kalah: `victory`, `win`, `defeat`, `lose`

Gunakan nama klip sederhana berhuruf kecil seperti daftar kontrak model jika memungkinkan. Setiap GLB harus diuji dengan animasi idle dan walk minimal. Untuk gerakan pertandingan yang belum memiliki klip khusus, loader menggunakan klip terdekat sebagai fallback; hasilnya perlu diperiksa secara visual.

## Skala, arah, dan titik asal

- Model berdiri tegak dengan sumbu atas Godot (+Y).
- Letakkan origin/root di tengah telapak kaki pada lantai, bukan di pusat badan.
- Tinggi karakter yang disarankan sekitar 1.8–2.1 unit Godot.
- Arah depan karakter mengikuti +Z atau disesuaikan saat ekspor agar kedua pegulat saling berhadapan.
- Terapkan transformasi rotasi/skala sebelum ekspor bila memungkinkan; hindari skala ekstrem pada node root.
- Pastikan semua mesh tubuh terikat ke Skeleton dan tidak ada bagian tubuh yang menjadi objek lepas.

## Aturan pergantian aset

Kedua file utama player dan opponent harus tersedia bersamaan sebelum pertandingan memakai model rigged. Jika salah satu belum tersedia, kedua karakter tetap memakai fallback lama agar jalur animasi tidak mencampur struktur rig dan prosedural.

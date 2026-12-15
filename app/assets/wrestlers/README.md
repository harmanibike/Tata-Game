# SmackDown 3D — standar aset pegulat

SmackDown menggunakan karakter manusia 3D ber-rig. Jangan mengganti aset GLB dengan susunan bola/kapsul sebagai hasil akhir.

## Lokasi aset produksi

Simpan file GLB dengan nama dan lokasi persis berikut:

```
app/assets/wrestlers/
  README.md
  player/wrestler_player.glb
  opponents/wrestler_opponent_01.glb
```

File GLB harus ditambahkan ke repositori sebelum dapat muncul di APK. Saat ini kode sudah menunjuk ke dua path di atas, tetapi file biner belum tersedia di GitHub.

## Spesifikasi GLB yang disiapkan

Dua model awal dibuat sebagai karakter terpisah:
- Pemain: kostum biru-hitam.
- Lawan 01: kostum merah dengan aksen emas.

Keduanya memiliki root Node3D, satu mesh tubuh skinned, Skeleton3D dengan 20 tulang, material, dan AnimationPlayer dengan 11 klip:
`idle`, `walk`, `run`, `punch`, `grapple`, `lift`, `slam`, `fall`, `getup`, `victory`, `defeat`.

Model awal ini merupakan basis humanoid ber-rig untuk integrasi dan pengujian, bukan klaim model fotorealistis final. Periksa bentuk, deformasi sendi, dan gerak di Godot sebelum dinyatakan siap rilis.

## Kontrak loader

`app/scripts/wrestler_model.gd` dan renderer SmackDown memeriksa:
- Root Node3D.
- Skeleton3D.
- MeshInstance3D dengan Skin (skinning).
- AnimationPlayer dengan minimal satu klip.

Jangan menghapus validasi ini. Jangan aktifkan mode karakter rigged hanya untuk satu petarung; pemain dan lawan harus tersedia bersamaan agar jalur animasi pertandingan konsisten.

## Pengujian setelah file ditambahkan

1. Buka proyek dengan Godot 4.5 dan tunggu impor GLB selesai.
2. Pastikan kedua file dikenali sebagai PackedScene.
3. Pastikan Skeleton3D, mesh berskin, dan AnimationPlayer terbaca.
4. Uji klip idle, walk, run, punch, grapple, lift, slam, fall, getup, victory, dan defeat.
5. Uji berpasangan di ring: pemain mengangkat lawan, lawan terangkat, terbanting, jatuh, lalu bangkit.
6. Periksa arah hadap, titik origin di telapak kaki, skala sekitar 1.8–2.1 unit, serta deformasi bahu/siku/pinggul/lutut.
7. Uji renderer GL Compatibility dan performa pada Android sasaran.

## Kompatibilitas

Project menggunakan Godot 4.5 dan renderer GL Compatibility. Pertahankan jumlah material/tekstur dan beban mesh tetap wajar untuk Android. Jangan menyatakan integrasi selesai sebelum kedua GLB benar-benar ada di folder produksi dan diuji dalam game.

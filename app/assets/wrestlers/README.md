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

Kedua file GLB sudah tersedia di GitHub pada path produksi di atas. Build Android harus tetap melewati tahap impor dan validasi Godot sebelum aset dianggap berhasil masuk ke APK.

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

## Status integrasi dan pengujian

1. Build Android terbaru sedang menjalankan impor proyek Godot 4.5; periksa hasil tahap `Import and validate project`.
2. Pastikan kedua file dikenali sebagai PackedScene.
3. Pastikan Skeleton3D, mesh berskin, dan AnimationPlayer terbaca.
4. Uji klip idle, walk, run, punch, grapple, lift, slam, fall, getup, victory, dan defeat.
5. Uji berpasangan di ring: pemain mengangkat lawan, lawan terangkat, terbanting, jatuh, lalu bangkit.
6. Periksa arah hadap, titik origin di telapak kaki, skala sekitar 1.8–2.1 unit, serta deformasi bahu/siku/pinggul/lutut.
7. Uji renderer GL Compatibility dan performa pada Android sasaran.

## Kompatibilitas

Project menggunakan Godot 4.5 dan renderer GL Compatibility. Pertahankan jumlah material/tekstur dan beban mesh tetap wajar untuk Android. Kehadiran file di GitHub sudah terkonfirmasi, tetapi integrasi visual dan animasi belum boleh dinyatakan final sebelum APK dijalankan di perangkat dan kedua petarung diuji di ring.

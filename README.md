# Tata Game

Tata Game adalah launcher game Android landscape berbasis Godot 4 yang difokuskan khusus untuk game 2D.

## Arah proyek

- **Nama aplikasi:** Tata Game
- **Engine:** Godot 4.5.1
- **Platform:** Android, orientasi landscape
- **Fokus:** game 2D ringan, termasuk game retro
- **Penyimpanan:** library game dan data save lokal
- **Paket game:** format `.tata-game`

## Struktur

- `app/` — aplikasi Android Godot dan launcher
- `app/scenes/` — layar boot, library, dan runtime 2D
- `app/scripts/` — launcher, pengelola paket, runtime, dan aset 2D
- `game-packs/` — konten game 2D
- `catalog/` — metadata katalog game
- `tools/` — validasi dan pengemasan game
- `.github/workflows/` — pemeriksaan otomatis dan build Android

## Status implementasi

- Launcher landscape dan Game Library.
- Game Manager lokal untuk memasang, membaca, dan menghapus paket.
- Importer memvalidasi manifest dan jalur file sebelum ekstraksi.
- Runtime 2D berbasis data untuk Pixel Hero dan Super Pixel Adventure.
- Aset karakter 2D bersama.
- Game 3D, runtime 3D, model 3D, dan paket MOBA 3D tidak lagi menjadi bagian proyek.

Paket yang diimpor hanya menerima `content_type: "2d"`. Konten game tetap berupa data deklaratif yang divalidasi; script arbitrer dari paket tidak dieksekusi.

## Build Android

Buka folder `app/` dengan Godot 4.5.1. Jalankan workflow **Build Tata Game Android APK** untuk membuat APK debug arm64. APK debug ditujukan untuk pengujian, bukan rilis produksi. Uji hasil build pada perangkat Android sebelum dianggap siap digunakan.

## Game yang dipertahankan

- **Pixel Hero** — demo platformer 2D.
- **Super Pixel Adventure** — demo platformer 2D.
- **Tata Adventure: Relic of the Forest** — kampanye petualangan 2D tiga babak: hutan, reruntuhan, dan kastil dengan boss.

Game retro dan petualangan tambahan dikembangkan sebagai game 2D dan diintegrasikan ke arsitektur Tata Game yang sudah ada, tanpa membangun ulang launcher.

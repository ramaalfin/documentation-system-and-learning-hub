---
title: "AI Trading Bot for Crypto (ChatGPT) — Jerry Parker"
type: project
created: 2026-11-22
updated: 2026-11-22
tags: [project, bot, ai-trading-bot, crypto, chatgpt, youtube, trading, arbitrage, flash-loan, scam-warning, ingested]
status: active
priority: medium
sources:
  - "https://youtu.be/DDjV7Vn4oSY"
  - "AI Trading Bot for Crypto (ChatGPT) - Jerry Parker (transcript).md"
related:
  - "../../index.md"
  - "../../archives/AI Trading Bot for Crypto (ChatGPT) - Jerry Parker (transcript).md"
---
# AI Trading Bot for Crypto (ChatGPT) — Jerry Parker

> [!warning] ⚠️ Peringatan keamanan — baca dulu
> Video ini cocok dengan pola **penipuan "flash loan arbitrage bot"** yang sudah banyak dilaporkan di YouTube. **Jangan** menjalankan kode dari tautan di deskripsinya, menghubungkan wallet ke situs yang ditunjukkan, atau mengirim ETH/aset apa pun ke kontrak dari tutorial semacam ini. Detail di [[#Analisis kredibilitas & red flags]].

Catatan ingest: video disimpan di folder ini (`wiki/projects/bot/`) sesuai permintaan user, bukan di `wiki/sources/`. Transkrip penuh + metadata ada di [archives/AI Trading Bot for Crypto (ChatGPT) - Jerry Parker (transcript).md](../../archives/AI%20Trading%20Bot%20for%20Crypto%20(ChatGPT)%20-%20Jerry%20Parker%20(transcript).md).

## Sumber (YouTube)

| | |
|---|---|
| **Judul video** | AI Trading Bot for Crypto Trading: I Built It With ChatGPT: (+$3,011/Day - Full Setup Guide) |
| **Channel** | Jerry Parker — https://www.youtube.com/@JerryParkerDev |
| **URL** | https://youtu.be/DDjV7Vn4oSY?si=h9niAe96bDqOA2gW |
| **Video ID** | DDjV7Vn4oSY |
| **Upload** | 2026-11-21 |
| **Views saat ingest** | ±39.400 (2026-11-22) |
| **Di-ingest** | 2026-11-22 (transkrip penuh, auto-generated EN) |

## Ringkasan

Video mempromosikan **bot trading arbitrage DEX di Ethereum** yang "dibangun bersama ChatGPT" tanpa perlu bisa coding. Narasinya: bot mencari selisih harga antar decentralized exchange (contoh di video: Uniswap $2.230 vs SushiSwap $2.367 → beli murah, jual mahal, untung $37), memakai **flash loan** sebagai modal sementara, dan mengeksekusi semuanya dalam **satu transaksi atomik** di blockchain — kalau tidak profitabel, transaksi otomatis revert dan "yang hilang cuma beberapa sen gas". Presenter mengklaim sudah menjalankannya 6 bulan (setup utama 25 ETH), dengan hasil **+$3.011/hari** yang "verified" di blockchain, lalu menuntun penonton langkah demi langkah: ambil source code dari link deskripsi → paste di online IDE → compile → deploy via wallet extension → deposit 0.5–25 ETH → activate → withdraw.

Ditutup dengan disclaimer "bukan financial advice" dan ajakan: channel ini sedang membangun komunitas sebelum meluncurkan **DeFi project sendiri**.

## Cara kerja yang dijelaskan (konsep di balik klaim)

Mekanisme yang disebut **nyata secara konsep** di DeFi — ini yang membuat video terlihat meyakinkan:

1. **DEX arbitrage** — satu aset punya harga berbeda di DEX berbeda karena liquidity pool terpisah; beli di pool murah, jual di pool mahal.
2. **Flash loan** — pinjaman tanpa kolateral yang hanya valid dalam satu transaksi. Pinjam modal besar → trade → kembalikan pinjaman, semua atomik.
3. **Transaksi atomik / revert** — kalau syarat tidak terpenuhi (harga bergerak, profit margin hilang), seluruh transaksi dibatalkan on-chain. Bagian ini benar: secara teknis dana pokok tidak "tersangkut" di posisi terbuka.

Yang **tidak disebut** (dan menentukan di dunia nyata):

- **MEV & kompetisi** — peluang arbitrage diperebutkan bot profesional (searcher) dengan latency rendah; peluang yang tampil di UI biasanya sudah habis saat blok dikonfirmasi.
- **Sandwich attack & slippage** — transaksi publik di mempool bisa dieksploitasi pihak lain.
- **Biaya nyata** — gas Ethereum untuk eksekusi flash loan arbitrage sering memakan habis profit kecil.
- **Risiko smart contract** — kontrak yang pegang dana tanpa audit = risiko kehilangan total.

## Alur setup dalam video (dari transkrip)

1. Ambil "source code yang disusun ChatGPT" dari **link di deskripsi** (shortener `tr.ee/WwbBCO`, tujuan tidak ditampilkan).
2. Buka "development platform" (khas **Remix IDE**), buat file baru, paste kode.
3. Baca keterangan di bagian atas file (diklaim: kondisi ideal + penjelasan teknis).
4. Tab **Compile** → compile (diklaim tanpa error).
5. Tab **Deploy & Run Transactions** → connect **wallet extension** (MetaMask dsb.) → approve.
6. Deploy "ke cloud" — butuh ±$10 ETH di wallet untuk fee deploy.
7. Klik link verifikasi, cek **owner address** cocok dengan alamat wallet (disebut "security measure").
8. **Deposit** ke bot: 0.5 ETH untuk coba-coba, 1–2+ ETH "sweet spot" (presenter: setup utama 25 ETH).
9. Klik **Activate** → approve satu transaksi fee lagi → bot live 24/7.
10. Pantau transaksi di blockchain explorer.
11. **Withdraw** kapan saja: deposit + profit kembali ke wallet.

## Klaim dalam video (semua unverified)

| Klaim | Catatan |
|---|---|
| +$3.011/hari | Angka di judul; tidak ada bukti yang bisa diverifikasi penonton dari video |
| 6 bulan operasi berkelanjutan | Tanpa alamat kontrak/akun yang ditampilkan untuk dicek |
| Hasil "verified" di blockchain | "Blockchain publik jadi bisa dicek sendiri" — tapi tidak ada tx hash/alamat yang dirujuk |
| "Uangmu tidak pernah hilang, maksimal rugi beberapa sen gas" | Tidak konsisten dengan risiko nyata (lihat di atas) |
| "Tanpa latar belakang coding" | — |
| "20 tahun pengalaman trading" | Klaim persona, tidak terverifikasi |

## Analisis kredibilitas & red flags

Video ini **cocok dengan pola penipuan "flash loan arbitrage bot"** yang sudah berulang kali dilaporkan (korban kehilangan dana setelah deploy kontrak dari kode yang dibagikan lewat tautan video YouTube serupa):

1. **Kode sumber lewat link shortener** (`tr.ee/...`) — tujuan disembunyikan. Ini vektor klasik penyebaran **smart contract berbahaya**: fungsi tersembunyi (owner backdoor, approval exploit, drainer) yang baru aktif setelah wallet korban connect/deposit.
2. **Urutan langkahnya persis titik eksploitasi**: connect wallet → deploy kontrak asing → deposit 0.5–25 ETH (nilai nyata yang besar) → "activate" (approve transaksi tambahan). "Aktivasi" justru momen dana bisa ditarik.
3. **Klaim terlalu bagus untuk jadi nyata**: "+$3.011/hari", "hampir tidak bisa rugi", "tanpa bisa coding", "AI yang kerjakan semuanya". Ini formula hook standar konten scam.
4. **Hasil "verified" yang tidak bisa diverifikasi**: tidak ada alamat kontrak, tx hash, atau akun yang bisa dicek penonton — padahal narasi "blockchain publik, cek sendiri" justru dipakai sebagai jaminan.
5. **Teater keamanan**: langkah "cek owner address cocok dengan wallet" memberi rasa aman, tetapi tidak melindungi dari kode berbahaya yang sudah di-deploy oleh wallet sendiri.
6. **Produksi khas channel farmed**: voiceover + footage stok + musik nonstop, persona "Jerry Parker" tanpa jejak kredibel, formula konten yang diulang di banyak channel serupa (muncul → promosi bot → hilang).
7. **Funnel lanjutan**: "membangun komunitas sebelum launch DeFi project sendiri" + kontak di deskripsi — penonton yang masuk diarahkan ke tahap berikutnya.
8. **Disclaimer "bukan financial advice"** tidak menolong apa pun jika kode yang diminta dijalankan berbahaya.

**Keputusan ingest:** video dicatat sebagai referensi **pola scam + konsep DeFi**, bukan sebagai tutorial yang layak diikuti. Kode tidak diambil, tautan tidak diikuti.

## Konsep nyata di baliknya (nilai edukasi)

Kalau topiknya memang ingin dipelajari dari sumber tepercaya:

- **DEX arbitrage** — nyata, tapi diperebutkan bot MEV profesional.
- **Flash loan** (Aave, dsb.) — nyata, atomik, tanpa kolateral; biasanya dipakai untuk refinancing/liquidation/arbitrage kompleks.
- **Atomic transaction & revert semantics** — penjelasan video soal ini secara teknis tidak salah.
- **"AI menulis smart contract"** — LLM bisa membantu menulis Solidity, tetapi kontrak yang mengelola dana **wajib** diaudit; kontrak tak diaudit = risiko kehilangan dana total. Ini yang tidak pernah disinggung video.

## Rekomendasi

- ❌ **Jangan jalankan** setup dari video ini (kode, tautan, deposit).
- ✅ Kalau ingin bot trading yang legit: mulai dari **paper trading**, pakai **API exchange resmi** (CEX), kunci API tanpa permission withdraw, dan jangan pernah paste kode tak dikenal yang memegang dana.
- ✅ Pelajari konsepnya dari sumber tepercaya (dokumentasi Aave, riset MEV) sebelum menyentuh kode apa pun yang pegang uang.

## Langkah selanjutnya (opsional)

1. Buat halaman konsep `flash-loan-arbitrage` di `wiki/concepts/` dari sumber tepercaya (bukan dari video ini).
2. Buat entity page `Jerry Parker` di `wiki/entities/` kalau channel-nya ingin dilacak.
3. Kalau proyek bot trading sendiri jadi dibangun, buat halaman proyek terpisah di folder ini (goals, exchange API, strategi, risk rules, milestone).

## Related

- [Transkrip penuh + metadata](../../archives/AI%20Trading%20Bot%20for%20Crypto%20(ChatGPT)%20-%20Jerry%20Parker%20(transcript).md)
- [[../../index.md]] — katalog semua halaman wiki
- Sumber video asli: https://youtu.be/DDjV7Vn4oSY

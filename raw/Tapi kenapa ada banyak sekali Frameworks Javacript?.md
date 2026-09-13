---
title: "Tapi kenapa ada banyak sekali Frameworks Javacript?"
source: "https://www.youtube.com/watch?v=Qwjfr_pCZ_w"
author:
  - "[[Di Tekno In]]"
published: 2026-09-11
created: 2026-09-13
description: "JavaScript cuma dibuat dalam 10 hari tahun 1995, tapi sekarang ekosistemnya punya ratusan framework dan 3,1 juta library aktif di NPM. Kenapa bisa serumit ini? Di video ini kita bahas evolusi web, ken"
tags:
  - "clippings"
---
![](https://www.youtube.com/watch?v=Qwjfr_pCZ_w)

JavaScript cuma dibuat dalam 10 hari tahun 1995, tapi sekarang ekosistemnya punya ratusan framework dan 3,1 juta library aktif di NPM. Kenapa bisa serumit ini? Di video ini kita bahas evolusi web, kenapa JavaScript nggak punya aturan baku, budaya open-source-nya, sampai kenapa satu masalah bisa punya banyak solusi sekaligus.  
  
Timeline:  
00:00 Intro  
00:00 Chapter 1 - Awal Mula: Ketika Web Jadi Terlalu Kompleks  
00:00 Chapter 2 - JavaScript Tanpa Aturan Baku  
00:00 Chapter 3 - Aku Nggak Suka. Aku Bikin Sendiri.  
00:00 Chapter 4 - Satu Masalah, Banyak Solusi  
00:00 Chapter 5 - Sang Penantang  
(edit nanti)  
  
Video ini disponsori oleh Hostinger. Aku pakai VPS mereka buat deploy project tracking hotspot kebakaran yang muncul di video ini.  
Coba sendiri: https://hostinger.com/id/diteknoin10  
Kode diskon: DITEKNOIN10  
  
Music in the video:  
Plants vs Zombies Soundtrack — Fog Stage  
Plants vs Zombies Soundtrack — Night Stage  
Plants vs Zombies Soundtrack — Day Stage  
Honkai: Star Rail 1.0 OST — Herta Space Station (Extended) "Salty Moon"  
二进制正旦  
  
Saweria:  
https://saweria.co/diteknoin

## Transcript

**0:00** · Ini adalah JavaScript. Jangan disalah artikan sama JavaScript. \[musik\] Sebuah bahasa pemrograman yang terkenal akan well, banyak hal kayak \[musik\] bikin sebuah button yang dipencet terus keluar konveetti terus array kosong ditambah array kos sama dengan empat string. What the It's not a bug, it's a feature. Not modules lebih berat daripada black hole. Dan terakhir tapi enggak kalah penting, frameworks. Kenapa JavaScript ada banyak sekali frameworks atau library?

**0:29** · JavaScript tidak diciptakan dengan tujuan sebesar sekarang. Awalnya cuma dipakai untuk validasi form, ganti teks, animasi sederhana, atau respon kalau suatu elemen diklik. Dulu web page itu ya sekedar halaman HTML yang di-load doang. Kalau butuh interaksi itu sebatas kemampuan HTML-nya aja. Kemudian di tahun 1995 muncul JavaScript yang sebelumnya ketika user klik button terus browser kirim request ke server, server bakalan balas HTML baru ke browser. dan load.

**0:58** · Kalau sekarang pas ada JavaScript, user klik button, JavaScript running di browser dan halaman berubah. Jadi ini yang disebut dengan DOM manipulation.

**1:08** · Dari statis jadi interaktif. Terus ada Ajax atau asynchronus JavaScript and XML. Ya walau sekarang enggak pakai XML lagi, ini mampu bikin halaman bisa update data tanpa reload penuh. Terus muncullah jaquery. Bukan framework tapi library yang bikin DO manipulation jadi lebih mudah. Terus muncullah SPA atau single page application di mana satu halaman HTML mampu menangani seluruh apps tanpa pernah reload sekalipun.

**1:33** · Sekarang browser mampu jalanin website kayak Google Docs, Figma, Spotify, Gmail, Dashboard Complex, bahkan game dengan SPA. Tapi sekarang walaupun ada SP atau gquery, masalahnya bukan sekedar mem-manage 1 atau 10 button. Sekarang itu m-manage ribuan UI yang semuanya bergantung pada state aplikasi yang terus berubah. Bayangin kayak aplikasi chat. Waktu pesan baru masuk itu harus muncul batch notifikasi, urutan daftar chat, preview pesan terakhir, dan mungkin judul tab browser.

**2:00** · Semua ini dalam satu waktu tentu dengan data yang sebenarnya. Kalau dibuat manual satu persatu kayak dokumen query selector, ya cepat atau lambat bakalan jadi spaghetti code. Makanya di awal 2010-an muncullah library kayak backbone dan framework Angular JS versi awal. Mereka mencoba ngasih struktur ke website yang makin kompleks. Dan di 2013, React datang dengan pendekatan yang berbeda. Enggak sekedar mempermudah dom manipulation, tapi ngubah cara developer berpikir soal UI.

**2:30** · Terus ada View, Amber, Angular 2.0, Spell, Nux, NextJS, Precine JS, Spell Kit, dan Astro. Tapi semua ini bakalan percuma kalau website yang kalian buat dengan FWK ini enggak dideploy. Cuma kalian sendiri yang bisa menikmatinya lewat lokal host. Nah, untungnya ada Hostinger. Sponsor video kali ini.

**2:51** · Hostinger menyediakan layanan VPS yang bikin proses deployment website. Mau itu container docker, aplikasi custom, atau stack apapun yang kamu butuhin. Jadi, jauh lebih fleksibel karena kamu dapat akses root secara penuh. Di sini aku sudah ada project untuk tracking hotspot di Indonesia dan aku bakalan deploy lewat docker. Tapi sebelum itu kita set up dulu VPS-nya. Buat paketnya, Hostinger punya beberapa pilihan VPS dari yang paling kecil sampai yang paling besar.

**3:17** · Buat project kayak gini, aku pakai paket KVM2 udah cukup buat handle traffic project kecil sampai menengah dan gampang di-upgrade kalau nanti butuh yang lebih besar. Ini VPS kita tinggal set up. Setelah itu kita pilih lokasi server terus install OS dan di sini aku pakai Ubuntu terus set up password dan tunggu sampai selesai.

**3:38** · Setelah berhasil masuk ke dashboard VPS, sekarang tinggal instal package buat projectnya yaitu Node JS, Engine X, Git, dan PM2. Pas sudah, oh iya jangan lupa push project kalian ke GearHub karena kita bakalan deploy pakai Gearub.

**3:53** · Sekarang kita tinggal deploy-nya yaitu cukup mudah sebenarnya kita tinggal ke Docker Manager terus klik compose dan pilih yang compost dari URL. Oke, di sini kita bakalan upload via Git. Di sini itu aku udah upload project-nya ke dalam GitHub. Sekarang kita tinggal ambil linknya ini terus pastuin di sini dan namanya kita ganti kayak gini terus deploy dan tunggu beberapa saat.

**4:18** · Nah, sekarang sudah berhasil di deploy.

**4:20** · Kita klik kelola dulu di bagian bawah.

**4:22** · Jangan lupa untuk update environment variable. Masukkan map keyu di sini. Dan kita coba buka. Dan jadi peta hotspot ini sekarang udah bisa diakses siapa aja. Enggak cuma jalan di local host doang. Nah, buat kalian yang mau coba deploy project sendiri, aku punya kode diskon tambahan 10% dengan kode dichnoin 10. Caranya tinggal masukin kode di halaman checkout kayak gini.

**4:51** · Dan bisa dilihat harganya langsung kepotong 10%. Jadi tunggu apaagi, klaim kodenya sekarang. Makasih buat hostinger udah sponsorin video kali ini.

**5:02** · Bahasa pemrograman kayak Csarp dan Java dikembangin selama bertahun-tahun sama perusahaan gede. Java sama SAR Microsystem dan Csarp sama Microsoft.

**5:11** · Biasanya mereka ini datang dengan framework atau tool kit resmi untuk buat aplikasi desktop. Sementara JavaScript tidak datang dengan satuun framework seperti itu. JavaScript itu bebor banget atau ya apa adanya lah. Dan ini termasuk masuk akal kalau kita lihat asal-usulnya. JavaScript dibikin cuma dalam 10 hari sama Brandon di Ledscape tahun 1995 dengan tujuan yang jauh lebih kecil daripada sekarang. Enggak ada yang ngebayangin kalau suatu hari nanti JavaScript bakalan seluas ini dipakainya.

**5:39** · Makanya JavaScript enggak punya cara standar buat bikin UI yang kompleks, manage state yang kompleks, bahkan buat sesuatu sederhana kayak ngitung tanggal aja ribet. Coba deh pakai object date bawaan JavaScript.

**5:51** · Bulannya dihitung dari nol bukan dari satu. Jadi Januari itu bulan ke dan Desember itu bulan ke-11. Sekilas ya sepele tapi ini udah nyebabin ribuan bug selama puluhan tahun. Sampai akhirnya komunitas bikin library sendiri kayak momen YS yang pada akhirnya malah dianggap terlalu berat. Terus muncul lagi de FNS atau days. Dan itu baru soal tanggal. Buat manage stage, buat routin, buat komponen UI. Semua tools ini enggak disediain JavaScript out of the box.

**6:21** · Bahkan waktu browser akhirnya coba bikin standar resmi lewat web componen itu datangnya udah telat banget. Setelah React dan view duluan jadi standar de facto di industri website. \[musik\] Jadinya ini semua bergantung sama komunitas yang bikin tools ini dari nol yang berujung pada munculnya ribuan solusi yang saling bersaing buat masalah yang sama.

**6:43** · Ini bisa dibilang sebuah culture. Ketika developer punya problem, dia bakalan bikin solusinya berupa library. Terus dia publish, terus developer lain pakai.

**6:52** · Terus ada yang mikir, "Oh, aku bisa bikin versi yang lebih baik nih." Terus lahirlah library baru. Terus rinse and repeat. JavaScript sangat cocok untuk ini karena punya barrier to entry yang relatif rendah. Untuk bereksperimen sederhana, bahkan cukup buka browser dan mulai ngoding di konsole. enggak perlu setup, ribet-ribet, dan enggak perlu compiler. Ketika eksperimen iseng ini berkembang jadi sesuatu yang tidak iseng lagi, ekosistem kayak NOJS dan npm sudah menyediakan tooling untuk membagikan dan menggunakan kembali eksperimen project ini.

**7:22** · Dan npm men-support fenomena ini secara masif. Developer enggak perlu lagi buat ekosistem dari nol. Cukup publikasikan satu package, terus developer lain instal lewat komen dan tinggal bikin sesuatu di atasnya. Karena kemudahan ini terdapat 3,1 juta library aktif yang terdaftar di npm. Tapi ini baik atau buruk? Ya, dua-duanya. Sisi baiknya rius jadi gampang banget.

**7:47** · Eksperimen jadi mudah, inovasi jalan cepat karena siapapun bisa coba pendekatan baru dan tiap masalah kecil bisa punya solusi yang benar-benar terspesialisasi. Sisi buruknya dependency hell. Package A butuh package B. Sementara package B butuh package C dan package C butuh package D yang versi D-nya itu misalnya V6.9.

**8:05** · Kalau package D ini tiba-tiba hilang entah ditinggal sama ownernya dihapus atau apapun itu, package C sampai A enggak bakalan bisa berjalan dan folder note modu di dalam project bisa membengkak sampai lebih berat daripada blackhole. Kita ambil contoh state management. Ada banyak cara untuk mem-manage stage yang kompleks.

**8:27** · Ada pendekatan terpusat dan predictable.

**8:29** · Ada yang pendekatan minimal tanpa boiler plate dan ada yang pendekatan berbasis atom kecil-kecil. Pilihanmu pakai yang mana? Tinggal preferensi dan pilih trade off yang berbeda. Dan karena publikasi package semudah itu, semua pendekatan itu bisa hidup berdampingan di npm. Tapi enggak semua project niat jadi the next react atau the next astro. Banyak cuma eksperimen kecil yang dibuat semua buat belajar. Beberapa menyelesaikan masalah nich yang sangat spesifik dan cuma dipakai segelitir orang aja.

**8:56** · Dan sesekali suatu projject meledak dan jadi standar industri seperti Lodas, Axios, Express dan masih banyak lagi.

**9:08** · Jadi kenapa enggak banyak masalah diselesain sama satu framework aja kayak dia ini? Selain karena enggak ada standar bawaan, bayangkan ada tiga website. Website A adalah web yang sangat interaktif. Butuh state di sisi klien, komponen, interaksi kompleks, mirip software desktop. Website B adalah website berita atau blog. Yang paling penting loadingnya cepat, gampang diindeks sama search engine, dan kontennya sebagian besar cuma statis.

**9:34** · Website C adalah website 3D atau visualisasi data berat. Butuh web GL atau web GPU, rendering grafis yang menguras GPU atau CPU. Ketiganya jelas butuh arsitektur yang berbeda. Jadi memaksakan satu solusi buat ketiganya justru bikin masing-masing jadi lebih lambat atau lebih ribet dari seharusnya.

**9:53** · Dari sini muncul sebuah spesialisasi UI library atau framework kayak React, Views, Fell Solid. Fokus murni buat user interface yang interaktif. Full stack atau metaframework kayak next, Nux, dan Spell Kit dibuat karena kebutuhan gabungan interaktif kayak aplikasi tapi juga cepat dan SEO friendly.

**10:10** · Framework berorientasi konten kayak Astro atau dioptimalkan buat situs berat konten yang enggak butuh banyak JavaScript sama sekali. filosofinya kirim JavaScript sedikit mungkin ke browser \[musik\] grafis kayak 3JS atau Babylon JS soal yang sama sekali berbeda. Bukan mengatur DOM, tapi mengatur rendering pixel demi pxel atau 3D. Aplikasi mobile React Native, Ionic atau Expo. Ya, bikin aplikasi mobile pakai JavaScript.

**10:40** · \[musik\] Spesialisasi bukan sekedar masalah selera. Kalau cuma buat blog pribadi pakai Meta Framework rasanya overkill banget. jauh lebih ringan kalau pakai Astro atau kalau mau ada interaktifnya bisa pakai React. Jadi kesimpulannya ekosistem JavaScript punya banyak solusi untuk banyak masalah dan juga banyak solusi untuk satu masalah.

**10:59** · Kalau ekosistem JavaScript sudah seremuin ini, ratusan framework, ribuan library, bahkan framework di atas framework. Kenapa enggak ganti aja JavaScript ini dengan sesuatu yang sudah matang dari awal dan build in sudah ada pakai lengkap?

**11:14** · \[musik\] Jadi, siapa yang berani menantang JavaScript?

**11:23** · TypeScript. Tapi kalau dilihat alurnya waktu ngoding TypeScript terus dicompile malah jadi JavaScript. Jadi, Typescript bukan untuk gantiin JavaScript.

**11:32** · TypeScript memang mencoba menyelesaikan sebagian masalah JavaScript. Static typing tooling lebih baik, developer experience lebih rapi, lebih mudah dimaintain code base besar. Tapi karena hasil akhirnya tetaplah JavaScript, Typ justru malah memperkuat ekosistemnya, bukan menggantikannya sepenuhnya. Jadi, makin banyak tim besar yang mengadopsi dan merasa aman ngoding dengan JavaScript dalam skala yang lebih besar.

**11:55** · Kemudian ada web assembly rilis di 2017.

**11:58** · JavaScript belum tentu bahasa ideal untuk semua jenis beberja kayak game, pemprosesan gambar, komputasi ilmiah.

**12:06** · Semua ini kadang lebih diuntungkan dengan bahasa yang tercompile. Apa maksudnya itu? Karena JavaScript biasanya dieksekusi oleh runtime seperti JavaScript engine. Sementara bahasa compile kayak C++ atau RAS bisa langsung dijalankan sebagai machine code sehingga lebih cocok untuk komputasi berat. Nah, web assembly itu kayak gitu bisa jauh lebih cepat untuk beban kerja tertentu.

**12:28** · Tapi ya seberapa besar selisihnya tergantung pada jenis pekerjaannya dan implementasinya. Jadi enggak secara universal cepat di segala hal. Sebelum ada wazm untuk kode dijalankan secara natif oleh browser modern. JavaScript adalah bahasa utama yang tersedia. Pas ada wasem bahasa kayak RAS, C atau C++ bisa dicompile ke format buner dan dijalankan langsung di browser berdampingan dengan JavaScript. Tapi sebenarnya web assembly lebih tepat dianggap sebagai pendamping JavaScript bukan JavaScript killer. Alasannya cukup simpel.

**12:59** · Wasem sendiri enggak punya DOM API kayak JavaScript. Jadi kalau kode WASEM mau berinteraksi dengan DOM atau web API tertentu, dia perlu berinteraksi dengan environment browser melalui interface yang tersedia. Jadi aplikasi web moderan yang pakai Wazmpir selalu berbentuk hybrid. JavaScript tetap memegang UI dan komunikasi sama API browser. Sementara Wazm dipanggil khusus buat bagian komputasi berat aja. Terus gimana dengan Challenger lain? Well, enggak ada sebenarnya. Ada Dart.

**13:27** · Tapi ketika Google memperkenalkannya di 2011, visinya adalah menciptakan bahasa untuk membuat web application berskala besar dan terstruktur yang dilengkapi fitur-fitur yang JavaScript enggak punya di waktu itu. Jadi, there is no true JavaScript killer. Akibatnya karena JavaScript punya keterbatasan yang cukup banyak jika dibandingkan sama bahasa lain. Dan JavaScript itu sendiri dirancang untuk dunia di mana halaman web itu cuma sebuah dokumen. Namun, kini dipakai untuk buat sistem dengan kompleksitas yang setingkat. OS.

**13:56** · Maka dari itu, programmer berbondong-bondong membuat library atau framework untuk mengatasi masalah yang mereka temui waktu buat sebuah software dari JavaScript. Dan jadilah JavaScript dengan segudang library yang buat notde module lebih berat dari black hole.

**14:13** · Well, gitu aja untuk video kali ini.
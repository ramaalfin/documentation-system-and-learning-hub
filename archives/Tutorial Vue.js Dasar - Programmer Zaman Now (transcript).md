# Tutorial Vue.js Dasar (Bahasa Indonesia)

**Source:** https://youtu.be/G_IjpeXxAkE
**Channel:** Programmer Zaman Now (Eko Kurniawan)

## Transcript

Halo teman-teman selamat datang di kelas
viewjs ya Di mana Di sini kita akan
mulai belajar tentang Framework vuejs ya
Nah di sini kita mulai dari materi
dasarnya dulu ya Nah kita akan mulai
tentang viewjs dasar Oke Sebelum kita
mulai kita kenalan dulu ya jadi Nama
saya adalah Eko Kurniawan saat ini kerja
sebagai tchnical arsitek di salah satu
e-commerce terbesar di Indonesia nah
saya sendiri sudah kerja lebih dari 4 11
tahun dan biasanya di selah-selah
kesibukan saya bekerja Saya juga biasa
menyempatkan diri berbagai konten soal
programming ya di website programmer
zamano atau di youtube channel
programmer zamanau
Oke kalau teman-teman ingin diskusi
dengan saya teman-teman juga bisa kontak
saya lewat telegram atau jangan lupa
juga follow sosial medianya programmer
zamanaau ya ada di Linkin Facebook
Instagram YouTube telegram channel ada
juga di tiktok atau kalau dari
perusahaan teman-teman butuh konsultasi
teman-teman bisa email ke email pribadi
saya
Oke sebelum teman-teman mengikuti kelas
vuejs ini pastikan teman-teman sudah
mengerti basic-basic e Sebelum kita
belajar vuejs ya jadi pastikan
teman-teman sudah ngerti tentang
javascript jadi pastikan teman-teman
sudah mengikuti kelas javascript dari
programmer zaman now teman-teman juga
pastikan sudah mengikuti kelas notdejs
ya dari programmer zaman now lalu
teman-teman juga pastikan sudah
mengikuti kelas Fit ya dan yang terakhir
nah ini e opsional saja tidak wajib
kalau teman-teman an sudah pernah
belajar typesript juga itu lebih bagus
ya Nah tapi di sini kita tidak akan
menggunakan typesript jadi kita fokusnya
menggunakan javascript tapi kalau nanti
teman-teman ketika praktik belajarnya
mau menggunakan typesript ya itu silakan
aja tapi di kelas ini kita akan coba
gunakan javascript Oke kalau semuanya
sudah teman-teman kuasai berarti kita
saatnya bisa mulai kelas vewjs
ini kita akan berkenalan dulu dengan
viewjs itu sendiri
Oke pertanyaannya mungkin teman-teman
bertanya ya Kenapa sih kita butuh
Framework sebelumnya mungkin teman-teman
sudah pernah membuat web menggunakan
misalnya html CSS dan juga javascript
pertanyaannya Kenapa sih kita perlu
Framework tambahan Nah jadi mungkin ini
akan menjadi pertanyaan Kenapa kita
butuh Framework untuk membuat web front
end-nya terutama ya nah salah satu
alasannya adalah agar ada yang namanya
standarisasi saat membuat Project
Terutama ketika nanti kita bekerja dalam
tim Nah kalau misalnya tidak ada
standarisasi Maka nanti Tiap orang di
dalam tim ya kalau teman-teman misalnya
bikin aplikasi ada lima orang misalnya
dalamnya Nah nanti kalau tiap orang itu
punya standar masing-masing nanti ketika
develop di satu aplikasi maka itu akan
sangat rumit ya karena ada orang pakai
gayanya a ada yang gayanya B gayanya c
dan lain-lain jadi setiap orang punya
gaya masing-masing dan itu sangat
berbahaya ya agar ee aplikasin nya itu
nantinya sulit dimaintain kalau misalnya
gayanya beda-beda Nah dengan adanya
Framework itu Nanti secara otomatis kita
akan bikin standarisasi jadi kita akan
mengikuti standar dari si framework-nya
jadi ketika teman-teman Oh kita akan
Misalnya menggunakan vuejs sebagai
framework-nya maka mau tidak mau nanti
semua orang akan menggunakan standar
vuejs yang sama nah jadi itu
keuntungannya kalau kita menggunakan
Framework nah tanpa adanya Framework ya
Maka nanti setiap orang akan membuat
buat kode dengan gaya masing-masing dan
ini sangat berbahaya untuk dalam jangka
waktu yang lama ya karena nanti
projectnya tidak gampang di-maintain
Oke jadi teman-teman Sudah tahu kenapa
kita butuh Framework ya nah salah
satunya adalah vuejs Oke sekarang kita
bahas tentang sejarah viuejs ini sendiri
nah viuejs atau sebenarnya lebih banyak
orang bilangnya view ya Jadi ini
dibacanya view ya banyak bilang yang vue
gitu ya ini enggak Tapi bacanya adalah
view jadi ini view ya view JS ya Nah itu
adalah front end Framework yang open
source jadi ini gratis dan open source
juga nah pertama kali dibuat oleh evenu
ya Dan sekarang itu dimaintain oleh
evenu dan juga core team member jadi
sudah banyak walaupun dulu dievelopnya
oleh satu orang ya namanya adalah evenu
nah tapi sekarang itu sudah banyak Core
te membernya ya atau kontributornya nah
VJS pertama kali itu diperkenalkan
sekitar tahun 2013 ya
jadi hampir e lebih dari 10 tahun gitu
ya Eh untuk eh Framework vuejs ini Dan
sekarang itu vuejs mungkin menjadi salah
satu front end Framework yang populer Ya
mirip seperti react contohnya atau juga
spell jadi salah satu front end
Framework yang populer Nah kita bisa
lihat di sini ya ini adalah viuejs ini
adalah web-nya Jadi kalau teman-teman
lihat ini adalah web-nya the progressive
javascript Framework jadi ini memang eh
digunakan untuk bikin user interface ya
untuk membuat eh tampilan halaman
web-nya nah ini adalah Project yang open
source jadi kalau teman-teman ingin
lihat ya source code dari si viuejs ini
teman-teman bisa lihat di sini Nah ini
teman-teman bisa cek ya ini adalah
source code-nya Nah jadi dia open source
jadi teman-teman bisa lihat source code
di sini bahkan kalau teman-teman mau
kontribusi juga teman-teman bisa lakukan
kontribusi ke project dari viewjs ini
Oke saat kita menggunakan viewjs kita
harus terbiasa ya dengan istilah yang
namanya komponen nah komponen itu apa
komponen itu adalah kumpulan kode yang
bisa digunakan secara
independen nah komponen itu bisa
berisikan satu atau lebih html elemen ya
atau ada juga kode javaspt-nya atau ada
juga kode css-nya jadi ini kayak
kumpulan ya jadi satu e Biasanya sih
kalau di viw itu disimpannya dalam satu
file ya nanti kita Jelaskan Nah jadi
disimpan dalam satu file di dalamnya ada
html elemennya ada kode javascript-nya
ada juga css-nya nah itu kita bilang
namanya adalah komponen nah
pertanyaannya kenapa pakai istilah baru
ya Kenapa istilahnya pakai komponen
Kenapa tidak elemen biasa aja karena
berbeda ya kalau html elemen itu ya satu
elemen Nah kalau komponen itu isinya
bisa satu elemen bahkan lebih Nah
makanya istilahnya ini adalah
komponen nah saat kita membuat komponen
itu sebenarnya tidak ada aturan harus
berapa kecil atau harus Berapa besar
dari si komponen itu jadi mau
teman-teman bikin komponennya kecil itu
bisa mau besar juga bisa jadi memang
tidak ada aturannya nah anggap aja
seperti teman-teman membuat sebuah
function Nah kita bisa membuat function
yang besar contohnya ukuran file-nya eh
sor ukuran baris kodenya adalah banyak
atau kecil ya jadi ringkas function-nya
Nah jadi memang tidak ada aturannya Nah
kenapa Karena tujuan dari function
adalah agar bisa digunakan secara
berulang-ulang begitu juga tujuan dari
komponen biasanya agar bisa digunakan
secara berulang-ulang jadi istilahnya
itu adalah reusable ya bisa digunakan
kembali
Oke sekarang pertanyaannya Kenapa sih
kita belajar viuejs gitu ya Kenapa tidak
Framework yang lainnya nah view sendiri
itu mengembangkan ekosistemnya sendiri
jadi berbeda dengan framework-framework
yang lainnya ya Nah Contohnya seperti e
react kalau react gitu ya Eh itu di mana
Banyak sekali eh di luar react-nya yang
mengembangkan ekosistemnya Jadi bukan
pengembang Core kontributor dari si
react-nya jadi ketika teman-teman pakai
react itu biasanya teman-teman harus
pakai ekosistem di luarnya ya untuk eh
bikin yang e ini ya yang dukungannya Nah
kalau view itu dari Core kributornya
sendiri itu mereka bikin ekosistemnya
sendiri jadi view sendiri itu
mengembangkan ekosistemnya sendiri
contohnya misalnya ada view router ya
ada pinia untuk set manajemen dan
lain-lain Nah ini Ini salah satu mungkin
keuntungannya ya jadi Ee kita ketika
menggunakan view itu ekosistem itu
memang dikembangkan oleh si Core
kontributornya ya atau Core membernya
jadi kita e seakan-akan tidak ini ya
tidak khawatir karena memang
dikembangkannya oleh Core teamnya nah
bahkan core team dari view sendiri itu
banyak mengembangkan tool di luar dari
ecosistem view Seperti contohnya fit ya
jadi saat kita menggunakan fit itu
sebenarnya dikembangkannya oleh Core
team-nya dari view ya atau juga vites
Nah makanya nya Eh Fed itu memang
integrasi baik dengan view ya Nah
walaupun Fed itu bisa digunakan untuk eh
Framework yang lain ya seperti react
atau spelt gitu ya dan
lain-lain nah keuntungannya apa
keuntungannya adalah integrasi antar
ekosistemnya jadi lebih baik karena
dikembangkan oleh tim yang sama jadi
karena dikembangkan oleh tim yang sama
jadi kita tidak perlu khawatir karena
memang diintegrasikan dengan baik dan
ekosistemnya dikembangkan oleh tim yang
sama nah kekurangannya adalah
ekosistemnya jadi tidak seperti direact
jadi kalau rect itu banyak banget
ekosistemnya karena memang semua orang
bisa mengembangkannya nah sebenarnya
view juga Sama ya bisa dikembangkan sama
orang banyak cuma eh Core teamnya
sendiri sudah membuat eh ekosistem yang
ada jadi seakan-akan memang tidak
sebanyak ekosistem di react kalau kita
menggunakan view nah tapi buat
orang-orang yang pengin mencari stabil
gitu ya Eh stabilitasnya gitu ya tidak
terlalu banyak perubahan dan lain-lain
nah cocok menggunakan karena
ekosistemnya memang sudah dikembangkan
oleh si core team
membernya Oke Sebelum kita mulai kita
akan buat Project terlebih dahulu
ya untuk membuat Project view kita akan
menggunakan feed ya sebagai build
tool-nya Nah kita bisa membuat Project
view menggunakan beberapa perintah ya
Tergantung e nanti tipenya Nah kalau
teman-teman ingin membuat Project view
menggunakan kode javascript Nah kita
bisa gunakan perintar seperti ini NPM
create e Fit latest nama aplikasinya
lalu di sini strip strip strip strip
template view Nah jadi bedanya di
belakangnya view kalau kita menggunakan
typesript itu di belakangnya menggunakan
view TS ya atau typesript Nah
teman-teman bisa lihat di sini
Sebenarnya ya Jadi teman-teman bisa
lihat di sini Nah di sini teman-teman
bisa lihat cara membuatnya jadi kita
bisa gunakan perintah ini nah jadi
teman-teman silakan gunakan perintah ini
ya untuk membuat projectnya Nah sekarang
saya akan coba buat Project ya contohnya
seperti ini NPM create feed latest Ya
belajar viewjs dasar lalu di sini kita
gunakan template-nya adalah view nah
jadi kita pakainya yang view ya karena
saya akan menggunakan kode javascript
Oke kita akan coba nih
Oke kita akan buat Ya saya akan buat
menggunakan printai NPM create ya eh Fit
add latest misalnya lalu
belajar viewjs dasar strip strip
stripstrip template Nah kita gunakan
template-nya adalah view
Oke selesai Nah sekarang kita sudah
punya folder baru namanya belajar viuejs
dasar ya nah jadi teman-teman bisa ee
masuk ke belajar viuejs dasar Nah kita
gunakan e NPM install untuk menginstal
semua dependensinya ya Nah nanti setelah
itu teman-teman silakan nanti buka
menggunakan teks editor yang biasa
teman-teman
gunakan Nah kalau sudah ya Nah ini nanti
teman-teman bisa jalankan menggunakan
perintah NPM Run Dev ya untuk
menjalankannya nah Nanti secara otomatis
dia akan running di port ini ya Nah kita
akan lihat contohnya di
sini nah hasilnya kurang lebih seperti
ini ini halaman ya eh Fit dan juga
view-nya nah ini ada komponen contoh
yang counter ya nah saya akan coba
perkecil dulu nah seperti ini nah jadi
kita sudah selesai membuat projectnya
Nah nanti ya struktur dari foldernya itu
kurang lebih akan seperti ini Jadi ini
adalah struktur dari foldernya jadi ini
seperti folder eh feed biasanya ya
Project feed Biasanya jadi kita ada
bagian public untuk menyimpan e aset
Static file Lalu ada bagian source untuk
menyimpan kode program kita ya contohnya
di sini ada semua komponen-komponen dari
eh view nah Lalu ada di sini ya nanti
ada index html jadi ini adalah entry
point-nya Nah jadi seperti ini ya untuk
struktur foldernya nah silakan
teman-teman buka dulu ya menggunakan
teks editor yang biasa teman-teman
gunakan
Oke seperti biasa hal yang biasa kita
lakukan atau buat ya ketika pertama kali
belajar kita akan membuat aplikasi hello
world ya Nah sekarang kita akan coba
buat halaman hello world menggunakan
view jadi simpel banget kita cukup e
menampilkan tulisan hello world misalnya
seperti itu ya
nah saat kita menggunakan view
teman-teman harus terbiasa dengan yang
namanya SFC ya Jadi ini adalah singkatan
dari single file component Jadi biasanya
di view ya kita akan membuat komponen
dalam satu file atau disebut SFC yaitu
single file component misalnya kita akan
membuat nanti komponen namanya adalah
Hello view Nah maka kita bisa membuat
file-nya namanya adalah Hello
viiew.view jadi akhiran dari komponennya
itu adalah view Jadi bukan JS atau bukan
jsx ya tapi view nah di dalam komponen
biasanya terbagi menjadi tiga bagian
yang pertama itu bagian scriptnya berisi
kode javascript atau typescript
tergantung teman-teman pakainya Lalu ada
template ya ini berisi kode html dan
juga ada style-nya berisi kode CSS nah
hal ini mempermudah proses pembuatan
komponen karena kita tidak perlu membuat
banyak file kita cukup membuat satu file
view nanti teman-teman bisa masukkan
kode javascript kode html dan juga kode
css-nya Oke sekarang kita akan Coba buat
satu buah file ya namanya adalah Hello
view nama komponennya jadi kita akan
buat di dalam folder source komponens
kita akan buat Hello view nah kurang
lebih kodenya seperti ini jadi simpel
sekali di sini misalnya di kode
script-nya nanti saya jelaskan ya Ee
script setup dan lain- itu apa Jadi
intinya kita bikin di sini adalah
scriptnya ini adalah kode javascript
contohnya Hello view lalu di sini
template ya Jadi kita pakainya tag-nya
template untuk mengisi kode html-nya di
sini Jadi ini adalah template nah isinya
kodenya ada di sini nah lalu di sini
kita style Lalu ada Scope ya Nah di sini
kode css-nya Jadi biasanya saat kita
bikin eh view ya file view itu isinya
tiga ada script ada template dan juga
ada style Nah teman-teman jadi masukkan
kode javasipt di sini html di sini dan
juga CSS adanya di sini
Oke kita akan coba langsung praktiikkkan
oke di dalam source di bagian komponen
ya di sini ini Kebetulan sudah ada Hello
world jadi kita bikin file-nya beda ya
Hello view jadi saya akan buat komponen
ya di sini saya akan bikin E teman-teman
kalau mau bikin manual silakan saya akan
gunakan e view komponen di sini nah ini
eh hello view ya nah oke nah jadi
seperti ini
ini nah saya lihatkan dulu LINE
number-nya nah Jadi intinya dia ada
script ya lalu di sini ada setup-nya ini
wajib Ya nanti saya jelaskan untuk apa
Oh di sini template ini Style ya di sini
ada scop-nya juga nah jadi e minimal
saat teman-teman bikin ya teman-teman
bikinnya seperti ini jadi di sini di
bagian template contohnya saya akan
bikin H1 ya ini misalnya contohnya Hello
view nah misalnya seperti ini Lalu di
sini misalnya saya mau tambahkan
konsol misalnya
Hello view nah seperti ini nah lalu di
sini contohnya Saya mau bikin CSS class
namanya Hello lalu di sini colornya
misalnya Green ya Nah lalu di sini saya
mau H1 ini saya gunakan kelasnya adalah
Hello nah saya bisa lakukan seperti ini
Jadi ini contoh sederhana untuk Hello
view Nah sekarang pertanyaannya Gimana
cara menggunakan ini
Oke jadi caranya nya gimana kalau kita
ingin menampilkan komponen untuk
menampilkan komponen kita bisa
menggunakan create app ya Nah ini adalah
function yang dari view-nya Jadi yang
pertama kali itu kita harus bikin
aplikasi view-nya caranya menggunakan
create app jadi nanti di kode javascript
ya kita akan eh Panggil ini create app
nah seperti itu lalu nanti di sini ada
parameter root component jadi komponen
utamanya yang mau ditampilkan nah
contohnya nanti teman-teman ee bisa
lakukan Contohnya seperti ini jadi kita
import app contohnya ya dari nah ini
komponennya lalu kita gunakan create app
lalu di sini ini adalah Eh si
komponennya nah jadi kita lakukannya
seperti ini jadi simpel sekali nanti
kita coba praktikkan Nah selanjutnya
kita nanti bisa Tentukan di mana
komponen yang ditampilkan dengan
menyebutkan ID dari elemennya ya
menggunakan meod moun jadi setelah kita
bikin aplikasi view-nya Kita tentukan
komponennya Apa komponen yang mau
ditampilkan setelah itu kan eh si
komponen yang Harus ditampilkan ke
halaman html-nya Nah teman-teman harus
Tentukan nanti mau di Mount ya
istilahnya itu ya Mau ditampilkannya di
mana kita bisa gunakan meod Mount jadi
ini di sini saat sudah bikin ya nanti
teman-teman bikin E gunakan yang Mount
ini jadi contohnya seperti ini jadi kita
bikin app ya create app Oh di sininya
apa nanti komponennya lalu teman-teman
misalnya langsung Mount ke sini ini
Kalau depannya Crash gitu ya berarti dia
ID ya jadi nanti kita perlu bikin ID eh
yang ada namanya adalah app seperti ini
Oke kita akan coba langsung
praktiikkkan Oke jadi kita akan bikin
contohnya di sini eh source Hello JS ya
nanti isinya di sini kita import dulu
Hello view-nya lalu kita create app
masukkan komponennya adalah Hello view
Yang tadi kita gunakan lalu Mount itu
nanti kita akan mounting atau Tampilkan
di ID ya id-nya adalah app nanti kita
bikin html-nya juga Oke kita akan coba
buat
dulu jadi di sini saya akan bikin file
baru ya E javascript namanya adalah
Hello
Oke jadi kita gunakan e create app Nah
di sini lalu di sini kita import yang
Hello view ya Nah Hello view lalu di
sini Mount ya Nah teman-teman mau
Tampilkan di mana contohnya Saya nanti
mau tampilkannya di app nah seperti ini
jadi simpel sekali jadi Selanjutnya yang
kita lakukan adalah kita harus bikin
halaman html contohnya hello. html lalu
teman-teman di sini bikin ya Div
contohnya di sini id-nya adalah app Nah
nanti kan yang tadi yang komponen yang
ini itu akan dimounting ke APP ya yaitu
nanti akan ditampilkan di sini jadi
nanti ini isinya adalah komponen yang
kita buat di dalam view nah ini
contohnya jangan lupa di sini kita
gunakan tab-nya adalah module ya untuk
yang Hello jas tadi Oke kita akan coba
coba praktiikkkan nah ini sebenarnya
mirip dengan indeks html ya Nah ini ini
sama jadi ini saya akan copy indeks
html-nya saya akan paste lagi di sini
Hello html nah yang membedakan adalah di
sini ini kan sudah id-nya app ya
kebetulan nah ini di sini file-nya kita
ganti ke Hello
JS selesai Nah jadi sekarang kita sudah
membuat halaman Hello html yang akan
mengambil Hello JS di mana Hello JS ini
akan menampilkan komponen dari Hello
view ini
Oke sekarang kita akan registrasikan
dulu ke feed config-nya ya nah jadi
default-nya kan kalau teman-teman
jalankan Ya itu kan dia cuma satu
halaman html ya Nah kalau kita mau
multiple halaman html ya teman-teman
harus ubah Fit config-nya contohnya kita
ubah di Fit config-nya ditambahkan build
roll option-nya ya input-nya Ada index
yang sebelumnya Lalu ada Hello Nah nanti
kita akan coba jalankan ya dan kita akan
coba compile dari si fed-nya Oke jadi di
Fit config-nya di sini ini Kebetulan
default-nya kalau kosongan seperti ini
berarti dia pakainya index html tapi kan
sekarang kita pakainya eh hello html
juga ya Jadi kita di sini tambahkan
build
ya roll up option nah inputnya Jadi
selain index namanya contohnya di sini e
index.html misalnya nah kita juga mau
Hello dia adalah Hello html nah
selesai Oke selesai Nah sekarang kita
akan coba jalankan aplikasinya ya Jadi
kita coba jalankan saya Buka terminal
dulu Nah kita gunakan perintah NPM Run
Dev ya nah selesai teman-teman silakan
ee buka ini ya jadi saya akan coba
buka Nah ini saya akan ganti halamannya
ee tadi itu Hello ya
hello.html Nah lihat di sini keluar ya
Hello view
jadi simpel banget isinya jadi hanya
Hello view saja Oke Nah jadi seperti itu
ya kita sudah berhasil Nah kita akan
coba stop dulu ctrl
c Nah sekarang saya mau coba build ya
Apakah nanti halaman Hello saya ada atau
tidak jadi saya gunakan perintah NPM Run
build ya nah selesai nah ini harus saya
masuk ya Nah ini masuk eh index dan juga
Hello Nah nanti projectnya ya hasil
dariil asinya itu ada di distribution
sini nah jadi ini sudah ada Hello html
dan semua komponennya ada di sini ya
sudah dicompile oleh eh fed-nya jadi
teman-teman nanti ketika mau menjalankan
di server Ya itu kan Eh sudah hasil
optimal ya yang dikompal jadi
teman-teman tinggal eh distribusikan
yang di dalam folder distribution ini
nah jadi seperti itu ya caranya membuat
Hello world ya menggunakan viuejs
sebelum kita lanjut belajar viuejs ada
yang harus kita ketahui ya namanya
adalah api
style jadi saat ini view menyediakan dua
api Style ya untuk membuat aplikasi
menggunakan viewjs ada yang namanya
options api ada yang namanya
compositions api Nah saat versi view 2
ya api style yang digunakan adalah
options api Nah Tapi saat versi view 3
api style yang baru ya yang EE digunakan
itu namanya adalah composition api Nah
tapi dua option ini ya Atau Dua style
ini ini masih bisa digunakan dua-duanya
nah tapi option api ya jadi Walaupun dia
itu e pertama kali adanya di view 2 nah
tapi tetap dia bisa digunakan di view 3
jadi tidak ada masalah jadi nanti kalau
teman-teman masih lihat tutorial
menggunakan eh option api misalnya nah
itu sebenarnya masih bisa diprakkkan di
view 3 nah Nah tapi di materi ini kita
hanya akan menggunakan composition api
jadi kita tidak akan menggunakan option
api Nah kenapa karena ketika kita
menggunakan view 3 itu memang
direkomendasikan menggunakan composition
api Nah tapi sebelumnya ya Nah kita akan
coba di materi ini lihat sekilas
perbedaan dari options api dan
composition api jadi biar teman-teman
kebayang perbedaannya Seperti apa Nah
tapi nanti kita praktiknya selalu akan
menggunakan composition api
Oke kita bahas yang pertama adalah
options api Nah dengan kita menggunakan
option api kita akan membuat logic dari
komponennya itu menggunakan object
options namanya Nah nanti object option
itu akan berisi data method ya dan juga
mounted nah jadi sebenarnya option api
itu lebih rapih ya karena saat
teman-teman bikin logic aplikasinya itu
teman-teman harus bikin dalam bentuk
objek jadi nanti datanya difinisikan di
bagian data metodnya di bagian method
dan montednya di bagian monted misalnya
seperti itu Nah jadi nanti properties
itu difinisikan di options ya Nah nanti
dia diekspos ke Instance dari si
komponennya secara otomatis nah option
api itu sebenarnya lebih rapi
terlihatnya kalau nanti teman-teman
perhatikan karena dia dibungkus dalam
sebuah objectek options namanya nah tapi
pada kasus yang sangat kompleks option
api akan lebih sulit digunakan Nah jadi
option ya itu memang sangat cocok kalau
untuk pemula karena dia akan sangat rapi
sebenarnya nah tapi ketika skala
projectnya itu sudah mulai membesar nah
kadang-kadang tidak atau kurang
fleksibel ketika menggunakan options
api Nah ini adalah contoh dari options
api jadi saat kita membuat script di
dalam komponennya itu langsung di
dalamnya kita gunakan export default dan
di sini adalah objek objeknya itu nanti
ada bagian yang namanya data misalnya
gitu ya Ada method misalnya Lalu ada ee
Ini adalah eh live cycle hooks ya ada
mountted dan yang lain-lain Jadi intinya
lebih rapi jadi ada bagian data kita
kembalikan ini adalah data-data yang
nanti bisa digunakan di komponen
contohnya di sini adalah data con Nah di
sini kita bisa gunakan datanya con-nya
misalnya di di template-nya nah atau di
sini ada meode namanya adalah increment
misalnya ya Nah di sini kita gunakan
ketika diklik kita manggil metode
incrementen Jadi sebenarnya kalau
teman-teman perhatikan ini lebih rapi
jadi kita buat dalam bentuk objek
seperti ini jadi semua variabel gitu ya
data-data itu kita simpan di sini semua
metode-metode kita simpan di sini
misalnya dan semua life cycle ya kita
bikin tergantung nama Life cycle-nya
nanti kita bahas juga ini Kalau options
api Nah selanjutnya di view 3 itu
dikenalkan composition api Nah dengan
composition api kita akan membuat logic
component menggunakan import function
Jadi sebenarnya ini justru lebih ini ya
lebih fleksibel karena ya kita bisa
menggunakan kode javascript suka-suka
kita nah biasanya saat membuat script ya
komposition ini akan menggunakan script
depannya adalah set up ya jadi script
set up seperti ini nah jadi bukan script
lagi Jadi kenapa tadi itu kita
praktiknya kok pakainya script Lalu ada
setup-nya nah ini untuk menandai kalau
kita menggunakan composition api Nah
atribut setup ya itu digunakan sebagai
penanda untuk view melakukan proses
transformasi sehingga nanti membolehkan
kita menggunakan composition api Nah
Sebenarnya ya di balik layar view itu
sebenarnya akan mengubah dari
composition api yang kita gunakan itu
menjadi options api Nah tapi kita
jadinya tidak perlu melakukannya secara
manual lagi jadi biarkan proses
kompilasi view-nya itu yang
eh melakukan hal tersebut nah
composition api itu kadang lebih sulit
dimengerti oleh pemula biasanya Kenapa
karena mungkin kan e Tiap orang bisa
bikin kode JavaScript suka-suka dia gitu
ya jadi seakan-akan ya semua di bagian
script ini kodenya istilahnya kode
javascript dia mau bikin variabel di
bagian atas di bagian bawah di tempat
lain gitu ya itu enggak masalah
suka-suka dari si pembuatnya nah tapi
keuntungan dari composition api itu
sangat fleksibel dan juga cocok untuk
skala Project yang besar karena dia
fleksibel tidak terlalu ini ya terlalu
eh mengikuti aturan dari yang options
FPI jadi dia bebas pembuatan kode
javasipft-nya ya mungkin kadang-kadang
untuk pemula yang membaca kodenya akan
lebih bingung tapi sebenarnya kalau
sudah mengerti ya tentang fitur-fitur
view harusnya akan lebih mudah ya karena
mirip seperti kita melihat kode Eh ini
kode eh javascript biasanya
Oke ini adalah contoh kode composition
api jadi kita gunakan script setup nah
seperti biasa teman-teman kalau mau
import ya import seperti ini gitu ya
lalu ketika mau bikin variabel ya
tinggal bikin seperti ini kalau mau
bikin function ya tinggal bikin function
kalau mau manggil function ya manggil
function seperti ini jadi ini lebih
sebenarnya lebih sekilas mirip banget
kode javasip yang biasa kita gunakan nah
tapi semua ini nanti sebenarnya akan
ditransformasi menjadi options api tapi
kita tidak Peru lakukan secara manual
itu nanti dilakukannya oleh viewjs-nya
Nah jadi ini adalah composition api jadi
seperti ini jadi nanti kalau di dalam
template-nya kita akan manggil function
ketika diklik Contohnya incremen yaitu
otomatis manggil Yang ini ketika kita e
gunakan atau ambil variabel k Nah itu
manggilnya yang ini seperti itu Nah jadi
ini adalah composition api Nah di kelas
ini kita akan fokusnya menggunakan
composition api ya karena ini yang
direkomendasikan ketika teman-teman
menggunakan view
3 sekarang kita bahas tentang
template seperti yang sudah kita
praktiikkkan sebelumnya ya Keti ketika
membuat halaman Hello view itu di dalam
komponen terdapat bagian yang namanya
template nah template ini ini nanti
berisikan kode html yang akan kita buat
nah tapi sebenarnya kode html ini tidak
langsung ditampilkan melainkan nanti
view akan melakukan kompilasi menjadi
kode javascript Lalu nanti ditampilkan
ke dalam halamannya menggunakan Dom ya
atau dokumen object model Jadi bukan
bulat-bulat langsung ditampilkan ya
karena kan nanti kita bisa menambahkan
beberapa ee Script ya ke dalam SI logic
si kode
template-nya oke yang pertama kita akan
bahas tentang teks interpolation nah
salah satu hal yang biasa dilakukan di
template biasanya adalah mengambil data
teks untuk ditampilkan nah view
menggunakan sintx kurung kurawal double
ya atau Mage untuk mengakses data dari
komponen jadi nanti di bagian scriptnya
teman-teman bisa bikin banyak variabel
ya Nah nanti ee ketika teman-teman mau
akses di dalam E template-nya itu
teman-teman gunakan kurung kurawal
double jadi dia itu terinspirasi dari
library namanya adalah mastage Jadi
kalau teman-teman baca ya Mage Ini
kebanyakan dia menggunakan kurung
kurawal du ya Jadi kalau teman-teman e
lihat di sini nah tapi tidak semua logic
yang ada di sini itu bisa digunakan Ya
nah tapi lebih ke terinspirasi dari
library mastage ya menggunakan kurung
kurawal 2 nah text interpolation itu
juga akan menampilkan text ple ya jadi
kan teks dalam bentuk html Jadi kalau
teman-teman ee nanti itu misalnya
teman-teman memasukkan kode html nanti
dia akan ditampilkannya dalam mode
Escape ya Nah jadi teman-teman harus
diperhatikan jadi jangan berharap
kodenya akan ditampilkan dalam bentuk
html nanti kita akan lihat contohnya
Oke contohnya di sini misalnya di Hello
view kita akan bikin variabel namanya
Hello Nah di sini isinya adalah B Hello
view B Nah teman-teman mungkin berpikir
oh nanti biar dia Bold atau light
lain-lain dan sebagainya lah ya Nah
Ketika teman-teman nanti Tampilkan di
sini ya nanti B ini beneran tampil gitu
ya jadi dia itu bukan sebagai eh kode
html di sini tapi benaran teks biasa aja
jadi nanti kode-kode Sintak html-nya itu
akan di ee Escape ya Eh bukan
dihilangkan tapi nanti dia ditampilkan
eh seperti ini adanya Oke kita akan coba
nih jadi teman-teman untuk mengakses
variabel yang ada di sini teman-teman
bisa gunakan kurung kurawal 2 kurung
kurawal dua seperti ini teman-teman
tinggal masukkan di sini ee variabel
yang mau diakses seperti itu Oke kita
akan coba
lihat Oke jadi di sini di Hello view-nya
kita akan coba ya jadi saya akan buat di
sini cons misalnya Hello Ya nah saya
akan buat di sini Hello view nah saya
akan tambahkan B misalnya lalu di sini B
lagi Ya Nah Oke saya akan coba tampilkan
di sini jadi saya tampilkannya pakai e
kurung kawal du di sini Hello nama
variabelnya saya save Nah teman-teman
lihat di sini
hasilnya jadi muncul juga ya b-nya
seperti ini jadi jangan berharap ini
akan jadi kode html Nah jadi hasilnya
seperti ini jadi untuk mengambil ya
variabel-variabel yang ada di sini itu
teman-teman tinggal panggil aja langsung
di sini ya nah jadi seperti
itu Oke kalau misalnya teman-teman E
penginnya Oh saya penginnya tetap
beneran row html-nya juga ditampilkan ya
sebagai nanti elemen di dalam eh
template-nya Nah jadi kan text
interpolation itu aman dari bahaya yang
namanya crosset scripting ya Jadi
teman-teman kalau mau inject kode html
dia tidak akan bisa jadi nanti dia akan
tampil apa adanya seperti ini nah nah
sehingga kalau teman-teman sengaja nanti
mengirim kode teksnya dalam bentuk html
view tidak akan menampilkan dalam bentuk
html tapi beneran teksnya nah tapi
kadang-kadang kita mungkin memang ingin
atau ada kebutuhan ingin menampilkan
berupa html-nya asli gitu ya Nah pada
kasus seperti ini kita bisa menambahkan
ee atribut yang namanya
vhtml Nah vhtml ya dalam view itu
disebut dengan directive namanya Jadi
directif sebenarnya ya Nah directif itu
selalu diawali dengan v depannya jadi
semua nanti atribut yang depannya V itu
kita bilang namanya adalah directif
sebenarnya Nah jadi untuk menampilkan
kalau teman-teman beneran mau Oh saya
beneran mau dalam bentuk html-nya gitu
ya Nah kita bisa gunakan V html Nah
nanti di sini value-nya teman-teman
tinggal Sebutkan variabelnya di mana Nah
Contohnya seperti ini Nah kita gunakan
yang tadi sebelumnya ya Hello contohnya
ya Nah di sini teman-teman kalau
Tampilkan Hello kayak tadi itu Kan
hasilnya ini ya Ee hasilnya pasti muncul
nih h1-nya Nah lalu di sini saya bikin
Div misalnya lalu saya gunakan V
html sama dengan hello hello di sini
adalah variabel yang Hello di sini nah
jadi otomatis Ketika saya panggil Hello
maka ini semua kode yang ada di sini
akan dimasukkan ke dalam Div di sini dan
dia akan benar-benar ditampilkan sebagai
html elemen Nah kita akan coba ya
Oke jadi di sini misalnya ya kita akan
coba ganti ya Eh jangan B tapi H1
misalnya nah seperti ini Nah kita akan
coba di sini saya akan bikin Div ya Nah
kalau saya tampilkan di sini Hello lagi
itu lihat hasilnya tetap ya muncul
seperti ini nah saya enggak mau nih Nah
caranya gimana caranya kita tidak
Tampilkan seperti ini caranya ya Jadi
kita tampilkan menggunakan V html sama
dengan Nah di sini nama variabelnya
yaitu adalah Hello Saya save Nah lihat
dia muncul Hello view seperti ini nah
jadi seperti ini ya kalau teman-teman
menggunakan template jadi nanti simpel
banget ketika teman-teman mau mengakses
yang ada di template di sini ya itu
teman-teman tinggal nanti gunakan tanda
m test seperti ini ya atau kurung
kurawal dua kali Nah nanti kalau
teman-teman pengin nampilkannya dalam
beneran bentuk html aslinya nah
teman-teman gunakan directive V html
seperti
ini sekarang kita bahas tentang template
atribut m test itu tidak bisa digunakan
pada atribut di elemen jadi kalau
teman-teman mau menggunakan ee tanda Mes
di dalam atribut eh di dalam elemen
html-nya itu tidak bisa digunakan nah
jikalau kita ingin menggunakan variabel
pada atribute di elemen ya kita perlu
menggunakan directectivep Ya itu namanya
adalah V bind lalu di sini v bind titik
du di sini nama atributnya Nah baru sama
dengan teman-teman bisa ambil dari
variabel nah dan karena menggunakan
vbind itu sering sekali dilakukan maka
view juga itu menyediakan shortcut untuk
menggunakan vbind ya nah cukup gunakan
titik du lalu diikuti dengan nama
atributnya misalnya titik du id titik2
classas dan lain-lain Nah itu sebenarnya
sih lebih ke biar mudah ya dibanding
kita harus mengetikan V bind nama
atributnya apa gitu ya itu lumayan
panjang teman-teman bisa langsung ganti
aja menggunakan titik du ee nama
atributnya selesai nah bahkan kalau kita
ingin menggunakan variabel yang sama ya
dengan nama atributnya kita tidak perlu
menggunakan contohnya titik du id = id
misalnya sudah ada nih Id ini di dalam
ini ya di dalam kode javascript-nya Nah
kita bisa langsung menggunakan titik du
id selesai Nah jadi otomatis akan di
binding ya Nah antara ID dengan variabel
ID nah jadi ini namanya adalah atribute
binding ya Nah kita akan coba nih kita
akan lihat contohnya nah contohnya di
sini misalnya ya kita punya di sini
kelas hello ya nama variabelnya dan
isinya adalah Hello nah saya mau
misalnya di dalam H1 ee kelasnya itu
saya saya ambil dari class Hello ini
variabel class Hello ini Nah kita
gunakan V bind ya titik du class sama
dengan di sini adalah kelas hello CL
Hello adalah ini jadi otomatis dia
isinya adalah Hello nah atau kalau
teman-teman sudah ada misalnya di sini
kan ID ya E namanya Hello nah dibanding
saya mengetikan eh V bind ID = ID juga
nah kita bisa gunakan shortcut
langsung.ti2 ID nanti dia akan nyari
variabel yang sama ya ya di sini adalah
id nanti dia pakainya id atau di sini
kita tidak perlu pakai e v bind Ya itu
teman-teman bisa gunakan titik du class
jadi ini sama aja kayak v bind e class
jadi kita gunakan titik dua class sama
dengan ini adalah variabelnya
variabelnya di sini adalah class Hello
Nah jadi ada banyak caranya ya kalau
teman-teman mau mengubah e template
atribut Nah kita akan coba nih
prakikkkan Oke jadi misalnya kan di sini
adalah kelasnya Hello Ya nah di sini
kita akan bikin misalnya cons eh class
Hello sama dengan Hello nah saya mau
misalnya yang kelas ini saya mau ambil
dari kelas hello nah ini enggak bisa
kalau teman-teman gunakan m tes seperti
ini contohnya kelas hello ya Nah seperti
ini Nah Lihat ini enggak bisa lihat dia
tidak berubah ya dia tidak berubah
menjadi kelas hello karena di sini
namanya kebetulan Hello jadi kita bisa
enggak bisa lakukan seperti itu Nah
terus gimana caranya Caranya adalah kita
gunakan directive ya Jadi kita gunakan
directive V bind ya atau binding
contohnya di sini nama atributnya adalah
class nah sama dengan misalnya kelas
hello ini kelebihan nah seperti ini coba
save nah hasilnya dia berubah menjadi
hijau lagi nah termasuk Kalau yang ini
contohnya saya juga pengin ya nah saya
bisa gunakan yang sama atau shortcutnya
bisa langsung titik du nama atributnya
contohnya kass sama dengan class Hello
nah lihat sama seperti ini Nah kalau
teman-teman di sini sudah punya
contohnya eh cons ID
sama Hello Ya nah saya mau di sini
ditambahkan ID juga nah kita kan bisa
gunakan e titik du id sama Id Ya seperti
ini Nah kita bisa lakukan seperti ini
Nah karena nama variabelnya ini sama ya
dan dan nama atributnya sama nah ini
kita bisa gunakan shortcut langsung
seperti ini aja Nah untuk lebih jelas
kita coba spek elemen ya Yang ini
inspect Nah kita cek
elemennya yang ini H1 ya Nah lihat di
sini kalau teman-teman Perhatikan ya ini
id-nya adalah Hello Berarti benar ya
id-nya adalah Hello seperti ini jadi
sama ya sesuai Nah jadi teman-teman bisa
lakukan seperti ini
Oke kita bahas tentang bullan atribut
nah di beberapa kasus ada atribut yang
value-nya adalah bullan true atau false
Nah contoh misalnya atribut disabled dan
juga check gitu ya Nah pada elemen input
nah pada kasus ini directive bind juga
bisa mendukung value bullan jadi
teman-teman tinggal gunakan value Bulian
ya Nah Contohnya seperti ini kita akan
tambahkan di sini variabel button
disabled misalnya ya Nah ini adalah true
Nah di sini teman-teman bisa gunakan
disabled sama dengan button disabled Nah
jadi kita bisa pakainya seperti ini
kalau misalnya yang atribut kan e bukan
ini ya bukan disabled sama dengan true
ya sebenarnya nanti kita akan lihat eh
hasil dari html-nya Nah jadi kalau
teman-teman nanti punya ini punya
eh button misalnya di
sini button ya contohnya e This is
button Nah kita lihat kalau teman-teman
mau disabled itu kan biasanya tambahkan
disabled sudah seperti ini ya Nah
hasilnya jadi seperti ini Nah ini kan
jadi ggak ada disabled sama dengan true
kayak gitu enggak ada gitu ya nah jadi
adanya pokoknya disaed seperti ini nah
ini tipenya berarti Bulian kalau seperti
ini nah jadi kita bisa gunakan contohnya
eh button disabled sama dengan true ya
langsung seperti ini Nah jadi di sini
kita gunakannya titik DU disabled sama
dengan button disabled nah hasilnya
lihat tetap ini disabled kalau kita
perhatikan di sini ada button Nah lihat
ada disaed-nya seperti ini ya nah jadi
ini ada disabled-nya Nah jadi kalau kita
jadikan ini eh false misalnya ya Nah
lihat ya dia Jadi enbled kalau
teman-teman perhatikan di sini di
buttonnya itu tidak ada disaednya nah
jadi atribut ya E atribut binding juga
bisa teman-teman lakukan di tipe
atributnya yang
Bulian nah Selain itu ada yang namanya
multiple atribut eh directive e v bind
ini atau binding ini itu juga mendukung
mengubah beberapa atribut sekaligus ya
menggunakan javascript object Nah kita
hanya perlu siapkan data objek yang
berisi field sesuai dengan nama
atributnya nanti teman-teman bisa
gunakan V bind seperti ini Oke contohnya
misalnya yang tadi misalnya saya akan
simpan di dalam data ya id-nya Hello
kassasnya adalah Hello Nah jadi saya
bisa langsung menggunakan vbind sama
dengan data jadi nanti semua ini akan
dijadikan atribut ke h1-nya Nah jadi
seperti ini Nah kalau teman-teman Oh ini
kan saya sudah bikin dalam bentuk objek
Nah di sini kelasnya Saya mau ngambil
yang kelas di sini nah teman-teman juga
bisa gunakan data titik class jadi ini
bisa mengakses nested object juga atau
bahkan nanti kalau teman-teman mau
mengakses Aray itu juga bisa nah seperti
itu Nah jadi kita bisa lakukan seperti
ini Jadi ini tidak perlu satu-satu ya
jadi teman-teman siapkan objeknya yang
penting ini key-nya sesuai dengan nama
atributnya Nah teman-teman tinggal
gunakan V bind sama dengan Nah di sini
adalah variabelnya adalah data yaitu
yang ini Oke kita akan coba
lagi Oke jadi ini kan lumayan nih ya Eh
kalau harus kita bikin banyak nih
apalagi kalau nanti atributnya ada 5
atau 10 gitu ya Nah ini kita bisa wap
dalam objek misalnya di sini e cons data
sama dengan nah seperti ini ini class
nanti saya pengin dia
Hello nanti id-nya juga di dia Hello
juga nah seperti ini Jadi ini saya bisa
hapush nah seperti ini Nah nanti ini
jadi enggak perlu ID saya tinggal V bind
ya jadi enggak perlu atributnya itu sama
dengan ini adalah data nah seperti ini
nah ini berarti yang kita lakukan kelas
ini kan enggak ada ya kassas hell-nya
sudah tidak ada Jadi kita ambil yang
data titik yang kelas nah seperti ini
nah hasilnya Harusnya sama seperti yang
sebelumnya Nah jadi ini adalah template
atribut jadi berbeda dengan yang
biasanya ya yang eh di teks Biasanya
kalau teks biasanya di sini kan kita
menggunakan Mage tapi kalau yang untuk
atribut nah teman-teman gunakan yang
directive binding
ini sekarang kita bahas javascript
expression di
template javascript expression adalah
kode yang menghasilkan nilai di
javascript ya Mulai dari teman-teman
mengakses variabel sampai memanggil
function misalnya nah di view kita bisa
menggunakan javascript expression di
mastage ya dan juga directive value nah
tapi walaupun kita bisa membuat kode
javascript apapun nah tapi untuk
keamanan view membatasi akses ke Global
features yang ada di browser nah saat
ini view hanya membatasi akses ke
feature Global yang ada di sini nih
kalau teman-teman pengin Perhatikan ya
jadi di dalam kode javascript
expression-nya itu teman-teman cuma
diperbolehkan memanggil kode glob
javascript itu yang ada di sini
contohnya Infinity undefine none isinite
dan lain-lain ya nah jadi teman-teman
bisa akses di sini nah jadi tidak bisa
teman-teman di dalam eh expression
javascript-nya itu tiba-tiba memanggil
window contohnya Nah itu enggak bisa Nah
kalau teman-teman pengin mengakses itu
ya teman-teman harus aksesnya langsung
di eh kode javascript-nya jangan di M
test-nya nah tapi kalau di masage ya itu
teman-teman cuma dibatasin yang boleh
itu cuma di bagian
sini nah
Oke jadi contohnya misalnya teman-teman
bisa tuh eh sebelumnya contohnya di sini
kita Panggil yang Hello tapi teman-teman
pengin jadikan upper casase contohnya
kita bisa gunakan titik to upper casase
Nah jadi ini bisa Kenapa karena ini kan
tetap mengembalikan nilai ya dia jadi
javascript expression nah atau contohnya
di sini teman-teman 100 * 200 itu juga
bisa nah jadi selama hasilnya adalah
berupa value dan nanti dia bisa
ditampilkan dalam bentuk teks nah
otomatis bisa dilakukan jadi teman-teman
contohnya nanti bikin ee atau manggil
sebuah eh function ya itu juga bisa
sebenarnya nah tapi kalau teman-teman
mau memanggil yang global eh variabel
atau Global objek yang ada di browser ya
tadi dibatasinnya ya dibatasinnya cuma
ada yang di sini aja tapi kalau
teman-teman bikin sendiri nanti kodenya
itu bebas teman-teman bisa ee bikin nah
tapi kalau teman-teman mau mengakses
feature yang ada lebih di luar dari yang
tadi diperbolehkan ya teman-teman harus
Bikinnya di kode javascript di sini jadi
enggak boleh dari sini Oke kita akan
coba ya jadi misalnya yang tadi ini kan
Hello teman-teman Mau ee Panggil titik
to upper case Misalnya ini juga bisa
atau kita bikin H2 di sini contohnya di
sini contohnya 100 * 200 itu juga bisa
nah lihat jadi hasilnya seperti ini ini
jadi uppercase contohnya ini jadi ee
rp0.000 misalnya nah teman-teman mau
lagi yang lain contoh nya ya silakan
jadi teman-teman bisa lakukan seperti
itu jadi di sini tuh tidak hanya
teman-teman hanya memanggil contohnya
variabel ya Jadi kalau teman-teman eh
mau memanggil function juga bisa atau
teman-teman di sini sudah punya function
contohnya function eh hello kita
returnkan contohnya di sini hello world
gitu ya kalau teman-teman pengin Panggil
di sini itu silakan aja contohnya H2
kita Panggil Hello misalnya ya Nah
seperti ini itu juga bisa
Oh hellon-nya sudah ada ya sorry ini
Hello function nah ini kita coba Hello
function Nah lihat di sini keluar hello
world nah seperti ini Jadi boleh ya
Selama dia menghasilkan nilai ya atau
namanya adalah e javascript
expression sekarang kita bahas tentang
directive
ya directif itu adalah atribut spesial
dengan prepix awalannya adalah V ya Jadi
kalau teman-teman melihat awalannya ada
V yaitu adalah directive kalau di viewjs
nah view memiliki banyak sekali
directive seperti yang sudah kita bahas
sebelumnya ya Ada directive vhtml ada
directive vbind ya dan Sebenarnya masih
banyak directive yang lainnya nah
directive biasanya memiliki value di
mana value di directive itu adalah
javascript expression kecuali nanti ada
directive V4 dan juga ada Von dan juga
ada V slot nah k karena directif di view
itu sangat banyak jadi kita tidak akan
bahas dalam satu chapter ini ya J kita
akan bahas di materi-materi selanjutnya
ya karena kebutuhan dari tiap directif
itu berbeda-beda jadi kita bahasnya
sambil berjalan
oke nah tapi kita perlu bahas
standarisasi dari directif-nya dimulai
dari ada yang namanya directive argument
nah beberapa jenis directive itu bisa
memiliki yang namanya argumen nah
directive argumen itu ditandai dengan
tanda titik du nah jadi setelah
directif-nya jadi seperti contohnya
Sebelumnya kan kita bahas tentang
directif e v bind ya Nah V bind itu kan
ada eh argumennya ya Nah contohnya ada
vbind.2 harep nah HP ini itu adalah
argumen jadi setelah eh nama
directif-nya contohnya di sini vbind
lalu titik du Nah di sini ini adalah
nama argumennya Nah jadi ini harep
adalah Eh pada vbind ini ini namanya
kita bilang argumen nah J Jadi selain
vbind ada juga Contohnya seperti
directif V on jadi di sini ada V on
contohnya titik du klik Nah klik ini
adalah argumen nah ini adalah
directifnya jadi ini directif dan ini
adalah argumennya Nah kita akan bahas
Lebih Detail nanti di materi sendiri ya
Tergantung nanti kita pilih directif
yang
mana Nah selain misalnya eh Kita
tentukan ada directive argumen Nah
kadang-kadang kita butuh juga yang
namanya Dynamic argument nah directive
juga mendukung yang namanya Dynamic
argument yang artinya nama argumennya
itu sebenarnya bisa menggunakan
javascript expression Nah untuk
menggunakan Dynamic argumen kita bisa
menggunakan kurung kotak seperti ini nah
di mana Di dalam kurung kotaknya kita
bisa menambahkan javascript expression
nah misalnya kita bisa gunakan V bind
contohnya di sini ya kurung kotak lalu
di sini from variabelnya apa Nah jadi
kalau teman-teman Oh saya pengin ini tuh
dinamis bisa nanti ada HP ada source ada
class ada ID dan lain-lain misalnya nah
Nah kita mau simpan di dalam variabel
itu juga bisa Oke nanti kita gunakan
vbind nah ini directif-nya nah
argumennya dari variabel di sini nah
jadi nanti variabel ini adalah variabel
yang ada di javascript nah ekspektasi
value dari Dynamic argumen itu harus
adalah string jadi ini variabelnya atau
nanti kalau teman-teman panggil Eh
misalnya objectek dan lain-lain itu
intinya dia harus string Ya nah tapi
selain string ya Kita sebenarnya bisa
gunakan directive N0 kalau teman-teman
mau ee membatalkan atau menghapus dari
si directif-nya Jadi kalau teman-teman
nanti isinya di sini adalah nol maka
secara otomatis yang directive bind ini
akan
dibatalkan Nah selanjutnya ya ada yang
namanya modifier modifier adalah subfix
ya atau akhiran yang terdapat di
directif nah biasanya dia dia diawali
dengan tanda atau karakter titik nah
beberapa directif itu memiliki modifier
nah tidak semua tapi beberapa ada
contohnya yang punya modifier itu
directive Von nah misalnya nanti
teman-teman akan belajar yang namanya
contohnya di sini directive V on ya lalu
di sini ada submit ini adalah argumennya
titik prevent nah ini adalah
modifier-nya jadi ini adalah
directif-nya ini argumennya ini
modifier-nya nah jadi Von adalah
directif-nya submit adalah atribut atau
modif argumennya nah prevent adalah
modifier-nya nah sedangkan on submit ini
adalah value-nya Nah jadi ini adalah
modifier-nya J nanti teman-teman
harapannya tidak bingung ya kalau ada
bentuk seperti ini jadi yang penting ini
adalah directifnya kalau ada titik dua
di sini berarti adalah argumennya kalau
ada titik berarti ini adalah
modifier-nya oke sekarang pertanyaannya
ada berapa banyak sih directif di viewjs
Nah untuk melihat seluruh daftar
directive kita bisa lihat di halaman ini
Nah ini banyak banget ya nanti kalau
teman-teman lihat nah kita tidak akan
bahas di ini kita akan bahasnya Nanti
sambil berjalan di materi-materi
selanjutnya jadi kalau kita perhatikan
di sini ini ada yang namanya Build in
direectif Nah kita bisa lihat di sini ya
Ada banyak ya sebelumnya kita sudah
bahas tentang V html contohnya ya Nah
Lalu ada juga V bind ya Nah Sebenarnya
masih banyak directif yang lainnya nanti
kita akan bahas sambil
berjalan sekarang kita bahas tentang
state
ya saat kita membuat halaman web kita
mungkin akan menyimpan data ya atau kita
bilang state ya di javascript nah
misalnya ketika kita membuat halaman
untuk menampilkan data counter misalnya
ya jadi berapa banyak pengguna misalnya
mengklik sebuah tombol nanti kita simpan
dalam data counter Nah kita bisa
menyimpan state ya atau data saat ini di
javascript-nya nah Bedanya apa dengan
variabel biasa ya Nah nanti kita akan
lihat ya Ee bedanya dengan variabel
biasa oke nah kita akan coba praktik ya
Nah contohnya teman-teman Sekarang kita
akan coba buat halaman yang menampilkan
data counter Lalu nanti ketika tombolnya
diklik ya nanti nilai counternya dia
akan naik Nah kita akan bikin halamannya
namanya counter html nanti kita
registrasikan ke Fed nanti kita buat
script javascript-nya di counter JS lalu
kita akan buat komponennya di counter
view Oke kita akan langsung prakkkan
saja
Oke jadi kita akan registrasikan di feed
dulu ya di sini saya akan coba tambahkan
di sini counter ini file-nya nanti
counter html nah saya akan copy yang
Hello paste di sini counter Nah kita
ubah ya ini counter JS Nah kita buat
dulu berarti file-nya di
sini counter JS ya Atau saya copy paste
aja yang
Hello counter JS nah ini nanti kita akan
ganti ya Eh counter ini nanti file-ya
adalah counter view ini counter Oke ini
masih error ya karena file-nya belum ada
Oke kita akan buat di sini berarti view
component namanya adalah counter
Oke
selesai Oke jadi nanti kurang lebih
seperti ini misalnya ya Jadi kita akan
bikin eh di sini adalah con ya sama 0 ya
jadi kita buat dulu con-nya adalah 0
lalu kita bikin sebuah function untuk
melakukan incrementen men Nah di sini
con-nya kita plus-pluskan jadi kita
naikkan counternya nah lalu ya kita
ingin Tampilkan data counternya di
sebuah eh elemen ya jadi di sini
contohnya H1 saya bikin id-nya adalah
con Nah di sini counternya adalah
pertama kali muncul adalah con berarti
kan ini satu Ya nah tapi setelah itu
saya pengin ganti terus misalnya ya nah
gimana cara gantinya nah saya bisa
gunakan documen get Element by ID
contohnya Ini con berarti saya dapatin
elemen ini lalu inner tex-nya saya ganti
jadi counter yang baru seperti ini jadi
nilainya saya update kalau kita tidak
gunakan seperti ini maka ini tidak akan
berubah nanti kita lihat deh contohnya
Nah untuk saya kalau mau e memanggil
incremen ini kita bisa gunakan directive
e Von ya Nah V on.2 Klik nanti untuk
detailnya kita akan bahas di materi
sendiri jadi teman-teman bisa praktikkan
dulu sekarang jadi kita gunakan button
lalu V on ini directive untuk
menambahkan eh event ya event nah V on
klik ya Jadi kalau diklik tombolnya saya
akan Panggil function increment jadi
saya panggil increment ini Oke kita akan
coba lihat hasilnya
Oke jadi di sini kita bikin dulu ya cons
eh sori karena dia bisa berubah ya kita
gunakan LED count e sama dengan 0 dulu
nah Lalu setelah itu kita bikin function
increment ya Nah ini count plus+ Oke
kita cuma seperti ini misalnya ya kita
akan coba di sini ini ini saya simpan
dalam Div misalnya H1 ini counternya
misalnya con ya Nah seperti ini nah ini
saya tambahkan di
sini button increment lalu di sini eh V
on Klik sama dengan increment nah
selesai Oke saya akan coba buka di sini
tadi Eh counter. html Oke saya akan Coba
klik ya Nah kalau kita klik ini di sini
enggak berubah padahal di sini
saya ya memanggil counter countoun Nah
kenapa tidak berubah karena memang kalau
saya klik ya ini halaman ini tidak akan
di istilahnya itu adalah di ee buat
ulang ya atau di-oad ulang jadi cuma
sekali aja muncul seperti itu jadi
walaupun nanti counter ini berubah kita
akan coba tambahkan misalnya ya konsol
info Nah jadi di sini ini misalnya
eh
increment
counter con misalnya seperti ini saya
akan coba lihat konsol-nya di
sini saya akan Coba klik increment Nah
Lihat increment counter kosong habis itu
1 2 3 dan seterusnya ya dia naik terus
tapi di sini tidak muncul Nah karena ini
cuma sekali doang di tampilkannya atau
diendernya istilahnya nah Oleh karena
itu untuk mengubah ini kita bisa gunakan
di sini contohnya saya tambahkan id eh
id-nya adalah con nah lalu di sini ya
setelah saya naikkan saya gunakan
dokumen eh get Element by id-nya con
lalu inner eh teksnya saya ganti jadi
contohnya di sini counter ya ini kita
ambil dari
con selesai Nah sekarang kalau saya coba
incremen nah liat berubah nah seperti
ini jadi kita sudah selesai ini kalau
saya refresh nah dia kembali lagi dari
nol Ya karena dia e dioad ulang
halamannya Nah jadi ini cuma disimpan di
javascript-nya saja
Oke jadi pada kode sebelumnya kita
mengubah counter secara manual dan
menggunakan manipulasi Doom nah
sebenarnya hal ini tidak
direkomendasikan lagi kalau kita
menggunakan kan view nah view itu
menyediakan fitur namanya adalah
reactive state fungsinya sama untuk
menyimpan state ya atau data nah terus
Bedanya apa yang membedakan dengan kita
membuat variabel sendiri adalah saat
kita mengubah state ya atau reactive
state ini jadi mulai sekarang kita
bilangnya state itu adalah reactive
state ya Nah maka view akan melakukan
render ulang ya jadi menampilkan ulang
nah jadi menampilkan ulang si
komponennya nah sehingga komponennya
akan ditampilkan ulang dengan data state
yang baru yang sudah kita ubah tanpa
harus kita manipulasi Doom secara manual
Nah untuk membuat reactive state kita
bisa menggunakan function yang namanya
ref Nah jadi kita bisa lihat di sini
Jadi ini adalah function yang namanya
ref ya jadi function ref itu digunakan
untuk membuat reactive state ya atau
reactive data Nah jadi simpelnya nanti
teman-teman bisa gunakan ref Ini
contohnya nol itu apa ini adalah default
value-nya jadi value pertama kali jadi
contohnya kalau ref 0 gitu ya berarti
nanti default-nya eh 0 pertama kali Nah
nanti con ini dia itu berupa objek di
mana objeknya Dia memiliki sebuah e
atribut namanya adalah value nah ini
adalah data yang aslinya jadi ini
value-nya nah jadi ketika teman-teman
ngambil e bikin ya reactive state itu
con di sini bukan number ya tapi dia
adalah objek dan objeknya itu dia punya
value nama atributnya Oke kita akan coba
praktikkan
Oke kita akan modifikasi yang sebelumnya
misalnya ya Jadi sebelumnya jadi kita
bikin cononnya itu ref 0 seperti ini nah
jadi ref 0 nah teman-teman di dalam
inkremennya kita coba modifikasi con tik
value plus plus jadi si value-nya di
dalam con ini itu kita naikkan selesai
Nah kita tidak memanipulasi domnya lagi
nah kita akan lihat ya hasilnya seperti
Seperti apa
Oke jadi ini kita gunakan sekarang Eh
ref ya Nah kita masukkan default-nya
adalah kosong nah ini berarti kita tidak
perlu lagi nah kita akan coba di sini
eh con titik value itu plus plus nah
seperti ini nah ini saya akan coba
tampilkan consol info ini berarti load
pertama kali ya Eh load komponen
Oke selesai Nah Lihat apa yang terjadi
ya bedanya dengan yang sebelumnya Nah
kita akan Coba klik
increment Nah Lihat teman-teman
Perhatikan ya Oh ini saya harus
Tampilkan titik value harusnya nah
seperti ini coba saya incremen lagi Nah
Lihat berubah ya Kalau teman perhatikan
lihat jadi komponen Itu sebenarnya Cuma
di load sekali aja jadi load komponen
ini ya Yang ini dia cuma muncul sekali
nah tapi kalau teman-teman perhatikan
Ketika saya klik incrementen loh kok isi
dari ininya template-nya dia diender
ulang nah kenapa Karena di dalam
function increment ini saya memodifikasi
si reactive state ini jadi con ini dia
kita sekarang e anggap sebagai reactive
state jadi bedanya reactive state itu
ketika data di reactive state itu kita
ubah maka yang template ini dia akan
dirender ulang Nah makanya ketika
dirender ulang otomatis coun ini dia
akan berubah ya nilainya nah dia berubah
nilainya dari yang tadinya 0 jadi 1 jadi
2 jadi 3 dan seterusnya jadi dia naik
terus nah khusus kalau teman-teman akses
di template itu teman-teman tidak wajib
mengakses titik value seperti ini jadi
tidak wajib ya nah jadi teman-teman
aksesnya langsung seperti ini Nah ya
tapi kalau mengubah ya teman-teman
aksesnya kalau di javasip Maksudnya ya
teman-teman aksesnya seperti ini nah
jadi kalau kita coba lagi ya Nah dia
akan berubah seperti ini nah ini reactif
set itu disimpel nya di javascript ya
Jadi kalau teman-teman refresh ulang
halamannya maka dia akan kembali ke nol
nah seperti ini Jadi ini adalah reactive
state jadi berbeda dengan yang
sebelumnya kita manage secara manual
Oke sebagai catatan saat kita membuat
state atau reacif Sets itu hasil dari
set adalah objek ya dan dia balikannya
ada atribute value-nya nah tapi saat
kita akses state di dalam template kita
tidak wajib memanggil atribut value-nya
Nah kita bisa langsung mengakses
menggunakan nama state-nya seperti yang
sudah kita lakukan di kode sebelumnya
jadi kalau di sini itu kita manggilnya
langsung count nah tapi kalau di sini
kita ubahnya menggunakan value seperti
ini nah tapi kalau di sini kita pakainya
langsung K seperti ini
Oke pertanyaannya Kenapa sih kita pakai
reactive state Nah kita harus
menggunakan ref dibanding lakukan secara
manual ya Kenapa kita harus menggunakan
ref atau reactive State nah ketika di
template menggunakan ref lalu kita
mengubah value di dalam ref-nya ya view
secara otomatis mendeteksi perubahannya
nah ketika dia mendeteksi perubahan
secara otomatis dia akan mengupdate
dom-nya jadi itu sudah dilakukan secara
otomatis oleh si view-nya jadi kita
tidak perlu melakukan manipulasi Dom
secara manual seperti di awal tadi Nah
view menggunakan objek ya dengan atribut
value sebagai state-nya agar bisa
mengintersept perubahan data dari method
get dan juga set operation-nya jadi
pertanyaannya loh kok kenapa enggak di
dalam eh connya ini langsung balikannya
adalah number gitu ya Nah karena si
view-nya itu butuh mengintersep ya jadi
mendeteksi perubahan e datanya makanya
dia balikannya objek Nah nanti nah dia
akan membuat namanya itu adalah properti
asesor ya si objeknya itu nah jadi
dengan mengembalikan objek yang
dibungkus menggunakan properti asesor
secara otomatis dia bisa mendeteksi
ketika datanya diambil atau ketika
datanya diubah Nah makanya balikannya
bentuknya adalah objek bukan eh data
aslinya Nah kita bisa lihat di sini ya
Jadi ini adalah fitur javascript ya
namanya adalah property assessor jadi
simpelnya nanti kita Balikinnya dalam
bentuk objek Nah nanti ada get-nya dan
juga ada set-nya Kalau misalnya kita eh
ambil contohnya langsung titik value itu
sebenarnya dia manggil getter-nya kalau
kita ubah value sama dengan apa maka dia
manggil si setnya sebenarnya nah ketika
manggil si setnya sebenarnya di sini ada
kode view untuk memberitahu bahwa Oh ini
state-nya berubah jadi nanti harap untuk
dirender ulang si komponennya Nah jadi
jangan bingung kenapa balikannya
bentuknya adalah eh objek ya bukan value
aslinya
Oke gimana kalau objeknya itu Kompleks
gitu gu ya Jadi kalau teman-teman tadi
kan cuma counter number teman-teman
penginnya misalnya eh objek asli atau
map atau e Aray dan lain-lain nah ref di
view itu juga bisa digunakan untuk tipe
data apapun di javascript termasuk kalau
teman-teman mau objek Aray atau tipe
data seperti contohnya map set dan
lain-lain itu juga bisa nah misalnya
kita coba ubah nih counter sebelumnya ya
menjadi
objek Oke misalnya di sini kita ubah ya
Yang sebelumnya cuma number saya akan
masukkan dalam bentuk objek di sini jadi
LED counter sama dengan ref ya atau
reactive state nah ini kita bikin dalam
bentuk objek ya Jadi ada atribut con ada
atribut name nah ketika teman-teman
pengin akses datanya teman-teman ya
akses datanya menggunakan contounter tik
value contohnya teman-teman Ini
contohnya di incrementen saya ubah ulang
si objeknya nah sebenarnya teman-teman
bisa aja ngubah satu field aja nah tapi
sebenarnya yang paling bagus itu ya ubah
langsung satu objeknya di sini Ya nah
tapi tapi kalau teman-teman penginnya
cuma satu eh field-nya Ya silakan aja
nah tapi kalau di sini ya di dalam
template ya teman-teman tidak perlu
memanggil value Jadi cukup counter titik
countoun Oke kita akan coba
nih Oke jadi di sini misalnya kita ganti
ya menjadi objek nah ini adalah con
contohnya nol lalu name ini contohnya
Echo nah lalu di sini saya ganti counter
Oke jadi yang ini berarti kita
panggilnya counter titik value titik
contohnya nya saya mau ambil
countoun-nya nah ini berarti cara
ngubahnya teman-teman bisa lakukan
countoun counter ya value kalau
teman-teman mau set ulang ya menjadi
objek baru silakan seperti ini jadi
teman-teman kayak gini juga bisa
contohnya name-nya saya ambil dari eh eh
counter titik eh value. nameame gitu ya
lalu saya mau ubah coun-nya lagi ya
counter diambil dari counter Ti value Ti
coun plus 1 misalnya seperti ini nah ini
bisa ya atau kalau teman-teman mau Oh
saya mah ee enggak mau semuanya deh
diubah ulang gitu ya saya mau yang
counternya aja contohnya counter Ti
value.coun e plus+ ya itu silakan juga
oke Nah selanjutnya berarti di sini itu
aksesnya eh pakainya adalah counter ya
titik Nah kita akses yang counnya nah
terus misalnya ee teman-teman kalau mau
akses yang name ya tinggal counter titik
name jadi teman-teman contohnya Oke saya
tambah bahkan di sini misalnya counter
titik name Nah itu juga bisa nah lihat
ya di sini counter Echo no0 Ketika saya
klik Nah lihat dia berubah lagi nah jadi
seperti ini ya untuk reactive state jadi
teman-teman tidak hanya tipe data yang
sederhana teman-teman juga bisa masukkan
tipe data yang kompleks seperti objek
atau Aray atau yang
lainnya sekarang kita bahas tentang Dom
update saat kita mengubah state di view
itu view tidak langsung melakukan render
ulang perubahan update domome-nya saat
itu juga jadi tidak ketika kita ubah
satu state langsung Diubah saat itu juga
jadi enggak seperti itu cara kerjanya
nah view memiliki yang namanya jadwal
untuk melakukan render ulang hal ini
agar tidak terjadi perubahan banyak
state dalam satu waktu ya nah jadi View
bisa menunggu dulu sampai semua
perubahan setnya selesai baru dia
melakukan render ulang jadi bayangkan
kalau dalam satu aksi tombol misalnya
teman-teman mengubah 10 state jadi view
itu tidak akan melakukan render ulang
sebanyak 10 kali jadi dia itu menunggu
ada waktunya gitu ya Ketika nanti eh ada
jadwalnya setelah perlu dijalankan nanti
dia akan baru render ulang jadi dia
nanti punya eh jadwal sendiri ya untuk
melakukan render ulangnya nah jadwal
view melakukan render ulang itu
selanjutnya nanti kita bisa eh bilang
namanya adalah nexttick ya jadi
bilangnya adalah nexttick jadi nexttick
itu adalah jadwal render ulang
selanjutnya nah jikalau kita ingin
melakukan sesuatu setelah proses render
ulang Selanjutnya ya itu sebenarnya kita
bisa melakukan eh pemanggilan sebuah
function yang namanya adalah nexttick
jadi kayak teman-teman mengubah stat
kalau teman-teman pengin Tunggu dulu deh
sampai render ulangnya selesai nah
ketika selesai render ulang teman-teman
baru ee melakukan e perubahan lagi itu
juga bisa caranya teman-teman cukup
Panggil nexttick jadi untuk nexttick itu
udah pasti nanti dia nunggu dulu sampai
proses sender ulang setelah itu baru
dilanjutkan Nah kita bisa lihat di sini
ya untuk nexttick-nya Nah jadi ini
adalah nexttick ya Jadi ini ee untuk
menunggu ya eh next Doom update jadi
ketika perubahan doom-nya selanjutnya
itu ditunggu dulu
oke misalnya ya jadi teman-teman di sini
misalnya kan sebelumnya kita melakukan
incrementen di sini teman-teman ubah
valu-ya Oh teman-teman sebelum kode yang
paling bawah ini dieksekusi teman-teman
pengin nunggu render ulang dulu deh jadi
kita bisa gunakan await nexttick jadi
nexttick itu dia eh asing proses ya Jadi
kita gunakan Ait karena dia balikannya
adalah promise nah Oleh karena itu
teman-teman bisa ganti yang
incrementennya jadi asing function juga
jadi di dalam view juga teman-teman bisa
bikin eh sebuah e asing function Nanti
dipanggil oleh button misalnya seperti
itu Oke kita akan coba nih
ya Oke jadi di sini kan ketika diklik
kita manggilin kremen nah ini kita bisa
jadikan asing ya kalau teman-teman mau
Nah nanti kita bisa contohnya di sini
await lalu nexttick ya kita Panggil di
sini nexttick Nah selanjutnya setelah
render ulang ya teman-teman contohnya eh
consol log
misalnya increment con after misalnya
next tick nah seperti
ini nah jadi kalau misal aja ya
teman-teman ubah lagi di sini counter
value titik eh
plus plus misalnya kita ubah ee berapa 1
2 3 4 5 6 Berarti tuuh kali ya kalau
teman-teman coba perhatikan incremen Nah
lihat dia langsung ke tu ya incremen dia
langsung ke 14 jadi tidak naiknya sat
sat sat sat kayak gitu enggak ya jadi
seperti itu Nah kalau teman-teman pengen
menunggu deh gitu ya Tunggu dulu render
urang baru naikin lagi tunggu render
ulang naikin lagi ya teman-teman harus
tunggu seperti ini jadi contohnya ini oh
ini kita naikin satu tunggu gitu ya naik
naikin satu tunggu misalnya naikin satu
tunggu dan seterusnya ini kayaknya
kebanyakan ya kita coba beberapa aja nah
Contohnya seperti ini ketika saya coba
incremen ya Nah teman-teman mungkin lah
kayaknya si enggak kelihatan ya Nah
kenapa kayak enggak Kelihatan banget
gitu ya Nah karena nexttick itu dia itu
bukan proses kayak hitungan e detik ya
karena dia tuh sebenarnya cepat banget
gitu dalam hitungan berapa milisek Jadi
mungkin Secara mata gitu ya kita engak
bisa bisa kelihatan gitu ya Nah apalagi
kalau misalnya komputer teman-teman e
cepat gitu ya browsernya Cepat nanti dia
seakan-akan lihat enggak kelihatan juga
sebenarnya ya ketika teman-teman
melakukan nexttick nah tapi Intinya
kalau teman-teman pengin nunggu sampai
render ulang selesai dulu gitu ya baru
manggil lagi yang lain nanti render
ulang lagi manggil yang lain render
ulang lagi nah teman-teman bisa gunakan
nexttick nah tapi intinya semua proses
tadi itu kalau teman-teman panggil
terus-terusan gitu ya Beberapa state
perubahan itu tidak langsung saat itu
juga di render nanti dia harus e
melakukan render urnya nanti ya di next
tick
berikutnya sekarang kita bahas tentang
reaktif nah selain membuat reactive
state menggunakan function ref Kita juga
bisa membuat reactive state itu
menggunakan sebuah function yang namanya
adalah reaktif Nah jadi teman-teman bisa
buat atau gunakan function ini namanya
adalah function reaktif nah cuma
perbedaannya adalah ya khusus untuk
reaktif ini ini idealnya untuk tipe data
yang kompleks ya Jadi bukan tipe data
yang eh number contohnya string dan
lain-lain jadi ini memang untuk tipe
data contohnya Kompleks seperti objek
seperti itu Nah jadi penggunaan reaktif
ya Ini digunakan untuk tipe data
Kompleks ya Kenapa karena hasil dari
reaktif itu dia adalah javascript proxy
nah di mana tiap perubahan ke datanya
itu akan didet deteksi oleh view ya
Sehingga View bisa melakukan render
ulang komponen setelah mendeteksi
perubahannya jadi balikan dari eh
function reactif ini itu adalah objek
yang dibungkus oleh javascript proxy nah
ini pernah saya bahas ya di kelas
javascript nah detailnya teman-teman
bisa lihat di sini jadi ada yang namanya
proxy di javasip itu jadi ketika
teman-teman bikin objek lalu teman-teman
bungkus menggunakan proxy Nah
teman-teman bisa tuh eh bikin Eh ini ya
semacam interseptor ketika dat tanya
sebelum Diget dan sebelum di-et nah jadi
itu namanya adalah proxy Nah si e view
itu akan bikin proxy untuk membungkus si
reaktif data itu nanti setiap perubahan
dari tiap field-nya itu akan m-rigger si
render ulangnya jadi lebih Eh ini ya
lebih cocok untuk tipe data yang
kompleks Nah dengan seperti ini kita
enggak perlu lagi pakai atribut value
karena yang dikembalikan itu langsung
dari proxy objeknya Nah jadi ini
keuntungannya kalau teman-teman bikin
nanti tipe eh reactif state-nya adalah
objek itu jangan menggunakan ref tapi
gunakan reaktif agar lebih mudah ya
dibandingkan menggunakan repap karena
kalau rep itu balikannya adalah objek
yang ada value-nya nah kalau reaktif itu
beneran objek saat itu yang dibungkus
oleh eh
proxy Oke kita buat lagi ya studi kasus
kecil nah sekarang kita akan coba buat
halaman yang memiliki input first name
dan juga last name Nah selanjutnya
ketika diklik tombol say hello misalnya
n nanti kita akan coba tampilkan tulisan
Hello first name dan juga last name Nah
kita akan bikin namanya adalah say hello
html nanti kita registrasikan ke Fed
kita akan bikin javasipt-nya say hello
dan juga komponennya say hello Oke kita
akan coba
praktiikkkan Oke di dalam Fed di sini
saya akan
bikin Di Sini say hello misalnya kita
nanti buat namanya say hello html
Oke saya akan copy yang Hello Ya saya
akan paste say hello di sini
nah ini kita buat Nanti say hello
Oke selanjutnya saya akan copy yang
Hello Jadi Say hello
oke Nah selanjutnya Nah kita akan coba
eh bikin ini ya nama komponennya itu
nanti adalah say hello itu nama file-nya
nanti say hello dan ini adalah say hello
nah selesai Berarti kita tinggal buat Di
Sini say hello
Oke
selesai Oke untuk say hello komonennya
kurang lebih seperti ini jadi kita bikin
nama reactive state-nya adalah person
Nah di sini gunakan reactive nah lalu di
sini kita bikin first name dan juga last
name pertamanya isinya kosong dulu
datanya Nah nanti kita bikin function
say hello ya Jadi Say hello itu kita isi
first name-nya e person first name-nya
itu kita ambil dari dokumen get Element
by ID first name kita ambil value-nya
dan person last name-nya itu kita ubah
juga documen get Element by ID last name
kita ambil value-nya Nah di sini kita
bikin input untuk first name-nya ya lalu
di sini input untuk last name-nya lalu
kita bikin tombol di sini eh ketika
diklik kita Panggil function say hello
Nah nanti di bawah di sini kita
tampilkan Hello kita ambil dari person
first name dan juga person last name
kita akan lihat
hasilnya Oke jadi di sini kita akan
bikin dulu ya jadi teman-teman bikin di
di sini object eh person sama dengan
kita pakai yang reaktif Nah di sini kita
bikin first name ini string kos last
name string k0 Oke selanjutnya kita
bikin function say
hello oke yang person titik jadi kita
enggak perlu pakai value titik first
name itu enggak perlu karena ini
balikannya adalah proxy ya Jadi kita
gunakan first name sama dengan Nah nanti
kita bikin dulu deh di sini ee contohnya
saya bikin dalam Div lalu kita bikin
input misalnya placeholder-nya adalah
first
name lalu type-nya adalah text
id-nya di sini misalnya first name Oke
kita tambahkan eh break ya E di sini ya
Saya copy
aja last name ini last name
juga oke lalu di sini kita bikin button
ya Di Sini say hello Oke kita akan coba
di sini eh V
directive
on argumennya klik nah ini panggilnya
Say hello nah selesai Oke jadi di sini
kita gunakan
dokumen get Element by ID first name
kita ambil value-nya Nah untuk yang last
name kita ambil yang last name value-nya
selesai karena ini merubah si reactive
state harusnya nanti ini akan dirender
ulang Nah di sini saya akan coba
tampilkan H1 misalnya eh hello ya Eh
person Ti first name lalu di
sini person.k last name nah selesai
seperti ini Oke saya akan coba buka di
sini say hello
html Oke kita akan coba masukkan first
name-nya contohnya chcho di sini kanedi
saya akan coba say hello nah hasilnya
dia Hello chcho canedy Nah jadi seperti
ini ya kalau teman-teman ee ingin pakai
yang reaktif jadi teman-teman bisa
masukkan di sini dalam bentuk objek
Oke saat teman-teman gunakan reaktif
teman-teman harus tahu keterbatasan dari
si reaktif itu sendiri jadi saat kita
menggunakan reaktif terdapat beberapa
keterbatasan dibanding teman-teman
menggunakan ref Nah karena menggunakan
javascript proxy jadi hanya tipe data
objek ya jadi contohnya seperti objek
Aray collection gitu ya yang bisa
digunakan jadi tidak tidak bisa tipe
data primitif Seperti contohnya string
number atau juga Bulian jadi teman-teman
tahu nih kalau tipenya string bolean
number teman-teman pakainya ref Ya tapi
kalau yang object Contohnya kayak object
Aray collection itu teman-teman pakainya
yang reaktif Nah setelah itu tidak bisa
di-reeplace seluruh objeknya karena akan
menjadikan proxy diubah dengan objek
baru sehingga view akan kehilangan
kemampuan untuk melakukan track
perubahan datanya Nah jadi kalau
teman-teman bikin contohnya di sini ee
first name gitu ya person contohnya te
lalu teman-teman di sini ubah lagi
contohnya person sama dengan objek baru
gitu ya kayak gini first name dan
sebagainya gitu ya ini otomatis akan
menimpa si ini si person ini jadi nanti
tracking dari si reaktifnya itu enggak
ada lagi nah beda kan kalau yang ref itu
kan titik value gitu ya nah jadi yang
ditimpa itu sebenarnya value-nya bukan
dari si personnya Nah jadi seperti itu
jadi hati-hati juga ketika menggunakan
reaktif ya Jadi kalau teman-teman
replace seluruh objeknya otomatis
view-nya tidak bisa mendetect perubahan
lagi nah lalu tidak aman saat
menggunakan destructuring object karena
saat kita melakukan destructuring object
secara otomatis hasil dari destructuring
itu keluar dari javascript proxynya Nah
jadi ini keterbatasan reaktif ya jadi
Biasanya sih memang kalau teman-teman
mau pakai Pertama pakai eh ref dulu gitu
ya atau e kalau yang kompleks e objek
pakainya yang reaktif tapi tapi kalau
udah manipulasi yang aneh-aneh di bagian
Kompleks objeknya ya teman-teman bisa
balik lagi ke ref ya Nah dibanding
menggunakan
reactif sekarang kita bahas tentang
computed
properties saat kita membuat expression
di template ya itu diharapkan expression
yang dibuat di template itu sederhana
Nah kalau terlalu banyak menyimpan logic
di template-nya ya itu akan membuat
template nanti akan sulit untuk
dimaintain agar lebih mudah di-maintain
nah ketika teman-teman membuat
expression yang kompleks itu disarankan
teman-teman pisahkan ke dalam sebuah
meod atau functiontion misalnya ya Nah
sebelumnya di komponen say hello di mana
kita akan membuat function contohnya
full name untuk mengembalikan data first
name dan last name-nya nah Sebelumnya
kan kita Simpannya langsung ya Jadi
contohnya yang ini Nah kita akan
keluarkan kita simpan di dalam sebuah
function yang namanya adalah full name
misalnya seperti itu Nah jadi nanti
kurang lebih akan jadi seperti ini jadi
kita bikin di sini function contohnya
full name kita tambahkan log ya e biar
tahu apakah dipanggil atau tidak lalu
kita kembalikan di sini first name dan
juga last name nah lalu kita Panggil di
sini langsung full name jadi selesai
jadi isi dari template-nya itu
benar-benar sederhana jadi yang kompleks
itu kita simpan semuanya di kode
javascript Oke kita akan
coba Oke jadi kita akan bikin contohnya
di sini eh function full name ya Nah itu
kita tambahkan conso log misalnya nya
Eh full name C ya Nah lalu kita akan
returnkan di sini
misalnya person first name ya lalu di
sini person last name nah misal seperti
ini Nah jadi di sini yang kita lakukan
adalah kita hapus Ini semua berarti ya
Jadi kita cukup manggil full
name nah ini kita panggilnya beneran
Panggil ya function-nya ya jadi kurung
buka kurung tutup kita Panggil jadi
bukan nama function-nya tapi kita
beneran manggil si function-nya Nah kita
akan coba ya saya akan refresh Nah di
sini lihat full name cold ya jadi
dipanggil karena pertama kali dioad juga
pasti dipanggil contohnya di sini saya
chcho
kanedi
saya panggil nah dia di-call lagi Ya Nah
seperti ini ya jadi dia di-c jadi ketika
ada perubahan cnya di sini
eo Kurniawan nah dia juga di call lagi
Nah jadi seperti
itu nah tapi sebenarnya saat kita
menggunakan method Sebenarnya ada
masalah nah sampai saat ini mungkin kita
tidak melihat adanya masalah kenapa
Karena kan Ketika saya tidak ubah saya
panggil lihat ini metodnya tidak
dipanggil ya Kenapa tidak dipanggil Ya
karena memang tidak dirender ulang
makanya tidak dipanggil ya karena dia
tidak dirender ulang makanya dia tidak
dipanggil nah tapi sebenarnya ada
masalah yang terjadi ketika kita membuat
metod atau function nah masalahnya
adalah setiap nanti komponennya dirender
ulang maka method atau function-nya
tersebut akan Dipanggil lagi walaupun
tidak ada state yang berubah di e yang
digunakan di method tersebut Nah kalau
meod atau function sebenarnya
mengembalikan value yang sama ya
Dikarenakan state-nya tetap sama maka
alangkah lebih baiknya kita tidak perlu
mengeksekusi ulang logic dari
metodennya Nah karena kebetulan sekarang
itu state-nya itu cuma ada first name
dan last name Jadi mungkin kalau saya
Klik tombol ini tidak berubah Kenapa
karena memang first name dan last
name-nya tidak berubah nilainya nah tapi
gimana kalau tiba-tiba saya akan
tambahkan state yang baru Nah jadi saya
akan ubah state yang baru itu nah
harapannya kan komponen yang menggunakan
state tersebut ya yang berubah tapi
ternyata kenyataannya tidak seperti itu
Oke kita akan lihat ya contohnya jadi
misalnya saya akan bikin sebuah state
namanya Counter di sini lalu saya akan
coba tambahkan function increment untuk
menaikkan si counter nya Nah ingat ya
ketika metode increment ini saya cuma
menaikkan counternya aja jadi ini
counternya yang kita naikkan artinya
yang first time dan juga yang last name
itu tidak diubah nah saya akan tambahkan
tombol di sini ya untuk melakukan
incrementennya Nah kita akan lihat apa
yang terjadi
Oke jadi di sini kita akan coba ya
Tambahkan saya akan coba buat di sini
cons e counter sama
dengan
eh saya gunakan ref ya jadi pertamanya 0
lalu kita akan bikin function increment
seperti ini jadi di sini kita Panggil
conso e log
misalnya
increment C nah lalu di sini counter
value-nya kita naikkan seperti ini Oke
di atas ini saya akan tambahkan button
ya
incrementen ya yang nilai saat ini
misalnya
counter jadi ini ketika V on
klik ya lalu kita akan coba
incrementen nah selesai Oh ya saya
tambahkan BR di
belakangnya Oke saya akan Coba refresh
Nah lihat yang full name-nya dipanggil
ya Nah di sini incremen kalau saya ubah
ini contohnya chcho kanedi saya say
hello nah wajar Dipanggil lagi kenapa
karena chcho dan caned-nya ini ya yang
first name last name dia berubah
state-nya nah tapi apa yang terjadi
kalau saya panggil incrementen incremen
ini cuma mengubah state yang counter
saya coba
panggil Nah lihat ya kalau perhatikan di
log-nya full name-nya tetap dipanggil ya
Nah kenapa full name-nya dipanggil
karena template-nya akan dirender ulang
karena template-nya ini akan dirender
ulang secara otomatis yang di sini itu
akan dipanggil ulang juga ya karena ini
akan dipanggil ulang ya full name-nya
otomatis dia akan manggil di sini nah
kebetulan ya Di di sini metodennya
mungkin tidak Kompleks bayangkan kalau
isi metode ini Kompleks gitu ya padahal
tidak ada yang berubah hasilnya akan
selalu sama di sini hasilnya Echo canedi
tidak berubah tapi tetap dia akan
dipanggil ulang setiap render jadi ini
sebenarnya masalah ya karena dia akan
memperlambat proses render ulangnya
karena Harus dipanggil lagi si full
name-nya padahal sebenarnya tidak ada
yang berubah dari data full name-nya
oke nah teman-teman enggak perlu
khawatir dengan masalah yang method atau
function tadi jadi masalah ini sudah
disediakan solusinya oleh view ya yaitu
menggunakan function yang namanya
computed Nah kita bisa lihat di sini
Jadi ini adalah computed function ya nah
jadi computed jadi cara penggunaannya
simpel ya Jadi nanti teman-teman Cukup
gunakan ini contohnya compute gitu ya Ya
nanti teman-teman tinggal masukkan di
sini nanti function-nya ya ini ada
caranya banyak ya Nah contohnya di sini
compute nah Nah di sini teman-teman
masukkan ya function yang sekiranya akan
Kompleks Nah kita lihat aja di sini
contohnya jadi view itu bisa tahu ya isi
dari state yang digunakan di dalam
compute ya function-nya Nah ketika
terjadi perubahan di state tersebut maka
function di compute-nya akan dipanggil
ulang Kalau tidak ada perubahan maka dia
tidak akan dipanggil ulang nah jadi akan
dikembalikan data sebelumnya yang sama
nah jikalau tidak ada state yang berubah
berarti nanti maka function di computed
tidak akan dipanggil ulang atau
istilahnya n itu adalah dicche nah
return value dari computed itu mirip
seperti ref yaitu objek yang ada
value-nya Oke jadi nanti hasilnya kita
ubah ya yang tadinya full name Itu
adalah sebuah function kita bikin dalam
bentuk variabel tapi ini adalah reactif
variabel itu gunakan computed bedanya
apa bedanya adalah computed ini nanti
reactif variabelnya ya akan di eh buat
hasil Return dari sini nah jadi nanti
dia akan di ekusi ulang dulu Nah nanti
dia akan deteksi di sini state yang mana
yang dipakai contohnya di sini Oh dia
pakai state yang person seperti ini
karena dia pakai set yang person berarti
dia method compute ini yang di dalamnya
ini ya function-nya itu cuma akan di eh
eksekusi ulang kalau data person itu
berubah kalau data person itu tidak
berubah maka isi dari function computed
ini itu dia tidak akan dipanggil ulang
Nah makanya nanti ketika teman-teman
ubah incremennya itu harus nya isi dari
function computed ini itu dia tidak akan
dipanggil ulang Oke kita akan coba ya
untuk membuktikannya
Oke berarti kita perlu modifikasi ini ya
Jadi kita modifikasi yang full name-nya
kita akan bikin dalam eh ini ya computed
jadi di sini saya akan coba Cut full
name sama dengan computed ya Nah kita
import jangan lupa yang ada di view juga
Nah di sini kita bikin dalam bentuk
contohnya ee arrow function nah seperti
ini jadi kita lakukan seperti ini ya Nah
nanti setelah itu baru di sini kita
ganti bukan lagi function tapi full name
nah selesai seperti ini Oke saya akan
Coba refresh Nah Lihat pertama kali full
name-nya dipanggil ya karena ini baru
pertama kali Nah saya akan Coba lakukan
perubahan di sini chcho dan ini kanedi
saya akan coba saya Hello nah dia
berubah dan teman-teman perhatikan full
name cold ya artinya Apa artinya yang
ini tetap dipanggil Nah kenapa dipanggil
karena objectek person-nya itu berubah
first name dan juga last name-nya Nah
kalau saya coba say hello lagi ya lihat
tidak berubah ya berarti ini tidak
dipanggil ulang nah gimana kalau saya
ubah sekarang yang incrementennya saya
akan Coba ubah incremennya Nah lihat
yang terjadi
ya incremennya akan dipanggil tapi full
name ini tidak dipanggil Nah kenapa
tidak dipanggil karena komuter itu
mendeteksi Oh ternyata yang berubah itu
cuma counter sedangkan yang persen itu
tidak berubah karena persennya tidak
berubah maka si function ini dia tidak
akan dieksekusi ulang nah jadi seperti
ini nah jadi ketika teman-teman bikin
sebuah function yang kompleks gitu ya
biar dia tidak dieksekusi ulang ketika
tidak terjadi perubahan di dalam
state-nya Nah teman-teman bisa gunakan
yang computed properties
ini nah jadi seperti ini ya jadi
computed Contohnya seperti ini yang tadi
kita lakukan
Oke jikalau kita ingin mendapatkan value
pada computed yang sebelumnya kita juga
bisa tambahkan parameter pada function
di computed Nah nanti sebelum function
di computed dipanggil maka nilai
computed-nya itu sebelumnya akan
dijadikan sebagai parameter jadi kalau
teman-teman mau dapetin ya value
sebelumnya ya Eh biar teman-teman tahu
apa sih perubahannya teman-teman juga
bisa ee tambahkan sebagai parameter ya
di dalam SI ee callback atau eh function
sebagai parameternya jadi contohnya di
sini yang computed di dalamnya kan di
sini function teman-teman tinggal
tambahkan satu parameter ini adalah old
value sorryi old name-nya ya contohnya
teman-teman kalau mau tahu gitu ya old
name-nya apa sih ya kenapa sekarang
berubah ya teman-teman bisa tambahkan
seperti ini jadi contohnya di sini
computed saya tambahkan old name
contohnya ya contohnya di sini old name
itu adalah Return dari hasil full name
sebelumnya ya jadi ini adalah old name
Misalnya ini teman-teman tinggal ya Ubah
aja maunya seperti apa contohnya di sini
change eh old
name old name nah saya akan Coba refresh
Nah di sini yang pertama kali undefine
ya karena belum ada nah ini kayak sooba
cheko kanedi say hello nah ini old name
yang sebelumnya itu adalah string kosong
nah Ketika saya ubah
Kurniawan nah ini name sebelumnya adalah
chcho caned Jadi kalau teman-teman
pengin tahu old name sebelumnya apa ya
itu teman-teman tinggal tambahkan Sorry
old value Maksudnya ya old value-nya apa
teman-teman tinggal tambahkan satu
parameter di sini untuk dapatin old
value-nya itu
apa sekarang kita bahas tentang
style salah satu yang biasa dilakukan
saat kita membuat Komponen adalah
menambahkan style CSS ya Nah saat kita
menambahkan style kita biasanya menggun
akan atribut class atau style nah dan
Karena itu adalah atribut Nah kita bisa
menggunakan directive binding Ya nah
tapi teman-teman butuh value javascript
expression nah salah satu hal menarik di
view adalah saat kita menggunakan
directive binding menggunakan argumen
class ya atau style value-nya bisa
menggunakan objek atau Aray Nah jadi ini
spesial ya untuk kassas atau juga style
Oke jadi saat teman-teman menggunakan
directive e bind lalu class atributnya
atau argumennya kita bisa menggunakan
objek nah di mana jikalau value objeknya
nilainya adalah true secara otomatis
atributnya akan dijadikan kassasnya nah
selain objek Kita juga bisa menggunakan
Aray kalau teman-teman mau Aray kita
akan coba lihat contohnya misalnya ya
nanti ya Nah kita akan lihat ya dalam
bentuk tugas contohnya silakan
teman-teman bikin halaman yang nanti
bisa diatur kelasnya secara interaktif
contohnya ya nah misalnya kita buat
halam lama namanya style html kita
registrasikan ke Fed lalu kita buat
style JS lalu kita bikin komponennya
adalah style view kita akan coba
langsung
buat Oke kita akan di sini tambahkan
dulu ya Eh
Style Ini
style Oke kita akan buat copy yang Hello
style ini kita ganti
style Oke kita akan copy yang Hello jadi
style
Oke nanti kita bikin nama komponennya
adalah Style ya Jadi ini style juga ini
style juga
Oke selanjutnya kita bikin komponennya
di sini adalah style
Oke kita akan Buka di
sini
style.html nah masih kosong Oke engak
masalah nah kira-kira Seperti apa isinya
ya Nah di sini misalnya kita akan bikin
E red contohnya Ini eh adalah false
default-nya ini adalah state Lalu ada
Bolt itu adalah false contohnya lalu
kita bikin sebuah function e toggle red
ya Jadi untuk menyalah matikan si tombol
red-nya Eh ini warna red sorry Nah di
sini contohnya eh red value-nya kita
balikkan ya Nah tidak sama dengan red
value lalu eh toggle bolt-nya ya untuk
eh mengubah nilainya dari true jadi
false atau
kebalikannya Nah selanjutnya kita buat
di sini H1 ya kassasnya adalah red kita
ambil dari red lalu kita gunakan Bolt
kita ambil dari Bolt Jadi kalau red-nya
true Maka nanti classnya itu akan ada
red-nya kalau bolt-nya itu true maka ada
bolt-nya kalau bolt-nya false maka
bolt-nya akan hilang jadi seperti itu
Nah atau teman-teman juga bisa gunakan
seperti ini ini kalau teman-teman
langsung menggunakan Aray ya jadi class
sama dengan nah ini Aray langsung
seperti ini Nah kita akan coba nih
Oke jadi di sini kita bikin dulu H1
Misalnya ini Style ya lalu H1 lagi ini
style yang kedua misalnya lalu kita
bikin button di sini red ya lalu di sini
button ini Bolt nah seperti ini nah ini
nanti eh kita harapannya kalau tombo
red-nya itu diklik misalnya nanti style
yang pertama itu ee ini ya itu bisa
berubah menjadi Red kalau Bolt ya Nah
nanti dia juga menjadi Bolt misalnya
seperti itu Nah ini ee saya akan coba
kalau teman-teman pakai Aray dulu ya
jadi kita bisa gunakan eh khusus untuk
eh atribut ya Selain teman-teman gunakan
V band teman-teman bisa langsung aja
titik du eh class ya Nah ini kita
gunakan Aray nah ini juga bisa Aray yang
pertama contohnya misalnya red yang
kedua misalnya Bolt nah seperti ini nah
cuma kebetulan belum ada ya kita bikin
dulu red red itu berarti misalnya
contohnya colornya saya jadikan red ya
lalu di sini Bold nah ini adalah texs
transformnya saya ganti jadi upper case
misalnya ya dan juga font wg-nya itu
saya jadikan Bolt Nah lihat yang Style
ya Itu otomatis jadi ini jadi
teman-teman bisa ininya kan defaultnya
kalau teman-teman enggak pakai e
directive itu kan pakainya kelas biasa
ya jadi Bold E dan juga red nah Biasanya
seperti ini ya Nah kalau teman-teman mau
Oh Nanti maunya dinamis gitu ya Nah
teman-teman juga bisa jadinya seperti
ini jadi kalau teman-teman di sini punya
misalnya cons eh misal aja Aray sama
dengan ya di sini red dan juga boldt nah
ini bisa juga teman-teman tinggal Ya
udah sebutin aja variabel Aray nah
hasilnya lihat sama seperti ini nah atau
kita pengin interaktif nih ya yang yang
pertama di sini Jadi kalau diklik tombol
red jadi red kalau diklik tombol Bolt
dia jadi Bolt Oke jadi saya akan bikin E
reaktif contohnya di sini red ya sama
dengan eh ref di sini pertamanya Oh
false dulu deh lalu di sini Bolt juga ya
lalu kita bikin function eh tag tggle
red contohnya jadi red titik value-nya
sama dengan tidak red titik value jadi
kita balikan lalu kita bikin lagi tggle
yang Bolt Ya ini yang Bolt
ini yang Bolt Oke selesai Nah jadi yang
h1-nya misalnya saya mau dia e bentuknya
objek misalnya ya jadi kita bisa gunakan
k nah ini langsung aja kurung kur awal
seperti ini jadi red ya Jadi nanti dia
pakainya yang red red yang ini
tapi ada atau tidaknya saya ambil dari
red ya nah jadi kalau red-nya true ya
yang state-nya true Berarti rednya ada
kalau tidak ada berarti yang false
berarti ini yang B contohnya saya ambil
dari yang Bolt juga nah selesai bisa
seperti ini juga nah sekarang saya akan
coba tambahkan di sini ya aksi Jadi V
on klik saya akan Panggil
tagle
red saya akan
copy ini adalah Bolt Oke saya coba ya
Sekarang saya coba klik red Nah lihat
dia jadi red Saya klik lagi berarti dia
hilang nah saya klik bol nah dia jadi
Bolt red ya Saya klik lagi Nah lihat nah
jadi teman-teman juga Bisa masukkan
dalam bentuk objek Ya seperti ini
Oke selain menggunakan atribut class
Kita juga bisa menggunakan atribut Style
ya Jadi untuk menambahkan CSS kita juga
akan bisa menggunakan atribut style
kalau teman-teman mau nah sama seperti
class ya ee binding ke style itu juga
mendukung value objectj atau Aray nah
berbeda dengan style yang menggunakan
value Bulian ya pada objeknya ya itu
Kita kan harus menyebutkan value CSS
aslinya jadi bukan menggunakan bulllyan
ya value dari si objeknya dan untuk Aray
digunakan untuk Menggabungkan beberapa
objek style Oke nanti kita akan coba
lihat contohnya Oke contohnya di sini
kita punya style yang satu color-nya
adalah red contohnya lalu eh style du
itu teks transform-nya upper case dan
juga font w-nya adalah Bolt nah kalau
teman-teman mau gunakan contohnya H1 di
sini style-nya sama dengan style 1
berarti dia pakai yang style 1 ini
colornya adalah red Nah kalau
teman-teman Oh saya mau gabungkan antara
style 1 dan style 2 Nah kita bisa
gunakan di sini contohnya style sama
dengan kita bikin dalam bentuk Aray nah
ini style 1 koma style 2 Nah jadi
teman-teman bisa bikin seperti itu Oke
kita akan coba ya jadi misalnya di sini
ya kita akan coba coba buat con style 1
misalnya
ya itu berarti color ya eh sorry ini
color lalu di sini red nah seperti ini
lalu e style du ya itu kita akan buat di
sini nah karena javascript itu kan tidak
bisa seperti ini ya nama field-nya Jadi
kalau teman-teman bikin tek transform
itu kan enggak bisa seperti ini ya jadi
itu teman-teman harus ubah jadi camel
case jadi contohnya kalau teks transform
teman-teman gunakan Tex transform
seperti ini Nah jadi teman-teman harus
ada penyesuaian ya contohnya di sini
uppercase kalau di sini contohnya eh
font wight ya Nah seperti ini ini adalah
Bolt misalnya nah seperti ini Jadi ini
bisa juga oke saya coba Bikin H1 ini
style contohnya ya ini misalnya titik du
style-nya itu saya mau ambil yang style
sat Nah kita lihat dia merah ya Nah ini
contohnya Saya mau ambil yang style du
nah dia yang Bold nah saya mau ambil
dua-duanya Nah itu caranya bukan sebutin
style 1 spasi style 2 ya bukan bukan
seperti ini ini error tapi teman-teman
bungkus dalam Aray nah seperti
ini nah jadinya yang paling bawah
seperti ini nah jadi ini kalau
teman-teman mau menggunakan Style ya
nah jadi teman-teman bisa gunakan style
atributnya atau yang
kassas saat kita membuat style ya pada
komponen dengan atribut Scope Jadi kalau
teman-teman perhatikan di kode di bawah
itu default-nya memang biasanya tambahin
Scope ya Nah itu artinya style tersebut
hanya digunakan di komponen tersebut Nah
jadi teman-teman enggak usah khawatir Oh
apakah nanti di komponen lain kalau
ternyata ada yang pakai red gimana gitu
ya Nah itu enggak perlu khawatir karena
ini ya karena dia ada scope-nya berarti
semua kode ini ya nama kelasnya gitu ya
isinya ini cuma bisa digunakan di
komponen ini jadi tidak bisa digunakan
di komponen yang lainnya jadi cuma bisa
untuk Komponen ini jadi teman-teman
tidak perlu khawatir takut bentrck
dengan komponen lain misalnya seperti
itu Nah jadi Hal ini membuat kita mudah
melakukan maintain style CSS karena
tidak perlu khawatir bentrok dengan
style di komponen lain walaupun nama
kelas css-nya itu
sama sekarang kita bahas tentang
conditional
rendering saat kita membuat komponen
kita pasti akan sering sekali
menambahkan kondisi ya Misalnya kalau
kondisi terpenuhi maka komponen atau
elemen akan ditampilkan kalau tidak
terpenuhi misalnya maka komponen atau
elemennya tidak perlu ditampilkan
misalnya nah view sendiri itu
menyediakan banyak directif untuk
melakukan conditional rendering nah ada
directive if untuk kondisi if ada else
if untuk kondisi else if dan juga else
untuk kondisi else Jadi mirip seperti di
javascript Cuma bedanya sekarang kita
perlu menggunakan directive Nah kita
bisa tempatkan di template ya atau di
elemen html manapun ya teman-teman
tinggal tambahkan directive if elsif
atau juga
else Oke kita akan coba misalnya ya
Sekarang kita akan coba buat halaman web
untuk memberi ucapan selamat berdasarkan
skornya misalnya ya Nah kita akan bikin
halaman skor html kita akan coba
registrasikan nanti kita bikin komponen
skornya
juga Oke jadi sekarang kita akan e buat
dulu diit di sini ini namanya adalah
score Misalnya ini score Oke kita akan
buat halamannya di sini saya akan copy e
yang Hello jadi score di sini ini kita
gunakan scor Oke kita akan copy yang
Hello saya ubah menjadi skor
Oke ini berarti kita ganti ya jadi ee
skor misalnya ya nanti kita buat nama
file-nya skor
Oke kita akan bookin ya komponen baru
namanya adalah skor
oke oke misalnya kita akan bikin skor ya
ini kita e tambahkan e reaktif terserah
ya bebas teman-teman mau pakai apa aja
berapa aja nilainya Nah kita akan
Fokusnya ke template-nya di sini jadi di
sini template-nya misalnya kita akan
bikin Div di sini ada if-nya lalu bikin
Div lagi ada else if-nya ada Div lagi
ada else-nya nah jadi kita bisa bikin
dalam sejajar seperti ini ya kalau
teman-teman mau bikin if else if dan
else jadi di sini contohnya kalau
skornya lebih dari 90 jadi di sini
nilainya adalah Bulian ya jadi contohnya
di sini kalau skor berarti skor yang ini
itu lebih dari 90 maka saya mau
Tampilkan ini nah k kalau misalnya
skornya lebih dari 70 maka saya
Tampilkan yang ini yang else if ya Nah
kalau misalnya else kalau bukan saya
Tampilkan yang ini Nah nanti ya yang
tampil itu elemennya itu tergantung dia
siapa yang if-nya eh true ya E yang
duluan ya contohnya kalau ini duluan
true berarti ini yang muncul berarti
yang bawah otomatis tidak akan muncul
kalau ini yang false berarti cek lagi ke
sini kalau ini true berarti ini yang
muncul yang bawah enggak Tapi kalau ini
false juga ya berarti yang bawah yang
muncul jadi seperti if else anya Oke
kita akan coba
oke di sini kita akan bikin misalnya ee
skornya ya Eh kita buat dalam reactive
state 100 misalnya nanti teman-teman
bebas mau dimodifikasi ya di sini H1
misalnya skore app ini saya coba
langsung e buka skor html nah
oke kita bikin Div di sini Nah di sini
div-nya misalnya ya Eh terserah ya cool
score ini skornya nah muncul ya Nah tapi
di sini saya mau pakai if else misalnya
ya jadi If Ya saya tambahkan kalau
skornya lebih dari 90 nah ini tetap
muncul ya Kenapa karena skornya
kebetulan 100 saya coba ganti skornya 50
Nah lihat dia tidak muncul Nah saya akan
Tambahkan lagi Div ya Nah di sini
contohnya e good
score score nah ini pasti muncul Ya nah
tapi saya mau tambahkan else If Ya kalau
skornya itu lebih dari contohnya di sini
70 hilang ya karena dia 50 kalau ini
contohnya saya akan Tambahkan lagi di
sini Ups
B
score nah dia munculnya ke bed score
Karena kalaupun kita tambahkan else di
sini ya oang ini gak perlu apa-apa ya
else dia masuknya ke bed score seperti
ini nah ini kalau kita nanti contohnya
saya tambah e ubah jadi ke 75 misalnya
nah lihat dia masuknya ke goodsore kalau
saya masukkan 100 dia cool score Nah
jadi teman-teman bisa tambahkan ya eh
pengkondisian tinggal tambahkan
menggunakan directive if else if atau
juga
else nah saat menggunakan directive if
ya atau else if atau juga Else ya elemen
yang kita tambahkan ya di dirtive
tersebut tidak akan ditambahkan ke Doom
kalau tidak dibutuhkan jadi benar-benar
hilang dari e dom-nya ya Jadi kalau kita
lihat contohnya di sini saya akan coba
buka inspect eh di bagian sini kalauan
perhatikan lihat div-nya cuma satu di
sini Jadi ini cuma satu ya Yang y cool
score aja yang Div yang ini yang good
score dan juga Bad Ya itu tidak muncul
di sini Kenapa tidak muncul karena
benar-benar elemen yang ini itu tidak
akan dimasukkan ke dalam dom-nya atau
dokumen objek modelnya nya Nah ada
directive yang lain namanya adalah show
ya nah jadi Eh yang tadi itu yang
menggunakan e if else if dan juga else
itu bukan menghilangkan tampilannya
menggunakan CSS display Ya nah tapi
benar-benar dihapus Nah kalau
teman-teman ingin contohnya tetap eh
elemennya ada tapi ditambahkan Style eh
CSS display-nya Ya itu teman-teman bisa
menggunakan V show ya atau directive
show nah saat menggunakan directive show
artinya elemennya tetap akan ditambahkan
ke Dom tapi style-nya ya untuk
display-nya itu dijadikan hidden ya atau
hilang Nah kita akan coba nih di bagian
e sini misalnya ya Nah kita akan
tambahkan e v show sama dengan skor Jadi
kalau ini tuh adalah Eh ini ya kalau
nilai di sini itu truless ya Jadi kalau
di sini skornya Eh ada berarti ini
harusnya
eh tru ya jadi nilainya benar Nah
contohnya kalau teman-teman masukin 100
dan sebagainya ini nilainya benar
pokoknya di sini kondisinya mau seperti
apa nanti ini muncul kalau kondisi di
sini dianggapnya ee false ya atau tidak
ya nah jadi teman-teman e otomatis di
sini akan dihilangkan tapi menggunakan
style CSS kita lihat nih bedanya
Oke saya akan coba tambahkan di sini ya
di sini saya akan tambahkan Div lagi ini
ee contohnya n di sini saya tambahkan
score is contohnya di sini skor Nah ini
kan muncul ya score is 100 Nah tapi di
sini saya tambahkan
show Ini kalau op Ups
Sori skor nah ini Kebetulan Kalau 100
itu dianggapnya benar ya jadi dia muncul
Nah ini contohnya kalau skornya saya
tambahkan kondisi dia ya kalau skornya
misalnya di atas ee 50 nah ini muncul ya
skornya nih Saya akan coba lihat di sini
lihat di sini di elemen ini ini ada
skornya 100 saya akan coba ganti skornya
jadi 40 Nah Lihat Kalau teman perhatikan
Nah di sini masih tetap ada nih di
domnya Div di sini score is 40 nah tapi
bedanya dia ada style display-nya adalah
non nah jadi itu bedanya kalau
teman-teman mau menggunakan show itu
bisa tapi sebenarnya dia akan tetap ada
di dalam domnya hanya displaynya
dijadikan non tapi kalau teman-tem
menggunakan if else If Ya seperti ini
maka benar-benar dia akan dihapus dari
dom-nya jadi tidak akan muncul di
dom-nya ya teman-teman bebas tinggal
milih mau yang mana mau menggunakan if
Else ya atau menggunakan show jadi ini
adalah eh conditional rendering ya jadi
mana elemen yang mau kita render atau
Tampilkan ke dalam Dom mana yang tidak
mau kita tampilkan berdasarkan
kondisinya sekarang kita bahas tentang
list rendering ya
ya Salah satu hal yang biasanya
dilakukan dalam halaman web itu
menampilkan Kumpulan data biasanya kan
dari Aray ya menjadi daftar elemen ya
atau list elemen nah biasanya hal ini
kita lakukan menggunakan perulangan ya
kalau teman-teman misalnya membuat
manual ya mungkin kita gunakan
perulangan nah hal ini juga bisa
dilakukan di view menggunakan directive
namanya adalah for kita bisa menggunakan
directive for ini untuk melakukan
iterasi terhadap data Aray nah value
dari directive for ini bisa kita gunakan
seperti menggunakan for Loop di
javascript biasanya contohnya misalnya
items di dalam items misalnya gitu ya
atau contohnya teman-teman gunakan item
dan indeksnya gitu ya in items kayak
gitu Jadi mirip seperti perulangan biasa
aja Oke kita akan coba ya Jadi sekarang
kita akan coba membuat halaman misalnya
to list di mana Data to list akan kita
simpan dalam array di javascript Nah
kita akan buat halamannya ya Nah kita
akan coba nanti bikin komponennya to
list view Oke kita akan buat
oke di sini ya kita akan e buat dulu
Nama ininya bebas ya teman-teman
contohnya di sini to list nah nama
html-nya to list juga Oke selanjutnya
saya akan copy yang Hello Eh to do list
nah ini kita buat
toulist Oke kita akan copy yang Hello
toulist
oke yang Hello view saya akan replace
menjadi Tod list ya replace Oke selesai
Nah kita berarti tinggal bikin
komponennya di sini kita bikin Tod list
oke
selesai Oke selanjutnya kita akan bikin
dulu di sini contohnya saya bikin array
of object ya jadi di sini ada item di
sini adalah Aray objek pertama 1 2 3 nah
lalu kalau teman-teman ingin melakukan
perulangan misalnya gitu ya Nah
teman-teman bisa lakukan perulangan
seperti ini contohnya kita bikin E Ul ya
kalau di sini menggunakan e Li nah ini
saya pengin iterasi ya sejumlah
banyaknya Aray nah simpelnya Saya cukup
gunakan Le di sini nah kita tambahkan
directive for kalau di sini contohnya ya
Mirip ya E seperti perulangan biasa di
eh javascript kalau teman-teman mau
iterasi data Aray jadi item in items
contohnya jadi items ini adalah eh
variabel items ini lalu kita akan ambil
ya variabel itemnya ini kan dari sini ya
Nah item titik teks misalnya nah jadi
kita ambil yang teks ini Oke kita akan
coba
Oke jadi kita akan buat dulu di sini
teman-teman bebas ya mau bikin seberapa
banyak pun contohnya di sini bikin item
sama dengan nah ini Aray Nah kita akan
bikin di sini objek eh ID e ID di sini
contohnya satu lalu texs
learn view 3 misalnya ya Nah kita akan
coba copy saja biar cepat ini yang dua
misalnya di sini router dan yang tiga
misalnya misalnya pinia gitu ya Nah Oke
selanjutnya di sini kita bikin nih
contohnya H1 di sini e to
list Oke jadi Kan Biasanya kita gunakan
Ul ya lalu kan kita gunakan Li Nah di
sini adalah datanya nah Biasanya kita
lakukan seperti ini nah ini kalau kita
buka kita
lihat contohnya to list ya Nah ini masih
kosong Nah kita bisa menggunakan
directive for ya Nah lalu di sini
contohnya saya nanti akan simpan di item
in items ya Nah seperti ini nah lalu di
sini kita bisa contohnya ambil item
titik Tex Nah lihat hasilnya ini
otomatis dilakukan perulangan untuk
lin-nya nah sejumlah dari aray-nya di
sini nah
jadi lebih simpel ya nah jadi kita bisa
gunakan perulangan juga ya atau ini
istilahnya adalah list rendering
Oke tadi kita iterasi eh ke arah ya nah
gimana kalau kita mau iterasi ke objek
kan kalau kita menggunakan javascript
Kita juga bisa iterasi semua atribut
yang ada di objek Nah itu juga bisa kita
lakukan Jadi selain melakukan iterasi
terhadap Aray directive juga eh
directive for ya itu juga bisa digunakan
untuk melakukan iterasi atribut yang ada
di objek nah caranya sama seperti kita
melakukan iterasi objek di javascrip
kita bisa menggunakan ya value-nya
adalah contohnya di sini value in object
Nah jadi teman-teman ambil value di
dalam objeknya nah tapi kadang-kadang
kan kita butuh nama atributnya ya
Biasanya kita gunakan seperti ini value
koma key-nya atau nama atributnya in
object Nah kita biasanya lakukan seperti
ini contohnya kita modifikasi yang
sebelumnya ya Nah di sini
Nah di sini contohnya kita bikin e
ul-nya nanti berkali-kali ya jadi satu
Ul itu satu objek Nah nanti Lilinya itu
e di sini adalah per atributnya jadi
nanti total tadi kan kita bikin tiga e
data ya berarti nanti ul-nya akan ada
tig nanti kita inspect elemen deh ya
kita akan lihat e perbedaannya
Oke jadi kalau ini kalau kita lihat di
sini ya saya akan eh inspect Kalau tuan
perhatikan nah ini ul-nya satu ya lalu
li li li semua ya Nah kita akan coba
saya akan pindahkan ya Ee perulangannya
bukan lagi di sini ya tapi di Ul jadi di
sini di Ul kita akan lakukan e for item
in items misalnya seperti ini nah ini
kalau saya coba save Nah lihat ya di
sini ul-nya ada
kenapa ul-nya karena Datanya ada tig oke
di sini contohnya Saya mau lagi Eh Li
contohnya Ya nah tapi ini saya mau
lakukan perulangan for ya nah saya mau
ambil value dan juga key-nya atau
atributnya in itemnya dari tiap datanya
Nah seperti ini nah ini kalau saya save
nah ini kalau temanan Perhatikan ya Ul
di dalamnya ada dua ya dua ini apa ini
tuh sebenarnya harusnya yang pertama
adalah ID yang kedua adalah teksnya Nah
untuk lebih jelas kita coba nih jadi ini
kita key-nya apa gitu ya titik du eah di
sini value-nya apa Saya save Nah lihat
hasilnya ID 1 teksnya ini ID 2 teksnya
ini id3 teksnya ini jadi ini ul ul ul
nah ini le-nya adalah nah ini ya ID dan
juga teks nah jadi kita bisa lakukan
perulangan untuk objek
juga oke khusus untuk view ada yang
namanya list for range ya Jadi untuk
range ya range itu e jarak ya antara
satu angka ke angka yang lain Nah
kadang-kadang kita misalnya hanya ingin
melakukan iterasi elemen sejumlah ber
berapa kali contohnya ya Nah directive
for itu juga bisa digunakan untuk range
caranya bisa menggunakan value n in
number Nah jadi contohnya eh kalau
teman-teman misalnya n n itu nanti nama
variabelnya in contohnya numbernya
adalah 10 nah dia akan dimulai dari
nomor 1 jadi 1 2 3 4 sampai 10 Jadi
bukan dari 0 ya tapi dari 1 nah ini
cocok kalau teman-teman hanya ingin
bikin ee angka aja ya perulangan
menggunakan angka kita akan lihat
contohnya nah contohnya di sini ya ya
nah saya akan eh bikin Div contohnya di
sini for n in in 10 ya artinya nanti Ee
kita akan lakukan iterasi sebanyak 10
kali Nah tiap nanti n-nya ya tiap
angkanya dari angka 1 sampai 10 akan
disimpan di variabel n nah jadi dalam
sini kita bisa gunakan variabel n ini
nah jadi nanti Div ini harusnya totalnya
nanti akan ada 10 isinya adalah Hello
dari 1 sampai 10 kita akan coba
Oke di bawah sini misalnya saya akan
tambahkan e Div misalnya ya for e n ya
atau I saja biasa kan kita pakai i ya in
10 misalnya seperti ini nah ini saya H1
Misalnya ini i ya depannya saya kasih
Hello Nah lihat ya Hello 1 2 terus
sampai 10 nah jadi kita bisa lakukan
seperti ini juga nah ini yang dilakukan
iterasinya bukan Hnya ya melainkan
div-nya kalau saya Eh inspect kalau
tuan-an perhatikan Nah lihat yang
diiterasi itu div-nya ya ini div-nya
div-nya semuanya Nah kenapa div-nya
karena kita menambahkan for-nya itu di
div-nya Kalau teman-teman tidak mau yang
div-nya contohnya penginnya yang ininya
aja yang h-nya ya ini teman-teman harus
pindahkan ke
H Nah di sini ya Jadi kalau ini baru
h-nya saja Nah lihat ya h-nya yang
diiterasi nah seperti ini
oke
saat kita menggunakan directive for ini
teman-teman harus e tahu yang namanya
key ya jadi saat kita melakukan render
ulang pada list rendering view itu akan
melakukan strategi inpl pagech inpl
pagech itu artinya Apa artinya dia akan
Timpa ya eh ininya e elemen yang
berubahnya nah problemnya adalah jikalau
urutan elemen berubah ya jadi dibanding
memindahkan elemen pada Doom view akan
men setiap elemen dengan data elemen
yang baru contohnya teman-teman tadinya
ee punya Aray 5 gitu ya teman-teman
Nambah satu nah itu tuh e view itu
default-nya dia akan Timpa dari elemen
pertama walaupun sebenarnya kita nambah
satu kenapa enggak tambahin aja satu
gitu ya dia Timpa dari pertama
problemnya adalah kalau teman-teman
nanti punya anggap aja 10 elemen atau
100 elemen gitu ya melakukan eh
perulangannya tiba-tiba teman-teman cuma
nambah satu elemen di belakang atau
bahkan di tengah maka dia akan di
replace ulang dari elemen pertama sampai
elemen ke-101 jadi itu semakin lambat ya
nah jadi itu problemnya kalau kita
menggunakan list rendering nah strategi
ini mungkin baik ketika elemen yang
ditampilkan sederhana Jadi kalau dua
atau tiga mungkin Oke Enggak masalah
tapi kalau misalnya Kompleks ya
contohnya elemennya teman-teman
menampilkan data ee tabel yang ratusan
gitu ya atau bahkan ribuan gitu ya Nah
maka akan memperlambat prosesnya Karena
tiap perubahan akan me-replace ulang
semua elemen di listnya
nah Untungnya ada strateginya biar tidak
di-reeplace ulang semuanya nah caranya
adalah untuk memberitahu ID dari elemen
ke view-nya kita bisa menambahkan qy
pada elemennya jadi atribut qy ini
spesial ya Nah sehingga nanti view tidak
akan melakukan refles seluruh elemennya
hanya akan memindahkan atau mengubah
elemen yang berubah saja Jadi nanti dia
akan detect qy-nya sama atau tiga kalau
sama dia akan cek isi kontennya beda
atau enggak Kalau beda baru dia replace
ya ubah kalau sama dia tidak akan
apa-apakan jadi kalau teman-teman
tiba-tiba bikin tadinya 10 data
teman-teman nambah satu maka dia tidak
akan menimpa yang 10 datanya karena
dianggap sama Enggak berubah yang dia
tambahkan cuma satu termasuk kalau
teman-teman menghapus atau mengeganti
salah satu e data di areanya yang
diganti itu yang cuma berubahnya aja
Jadi ini akan lebih cepat ya Nah caranya
jadi kita bisa tambahkan binding
atribute Q pada elemennya Oke jadi
sebisa mungkin kalau teman-teman nanti
pakai list rendering itu pastikan ketika
melakukan perulangan for-nya ya itu
teman-teman tambahkan key nah biasanya
untuk ke-nya itu ya di sini udah pasti
unik ya E pakai unik contohnya
teman-teman mungkin kalau di Aray ada
id-nya nah teman-teman key-nya pakai
yang Id ini seperti itu jadi diusahakan
teman-teman tambahkan ID Oke kita akan
coba tambahkan jadi di sini contohnya
perulangan for ya item nah ini kita
tambahkan key di sini contohnya ke itu
kita ambil contohnya item
titik Sori kita pakai directif ya karena
kita mau
ambil item titik
id misalnya nah seperti ini nah jadi
nanti harapannya kalau nanti ini berubah
contohnya berubah gitu ya tengah jalan
jadi 4 ee ini ee sebagainya gitu ya Nah
itu tuh nanti si ee view itu tidak akan
me-replace ulang semuanya total Dia cuma
akan menambahkan aja atau kalau kita
ubah contohnya di sini dua gitu ya Nah
dia tuh cuma ngubah ini aja ya walaupun
ya memang tidak kerasa sebenarnya Tapi
sebenarnya kalau nanti banyak gitu ya
itu akan kelihatan agak sedikit lambat
kalau kita tidak menggunakan Q karena
dia harus replace ulang total seluruh
elemennya
Oke sekarang kita bahas tentang
directive for dan juga directive if
directive for ya dan juga if itu bisa
langsung diintegrasikan dalam satu
elemen jadi ya anggap aja kalau
teman-teman pengin lakukan perulangan
tapi sambil ngecek juga gitu ya
menggunakan if Nah itu juga bisa
teman-teman lakukan Nah Tapi teman-teman
harus tahu kalau directive if itu
memiliki prioritas yang utama dibanding
directive for jadi jikalau kondisi if
terpenuhi baru iterasi di for-nya itu
dilakukan kalau if-nya tidak terpenuhi
maka iterasi for-nya tidak akan pernah
dilakukan Jadi jangan sampai teman-teman
eh salah ya Nah jadi jangan sampai salah
mengintegrasikan for dan juga If Ya kita
akan coba contoh yang salah dulu ya
nanti kita akan Coba perbaiki Oke
Contohnya seperti ini kita akan e bikin
di sini contohnya ya jadi di sini kita
bikin E itemnya ditambahkan dan-nya true
ya Lalu dan-nya ada false dan-nya ada
false Nah kita mau misalnya berharap
hanya ingin menampilkan e items yang
dan-nya false kalau misalnya dan-nya
sudah true kita enggak mau Tampilkan Nah
mungkin teman-teman berpikirnya seperti
ini nih for item in items gitu ya lalu
di sini kita tambahkan if item dan-nya
itu e tidak ya tidak tidak e tidak dan
lah istilahnya itu jadi kita gunakan
tidak item dan nah Harapan teman-teman
adalah kalau misalnya itemnya yang dan
itu tidak akan di e iterasi ya tapi yang
tidak dan itu diiterasi nah tapi apa
yang terjadi kita lihat
hasilnya Oke kita akan coba ya tambah
kan berarti di sini yang pertama anggap
aja eh dan-nya true gitu ya Nah lalu di
sini dan-nya
false ini dan-nya false juga dan ini
dan-nya false juga ya nah jadi ada eh
tiga data yang harusnya tampil ya yang
ini yang ini dan ini jadi yang ini
harapannya tidak tampil Oke jadi
biasanya kan kita lakukan Oke kita mau
melakukan e perulangan ya nah saya akan
tambahkan tapi kalau gitu ya item titik
dannya Ya itu sama dengan false misalnya
sama dengan gini atau ya paling simpel
tinggal pakai ini aja nah seperti ini
Nah kita lihat saya akan save ya Nah ini
konsolnya ada error ya Nah tapi saya
akan coba reload ya hardad Nah Lihat
error ya di sini ada errornya nih
errornya apa cannot read properties of
undefine
dan Nah kenapa Mungkin teman-teman
berpikir Harusnya kan dia Lukan iterasi
ini lalu dicek satu persatu tapi
kenyataannya Enggak seperti itu
kenyataannya adalah kalau ada for dan
juga if di satu elemen yang sama yang
pertama kali dibaca itu adalah
if-nya Jadi yang pertama kali masuk ke
elemen Ul ini yang dibaca adalah if-nya
jadi if item titik dan tidak sama dengan
Nah bingung item itu dari mana karena di
sini tidak ada variabel item ad jug
adanya juga items Nah teman-teman
mungkin berpikir lah kan dibikinnya dari
sini nah sayangnya Enggak seperti itu
Jadi yang didahulukan adalah yang if
dulu jadi item itu makanya di sini
dibilang kan e undefine ya Nah reading
done jadi artinya apa item itu enggak
ada jadi tidak ada variable item di sini
nah jadi urutannya itu seakan-akan
seperti ini sebenarnya nah jadi nah
seperti ini jadi cek dulu itemnya dan
sedangkan item itu belum ada nah baru ke
for Nah makanya ini tidak bisa dilakukan
Jadi kalau teman-teman berharap seperti
ini ini tidak bisa dilakukan Nah terus
gimana caranya kalau teman-teman emang
pengin mengecek ya setelah melakukan
perulangan maka kita tidak boleh
menambahkan di sini ya tapi teman-teman
nanti tambahkan di dalamnya nah caranya
gimana teman-teman tinggal perbaiki
seperti ini contohnya ya jadi di sini ee
seperti biasa ya Nah kita lakukan ee
perulangan ya di sininya Nah baru di
dalam sini kita lakukan if jadi yang
for-nya itu dinaikkan ke atas nah
pertanyaannya saya kan tidak mau bikin
tag apapun di atasnya simpel kalau
seperti itu teman-teman tinggal gunakan
tag template Nah kalau template Ini itu
sebenarnya nanti tidak akan dijadikan
sebagai elemen di dom-nya ya Nah ini
sorry ini harusnya yang benar ya ini
saya e belum ganti tapi ini yang
benarnya jadi teman-teman naikkan ke
atas yang for-nya ya nah jadi if-nya
tetap di sini jadi if di sini berarti
bisa baca Karena dia sudah baca yang
item di for ini Nah tapi di sini elemen
nya teman-teman ganti pakai template Oke
kita akan coba jadi di sini ini tetap di
sini misalnya Ya nah tapi yang for ini
kita naikkan ke atas Nah jadi di sini
kita pakainya template seperti ini ini
saya akan Cut masukkan ke sini nah
hasilnya lihat ya sukses Nah jadi
seperti ini kalau teman-teman mau
menggabungkan antara for ya directive
for dan juga directive if kalau
teman-teman gabungkan dalam dalam satu
elemen maka dia didahulukan yang if Dulu
Bukan Yang for
dulu sekarang kita bahas tentang event
handling untuk menambahkan event
handling ya pada elemen kita bisa
menggunakan directive yang namanya on
nah diikuti dengan nanti argumen ya
argumennya apa argumennya berupa Nama
event-nya misalnya contohnya V on Click
seperti ini sama dengan Nah nanti di
sini adalah function yang dipanggil ya
di event handling-nya atau kita juga
bisa menggunakan shortcut ya Nah
Kebanyakan orang menggunakan shortcut
karena kalau mengetik seperti ini ini
lumayan panjang ya Jadi kita biasanya
menggunakan shortcut menggunakan simbol
add nah jadi teman-teman contohnya Oke
saya mau menambahkan event untuk klik
Nah kita bisa langsung add cikck seperti
ini jadi simpel sekali Nah value dari
directive Von ini ini bisa diisi dengan
function atau bahkan Inline statement
Kalau teman-teman pengin langsung
mengeksekusi e statement tertentu ya
atau bahkan teman-teman bisa akses objek
ya tanpa argumen apapun Nah jadi
teman-teman bisa lakukan seperti itu Nah
kita bisa lihat di sini ya ini adalah
directive V
on-nya Nah kalau teman-teman perhatikan
itu ada banyak sekali ya eh ininya e
sebenarnya untuk yang event-nya ya
hampir semua event yang ada di e web itu
didukung kayak klik mouse up Mouse over
dan lain-lain itu banyak banget ya Jadi
teman-teman mungkin sudah terbiasa ya
kalau kita bikin event handler di eh
javascript ya jadi semuanya itu bisa
kita
lakukan Nah jadi hampir semua event
handler itu bisa dilakukan di view jadi
semua event yang ada di sini ya kalau
kita perhatikan jadi ada banyak event di
sini Ya Termasuk yang sering kita
gunakan contohnya Yang Form kah yang
Mouse ya yang keyboard ya dan lain-lain
itu banyak yang bisa kita gunakan jadi
di sini juga ya event-eventnya itu bisa
kita gunakan jadi te teman-teman tidak
usah khawatir karena ya ujung-ujungnya
kan akan jadi Eh ini juga ya Eh
javascript untuk web
juga Oke kita akan Coba lakukan studi
kasus kecil ya Jadi sebelumnya kan kita
sudah membuat halaman untuk melakukan
say hello Nah sekarang kita akan
tambahkan event input ya jadi event itu
kan ada on input gitu ya jadi kalau kita
masukkan ya eh kata-kata di dalam
inputnya Nah jadi kalau input first name
dan juga last name ya Nah sehingga ya
perubahan terjadi secara instan tanpa
harus menunggu pengguna mengklik
tombolnya Oke Jadi sebelumnya ya kita
coba buka lagi yang say
hello itu kan saya harus masukkan dulu
chcho contohnya kanedi Saya klik say
hello Nah baru nongol di sini gitu ya
nah saya pengen e tambahkan event
handler di dalam e input ini jadi on
input ya jadi eh Ketika saya mengetikkan
nah saya pengin langsung berubah di sini
nah jadi kita akan coba tambahkan
sekarang ya caranya gimana simpel sekali
Nah di sini contohnya saya akan eh
tambahkan function yang namanya change
first name jadi saya akan ubah yang
person first name-nya saya ambil dari
dokumen get Element by ID yang first
name value lalu di sini function change
last name eh person last name Saya akan
ambil dari get Element by ID yang last
name value-nya nah lalu di input ini nah
saya tambahkan event-nya adalah add
input jadi di sini ya kayak V on input
gitu ya saya akan change first name
artinya saya akan manggil Yang
ini kalau yang ini itu change last name
jadi saya manggil Yang change last name
Nah jadi teman-teman bisa lakukan
seperti itu Oke kita akan
coba say hello ya Nah ini kita akan
tambahkan function baru di sini function
change first name ya Nah ini eh person
titik first name itu saya ganti jadi
dokumen get Element by ID first name
kita ambil
value-nya Oke saya akan copy nah ini
change last name ya
oke yang ini kita ambil yang last name
Dan ini juga kita ambil yang last name
Oke selesai Nah di sini saya akan
tambahkan kita bisa gunakan V ya on
input misalnya ya ini adalah
change first name ya Nah atau paling
cepat adalah add input nah seperti ini
sama dengan change last name Nah jadi
kalau teman-teman perhatikan ini ada
banyak ya Jadi ini adalah event-event
yang bisa kita tambahkan ini hampir
semua event ya yang ada di ee ini di web
Ya itu bisa ditambahkan di
sini oke Saya save Nah kita lihat
hasilnya saya akan ubah langsung Echo
Nah lihat dia jadi instan ya
perubahannya Jadi saya tambahkan event
handler-nya yang on input seperti ini
Jadi ini caranya kalau teman-teman mau
menambahkan event handler
Oke pada kasus sederhana Kita juga bisa
menggunakan yang namanya Inline
statement pada value di dalam directive
on-nya Nah contohnya teman-teman pengin
menaikkan incrementen ya Nah teman-teman
kan biasanya kan bikin function-nya gitu
ya nah teman-teman misalnya ee ini gitu
ya Ee lakukan itu ee dari tombol kliknya
itu manggil function untuk incremennya
nah kadang-kadang agak ribet kalau
contohnya isinya Itu sebenarnya Cuma eh
menaikkan sebuah variabel aja nah
dibanding seperti itu ya udah aja kita
bisa gunakan yang namanya Inline
statement jadi seakan-akan isi dari
function-nya kita masukkan ke situ ya
oke contohnya di say hello itu kan ada
yang increment ya Nah di sini ya yang
button increment nah dibanding Saya
manggil increment kita bisa langsung
counter plus plus Nah jadi seperti ini
jadi kita bisa lakukan seperti itu juga
Nah nanti si view-nya itu pintar ya jadi
dia bisa mendeteksi di dalam sini itu
apa kalau di sini adalah nama function
maka dia akan manggil si function-nya
kalau di sini ternyata statement ya
contohnya di sini counter plus+ maka dia
akan mengeksekusi si statement-nya Nah
jadi teman-teman agak sedikit bebas
Sebenarnya ya teman-teman bisa bikin
function kah atau kalau ah Ini sederhana
banget cuma Naikin aja ya udah langsung
e statement-nya di sini kita akan Coba
ubah ya Jadi sebelumnya yang ini itu kan
Eh incremen ya Nah incremen di sini nah
kita manggil Yang incrementen ini
contohnya kan ujung-ujungnya sebenarnya
naikin ini ya counter value plus plus
nah ini saya bisa Hapus Kalau di dalam
template itu kita enggak perlu e manggil
value kayak gitu enggak perlu ya kita
bisa langsung counter langsung saya set
plus plus misalnya nah seperti ini Nah
Lihat apa yang terjadi ya Nah lihat ini
sama aja tidak ada bedanya Jadi kalau
teman-teman pengin yang langsung aja deh
di sini ya Nah teman-teman bisa lakukan
seperti itu
Oke sekarang kita bahas event argumen
nah saat kita membuat event handler ya
di javascript kita tahu bahwa kita bisa
mengakses yang namanya event object pada
parameter di event handling function-nya
nah hal itu juga bisa dilakukan di view
kita bisa menambahkan parameter event
objeknya jadi ini bawaan dari web ya
jadi kan biasanya kan saat kita bikin eh
event handler di javascript misalnya
kita bisa nambahkan satu parameter
eventnya nah di dalam event itu kan
teman-teman bisa dapatin Nanti kayak
targetnya Siapa yang mengeksekusi dan
lain-lain Nah jadi kita bisa tambahkan
juga di sini Jadi ini bawaan dari
dokumen object modelnya Oke contohnya
yang sebelumnya ya yang change first
name dan juga change last name nah yang
tadi kan kita pakai get Element by ID
nah itu agak ribet sebenarnya nah
teman-teman bisa tambahkan di sini
parameter event-nya Nah jadi nanti kalau
teman-teman e pengin dapetin targetnya
Siapa sih yang ng-rigger event ini ya
teman-teman tinggal ambil event titik
targetnya titik value ya karena kita mau
ngambil si value yang ada di sini nah
jadi ini bakal lebih simpel ya dibanding
kita sebelumnya yang menggunakan get
Element by ID Oke kita akan coba Jadi
yang ini kita tambahkan parameter event
ya Nah ini saya tinggal gunakan event
target value nah simpel jadi ini juga
sama saya tambahkan
event Nah tinggal event target value Oke
hasilnya Harusnya sama ya Nah
lihat nah lihat jadi sama aja jadi
teman-teman juga Bisa tambahkan
parameter event ya ke ketika memanggil
function untuk event handler-nya
oke yang terakhir kita bahas tentang
event modifier nah sangat biasa ketika
kita membuat event handler kita
memanggil beberapa hal Contohnya seperti
contohnya prevent default Jadi kalau
teman-teman contohnya mau manggil tombol
submit tapi teman-teman pengin
menghentikan aksi default submitnya nah
biasanya kan kita prevent default nah
atau misalnya teman-teman pengin e
men-stop propagation dari satu event ke
event elemen yang ada di atasnya
Biasanya kita Panggil stop propagation
misalnya seperti itu Nah hal ini
teman-teman bisa lakukan manual
Sebenarnya ya jadi contohnya teman-teman
eh lakukan di sini gitu ya contohnya e
event titik stop
Eh stop propagation ya tadi ya stop
propagation gitu ya jadi
stop Sori
stop propagation ya Nah teman-teman bisa
panggil seperti ini atau event titik eh
prevent default ya bisa lakukan seperti
ini juga ya itu kan biasanya kita
lakukan secara manual Nah kalau di view
itu teman-teman ada cara yang lebih
gampang ya caranya gunakan modifier kita
tahu kalau modifier itu berarti eh
setelah argumen ya Ee di dalam directive
teman-teman gunakan titik Lalu nama
modifier-nya nah jadi kita cukup
menambahkan event modifier saat
menambahkan Von atau juga add nah view
menyediakan banyak modifier Seperti
contohnya event modifier key modifier
dan juga Mouse modifier kita bisa lihat
di sini ini adalah event modifier
contohnya ya Nah contohnya ada stop ya
untuk stop propagation ada prevent untuk
prevent default dan yang lain-lain ada
banyak ya teman-teman bisa baca di sini
nah ada juga Key modifier ya contohnya
teman-teman e menambahkan key up gitu ya
tapi kalau key up-nya itu misalnya yang
page down misalnya ya Eh karakternya Nah
jadi teman-teman juga bisa ya ada e page
down misalnya ada enter ada tab ada
delete ada Escape dan lain-lain ya Nah
ada juga control dan lain-lain ada
banyak gitu ya atau ada mouse button
contohnya teman-teman pengin Oke ini eh
event-nya adalah klik gitu ya tapi harus
yang left atau harus yang right atau
harus yang middle Ya teman-teman nanti
tinggal tambahkan contohnya klik gitu ya
Nah nanti eh pakainya yang eh ini ya
yang left misalnya atau yang right gitu
ya Nah teman-teman bisa lakukan seperti
itu Nah kalau teman-teman misalnya eh
pengin menambahkan modifiernya lebih
dari satu teman-teman tinggal tambahkan
titik lagi aja contohnya klik titik
conttrol titik exakct gitu ya jadi
teman-teman tinggal tambahkan jadi
modifier-nya banyak ya ya mungkin kita
enggak bisa praktikkan semua tapi
teman-teman nanti bisa baca di sini ya
Jadi ini ada event modifier key modifier
dan juga Mouse modifier Nah jadi
simpelnya nanti ya setelah event-nya
contohnya ya di sini nah teman-teman
bisa tambahkan contohnya di sini klik
titik prevent Nah jadi teman-teman bisa
tambahkan seperti ini Oke jadi yang
sebelumnya di sini contohnya gitu ya ini
kita akan bungkus dalam form misalnya
seperti ini jadi kalau form ya kita akan
coba dulu ya ya Ee bungkus dalam
form seperti ini ya Nah kita akan lihat
ini harusnya ng-refresh ya kalau dia
pakai form karena dia akan submit ya
Jadi kalau saya masukkan Echo kanedy
Saya klik saya Hello Nah lihat dia
ng-refresh ya karena dia nge-submit
ulang jadi ini kehilang lagi nih nah
saya mau prevent eh ini prevent default
jadi diai Hello biasanya saya akan
tambahkan di sini event ya lalu event
titik prevent
default Nah biasnya kita lakukan seperti
ini nah saya coba Refresh dulu Echo
kanedi saya say hello Nah lihat ya dia
tidak ng-refresh lagi nah ini lumayan PR
nih kalau kita harus bikin terus-terusan
seperti ini jadi tibanding saya bikin
seperti ini ya nah saya tambahkan aja di
sini klik titik prevent nah seperti ini
lalu saya save saya akan Refresh dulu
nah saya akan coba tambahkan Echo kanedi
ketika Saya klik saya Hello Nah lihat ya
dia tidak melakukan submit form-nya
karena kita tambahkan modifier
prevent-nya Nah jadi seperti ini kalau
teman-teman mau menambahkan modifier ya
Jadi teman-teman tinggal tambahkan
setelah event eh ininya ya argumennya di
sini ada banyak teman-teman bisa cek ya
Nah ini ada banyak banget tuh jadi
teman-teman tinggal pilih
saja sekarang kita bahas tentang input
binding
saat kita membuat form di front end
kadang-kadang Kita harus melakukan
sinkronisasi dengan data di state Nah
jadi seperti yang sebelumnya ya
contohnya yang say hello kita
sinkronisasi antara input first name
dengan state yang ada di first name
person-nya nah hal yang bisa kita
lakukan seperti pada materi sebelumnya
jadi menambah event handler ya lalu
melakukan update data di state secara
manual di event handler-nya Nah jadi
problemnya adalah kalau misalnya nanti
inputnya banyak contohnya ada lima atau
10 nah ini kan lumayan rumit ya dan
lumayan banyak hal e alias bertele-etele
karena kita harus banyak banget bikin
event handler untungnya view menyediakan
directive yang namanya V model nah yang
bisa kita gunakan untuk melakukan
sinkronisasi data state dengan data
input atau kita bilang namanya adalah
binding ya jadi mengikatkan antara state
dan juga inputnya Nah kita bisa gunakan
directive model namanya Nah jadi
teman-teman bisa gunakan directive model
nah ini ya itu limited Ya hanya untuk
input select dan juga text area di luar
dari ini gitu ya itu tidak bisa Jadi
kalau misalnya teman-teman mau binding
dengan komponen di luar ini ya Nah itu
tidak bisa jadi sampai saat ini memang
ya ini untuk input select dan juga text
area
Oke jadi saat ini yang supported input
binding Ya kurang lebih ya itu yang
pertama elemen input dan juga tekt area
ya Yang nanti dia kalau teman-teman
melakukan binding ya ke dalam si
state-nya itu nanti dia akan mengubah
atau mensinkronisasikan antara state dan
juga inputnya itu menggunakan event
input Nah jadi otomatis tuh jadi
teman-teman tidak perlu menambahkan
event input ya jadi teman-teman eh
enggak perlu itu sudah otomatis ya nanti
tersinkronisasi lalu ketika teman-teman
gunakan elemen input type-nya adalah
checkbox atau juga radio Nah ini kan
tipenya Bulian ya checkbox atau radio
ini ini menggunakan atribut checket ya
dan juga menggunakan change event jadi
bukan Input event tapi change event Nah
kalau teman-teman menggunakan elemen
select ya Nah itu dia menggunakan
attribute value ya E binding dengan
state-nya dan dia akan menggunakan
change event juga nah jadi seperti ini
jadi ketika teman-teman melakukan
binding antara input ya Eh dan text area
dengan state itu teman-teman tidak perlu
bikin input event lagi kalau yang input
checkbox atau radio itu teman-teman
tidak perlu bikin event change lagi dan
yang select teman-teman juga tidak perlu
bikin event change juga
oke nah Selain itu ya saat teman-teman
menggunakan model binding ini itu dia
juga ada yang namanya model modifier-nya
jadi saat kita menggunakan directive
model kita bisa menggunakan beberapa
modifier yang pertama ada yang namanya
lazyzy lazy ini ya ini yang digunakan
untuk untuk mengubah data ketika menjadi
event-nya change bukan lagi Inut Nah
jadi mungkin Wah terlalu eh banyak
perubahan kalau tiap kita ngetik satu
karakter langsung di e sinkronisasi ke
state-nya misalnya kita pengin Nanti aja
kalau sudah selesai ya ketika berpindah
ya e artinya event change-nya dirigger
baru deh disinkronisasi nah kita bisa
gunakan modifier la atau kita tahu nih
data yang kita mau input itu adalah
number bukan string biasa atau bukan
teks biasa misalnya nah teman-teman bisa
tambahkan number atau teman-teman
misalnya Oh saya mau nanti spasi di kiri
dan kanannya Itu otomatis dihapus ya
ketika disinkronisasi ke modelnya eh ke
state-nya maksudnya nah teman-teman
gunakan trim nah teman-teman juga bisa
lakukan itu jadi ini ada tiga modifier
ya Yang bisa teman-teman juga gunakan
ketika menggunakan e directive model Oke
kita akan coba ya jadi misalnya ya kita
akan coba bikin halaman kontak us jadi
kontak as ini nanti e ada input ya kita
akan coba gunakan e sinkronisasi antara
data state dan juga data e ininya data
yang kita e buat di inputnya itu
menggunakan directive model jadi kita
akan buat kontak html nanti kita bikin
kontak JS dan juga kontak elemen Oke
kita akan langsung buat
ya Oke jadi ee sekarang kita berarti
bikin ini dulu ya bikin ee di Fit
config-nya dulu ini kontak misalnya ya
nah saya akan buat di sini kontak juga
Oke saya akan copy yang Hello menjadi
kontak di sini ini berarti kita kontak
JS
oke yang Hello JS saya akan copy kontak
JS oke yang Hello view saya akan replace
jadi kontak
ya Oke Berarti sekarang terakhir kita
bikin eh view komponennya yaitu adalah
kontak
Oke kita akan coba buka di
sini nah ini masih kosong ya
Oke kita akan coba implementasikan
Oke jadi kita akan bikin di sini ya
kontak kita pakai reaktif ya Nah
selanjutnya di sini ada name ada email
ada Age ada type ada
Ya ada juga message nah tipenya
beda-beda nih ya nah jadi ada name yang
string ada email string ada Edge juga
number type juga regular ini nanti type
ini kita penginnya misalnya pakai ini ya
pakai e select misalnya ya nanti komain
ya nanti ada checkbox misalnya Nah nanti
ada message ini adalah text area Nah
nanti kita bikin Nah nanti kita bikin di
sini template-nya contohnya contact us
ini form Nah nanti di sini ada eh name
ya Nah kita cukup gunakan V model Nah di
sini teman-teman binding-nya mau ke mana
contohnya di sini contact name nah saya
mau di sini contohnya yang email ya itu
binding-nya ke kontakct email nah ini
yang Edge gitu ya type-nya number nah
ini V modelnya saya tambahkan titik
number karena saya mau inputnya adalah
number jadi contakct Edge dan seterusnya
nanti teman-teman tinggal Eh ini ya Eh
bikin ya nanti contohnya yang komponen
eh selanjutnya seperti ini ini yang
untuk eh ini ya yang select contohnya di
sini ini ke kakct type init untuk yang
komplain ini checkbox ya Nah ini ke
kontak komain lalu ini untuk yang text
area ke kakct message Nah jadi nanti
kita akan preview juga di bawahnya jadi
harapannya setiap kita ketik ya di sini
perubahannya itu Real Time nanti berubah
di sini juga Karena di sini setiap
perubahan dia otomatis akan berubah jadi
walaupun kita enggak perlu bikin event
handler secara otomatis akan
tersinkronisasi jadi setiap perubahan
yang terjadi di inputnya otomatis akan
mengubah data state-nya jadi semuanya
jadi otomatis Oke kita akan coba
praktikkan
Oke ini lumayan panjang ya Jadi kita
akan bikin dulu di sini eh kontak ya
Jadi kita bikin ini kita bikinnya pakai
reactif karena ini tipenya objectek lalu
name dulu contohnya string kosong dulu
misalnya lalu
email string kosong eh Edge kosong dulu
misalnya type
eh
regular lalu komain
ini false dulu lalu di sini message-nya
oke seperti ini selesai Nah kita akan
bikin di sini H1 misalnya contakct As ya
lalu saya bikin form Oke saya akan bikin
Div misalnya di sini eh label Nah di
sini label for name misalnya yang
pertama jadi ini name Nah kita bikin di
sini input eh type-nya adalah text
id-nya adalah name l di sini modelnya ya
kita masukkan ya di sini langsung ee
adalah kontak ya titik kita ambil yang
name nah seperti
ini Oke saya akan copy P di sini jadi
yang kedua adalah yang email ya Jadi ini
email ini type-nya adalah
email ini email dan Ini
email Oke selanjutnya di sini adalah age
ya jadi di sini Age ini eh number ya
lalu di sini
Age ini kontak model titik number ya Nah
ini kita pakai yang
ge Oke selanjutnya eh itu yang ini ya
yang
eh type type itu dia pakainya select ya
jadi saya di sini
Div label for ee tadi apa ya type ya oke
di sini adalah type Oke kita pakai di
sini berarti select ya select id-nya
adalah type misalnya ya jadi eh name-nya
type lu di sini modelnya kita ambil dari
contakct type
oke nah kita bikin option-nya jadi
misalnya kita bikin dua option aja value
regular regular lalu di sini piv
oke lalu kita bikin lagi di sini Yang
komain
ya Ini tipenya adalah checkbox ini
komain Lalu di sini
eh komplain nah seperti ini nah lalu
kita bikin lagi yang terakhir ya yang
terakhir itu berarti eh Oh ya kita di
sini adalah message berarti
ya Nah ini pakainya yang text area Tex
area seperti ini ya Nah kita bikin di
sini text area id-nya message contohnya
name-nya message lalu di sini
modelnya kita ambil dari kontak titik
message Oke selesai jadi kita sudah
bikin formnya nah nextnya misalnya ya
untuk mengecek Apakah benar data ini
berubah di sini ketika kita ketik
contohnya ya di sini nah kita akan
tambahkan di bagian paling bawah ya H1
misalnya preview ya Nah seperti ini jadi
di sini eh Div misalnya ya simpel aja
saya gunakan P
[Musik]
name contact name ya Nah kita ambil di
sini adalah email
Age type complain
message
Oke kita coba sekarang ya Jadi kita akan
lihat hasilnya saya coba masukkan
namanya Echo Nah lihat ya berubah secara
otomatis
email-nya ya
-nya misalnya ya jadi saya masukkan ini
type-nya saya ubah ini saya coba
perbesar nah ini saya ubah Via IV Nah
lihat dia berubah komplain nah dia
berubah juga ya message nah dia berubah
Nah jadi lebih simpel ya kalau kita
menggunakan e input binding menggunakan
directive model jadi teman-teman enggak
perlu manual lagi seperti yang
sebelumnya yang say hello ya ini kita
manual ya Eh jadi kita tambahkan input
di sini untuk mengubahnya satu persatu
bayangkan kalau seperti ini ya ini kan
ada banyak nih ya Ada Lima maka kita
harus bikin lima eh function ya untuk
mengubahnya nah Nah kalau kita
menggunakan model ini directive model
ini kita bisa menggunakan eh input
binding ya dari input ini kita binding
ya kita hubungkan dengan si state-nya
jadi ini lebih mudah ya dibanding
teman-teman lakukan update secara manual
satu
persatu sekarang kita bahas tentang
watchers
ya view memiliki fitur namanya adalah
watch function nah ini digunakan untuk
meregistrasikan callback function yang
akan dirigger otomatis ketika sebuah
state berubah jadi misalnya kalau
teman-teman pengin registrasikan sesuatu
ya contohnya Oh saya mau ketika state
ini berubah tolong dipanggil function
ini Nah kita bisa daftarkan ke dalam
watch function Nah kita bisa melakukan
banyak hal di watch function misalnya
mengubah Dom misalnya ya atau misalnya
memanggil api ya kalau teman-teman
pengin lakukan jadi misalnya kalau
terjadi perubahan di dalam sebah state
Saya pengin e dom-nya berubah misalnya
ya atau misalnya api dipanggil Nah kita
bisa lakukan seperti itu Nah watch
function itu secara default sifatnya
adalah lazy artinya Apa artinya
callback-nya itu hanya akan ditrigger
setelah state-nya berubah jadi ketika
pertama kali dioad aplikasinya ya Atau
eh komponennya itu tidak akan dipanggil
dulu Nah jadi state awal itu tidak akan
dipanggil tapi ketika state-nya itu
diubah contohnya baru dia dipanggil Nah
jadi seperti seperti itu jadi watch
function itu memiliki tiga parameter
parameter pertama adalah
source-nya parameter kedua adalah
callback function-nya ya dan juga
parameter ketiga adalah
options-nya nah source pada watch itu
bisa berupa getter function atau
reference ya atau reaktif ya atau Aray
yang berisi data tersebut Jadi bebas
jadi teman-teman enggak cuma bisa eh oh
contohnya kalau satu state aja contohnya
atau dua state atau state itu boleh J
contohnya kalau set ini berubah Saya mau
panggil ini Nah itu bisa teman-teman
lakukan jadi teman-teman bisa gunakan
watch function Nah jadi ya Watch
function di sini nah ini contohnya
contohnya ya teman-teman tinggal panggil
watch kalau ini Kebetulan dari function
Nah nanti ini ya ini akan dipanggil
setiap ini berubah statenya ya Nah kita
akan
coba Oke kita akan bikin ya dalam bentuk
e studi kasus yang sederhana Jadi
sekarang kita akan Coba bikin contoh
halaman dinamis di mana isi dari
halamannya akan kita ambil via Ajax ya
nah data ajax-nya akan diambil
tergantung nanti input yang dipilih oleh
pengguna melalui input select option Nah
jadi nanti kita bikin halaman produk
nanti kita akan bikin beberapa data ya
contohnya produk 1 produk 2 produk 3 dan
seterusnya Nah kita akan coba ee nanti
bikin produk komponen nanti di sana ada
eh select-nya kalau kita pilih select
sat maka dia ambil data kita produk satu
pakai Ajax kalau pilih dua ambil juga
produk dua e pakai Ajax juga dan
seterusnya Oke kita akan Coba bikin dulu
ya
Oke saya akan bikin di e Fed config-nya
di sini ini adalah produk ya ini produk
html Oke selanjutnya saya akan copy
counter jadi produk html nah ini kita
ganti ini
adalah produk JS ya nah saya akan copy
yang main eh sorry yang Hello saya akan
copy produc JS Oke kita akan ganti yang
Hello viw jadi
produk sekarang kita bikin yang
produknya Oke selesai Nah selanjutnya
apa yang kita lakukan nah sebelum kita
bikin komponennya ya kita akan bikin
dulu datanya jadi kita akan bikin di
public ya kita bikin produk 1 produk du
produk 3 E json-nya ini produk sat
contohnya Ini produk du produk 3
teman-teman bebas mau bikin seberapa
banyak produk pun Oke jadi nanti ini
kita akan Panggil via ajax-nya jadi di
sini saya akan bikin di dalam public e
produ 1.json ya Nah jadi di sini
contohnya ID 1
name produk 1 di sini price contohnya
100 nah seperti ini jadi nanti ini bisa
kita p Panggil menggunakan ajak di sini
ya produk 1.json nah dapat seperti ini
Oke saya akan copy produk 1 jadi produk
2 ini saya modifikasi dulu
Oke saya akan modif e bikin lagi produk
3 ya
oke selesai kita sudah bikin tiga produk
oke next-nya kita akan bikin ya Eh
komponen produknya Jadi yang pertama
kita akan bikin produk ID jadi ini
produk Id ini adalah produk yang saat
ini dielect ya atau dipilih nah saya
akan Tampilkan dulu ya eh sori Saya akan
pilih dulu kosong dulu di sini jadi kita
bikin E sebagai state ya Kosong lalu
saya akan bikin produk juga nah ini kita
bikin pertamanya NL karena belum ada
produk yang dipilih Oke Nah selanjutnya
di dalam template Seperti biasa saya
akan di sini pilih produk id ya
default-nya kita pilih yang kosong Nah
nanti kita bisa pilih yang produk 1
produk 2 atau produk 3 nah ini kita
binding dengan model produ ID jadi nanti
otomatis produk id-nya berubah nah lalu
di sini kita cek kalau dia ada data
produk ya jadi produknya itu bukan NL
Nah kita akan Tampilkan data produknya
di sini jadi produk id-nya name-nya dan
juga produk description-nya nah
pertanyaannya Gimana caranya mendeteksi
kalau produk Id ini itu berubah nah
caranya kita bisa gunakan watch function
jadi watch product ID jadi artinya apa
Jadi kalau state product Id ini berubah
nah saya pengen Tolong panggil function
ini Nah di sini teman-teman bisa
tambahkan dua parameter parameter
pertama adalah new value-nya dan di sini
adalah old value-nya Nah kita akan cek
kalau new value-nya itu ada datanya ya
Jadi kalau dia tidak pilih yang kosong
misalnya atau datanya tidak Nul Nah jadi
kita cek kalau datanya memang ada nah
kita akan Coba panggil menggunakan Ajax
ya ke slash Nah di sini adalah new
value-nya apa titik json Nah nanti kita
akan ambil data json-nya kita simpan ke
produk ini jadi ke dalam state produknya
Nah jadi otomatis state produknya
berubah harusnya nanti akan tampil di
sini nah jadi setiap ada perubahan data
product Id ini watch function ini ya
callback function yang ada di sini ini
akan otomatis dipanggil Nah jadi
teman-teman bisa melakukan apapun ya
ketika a terjadi perubahan di produk ID
Oke kita akan coba praktiikkan
Oke jadi di sini ya di dalam template
kita akan e bikin dulu ya berarti di
sini
label
for produ ID Contohnya seperti ini Oke
jadi ini produk id eh select misalnya ya
nah jadi ini kita Oh ya kita bikin dulu
di sini cons eh produk ID yang dipilih
kita bikin dalam reference defaultnya
kita masukkan kosong lalu kita nanti
produk yang kita ambil dari Ajax itu
kita simpan di sini ya ini defaultnya
kita pakai yang N0 Oke jadi di sini kita
gunakan yang modelnya itu ke produk ID
ya yang dipilihnya berapa Nah jadi di
sini ada option e value yang pertama
kosong ya lalu eh produk 1 tadi kita
bikinnya produk 2 dan produk 3 ya ini
produk
3 produk
2 produk 1 Oke saya akan coba tampilkan
dulu produk html nah hasilnya ada ya
semuanya seperti ini Oke selanjutnya
kita akan Tampilkan di bawah sini ya
kita akan Tampilkan di sini Div misalnya
nah kita cek kalau ya ada data produknya
ya kalau ada data produknya itu kita
tampilkan H1 contohnya ini produk eah
kita tampilkan ID kita ambil dari produk
ID ya Lalu ada produ name dan product
description Oh kita tadi nambahin
description enggak ya Oh sorry bukan
description tapi price ya ini salah ini
price maksudnya
nah price name nah selesai Oke ini belum
muncul apa-apa ya Dan kalau kita
pindahkan pun dia tidak muncul ya Kenapa
karena memang e kita belum memanggil
menggunakan Ajax Nah jadi sekarang saya
akan gunakan watch Ya saya akan gunakan
watch nah saya akan watch ya atau
perhatikan si produk ID nah kalau produk
id-nya berubah Saya pengen panggil si
callback function ini saya akan bikin
dalam asing ini adalah New value-nya dan
ini adalah old value-nya jadi kita bisa
e ini juga ya perhatikan sebelum dan
setelahnya Oke jadi kalau misalnya eh
new value-nya itu ada datanya ya Nah itu
kita mau ambil apa kalau tidak Nah kita
mau contohnya produk titik
value sama dengan 0 nah jadi state-nya
kita ubah ya jadi 0 tapi kalau ada nah
kita akan ambil Eh respon sama dengan eh
waight fet misalnya ya Nah kita ambil
yang
slash
E new value sorryi new value Ti json nah
seperti ini Oke kita akan ambil produk
titik value-nya sama dengan weight
respon
json selesai ya Jadi nanti setiap ini
kita akan coba inspect elemen kita lihat
apakah dia manggil E saya pilih Network
ya nanti di sini kita lihat apakah dia
ada Ajax atau enggak ya nah saya akan
pilih ke produk S Nah lihat dia muncul
ya manggil ajak di sini kita bisa cek
nah dia manggil produk satu jadi dia
manggil ajak ke sini saya pilih yang
produk du nah dia manggil juga ya ajak
ke produk du saya pilih yang produk 3
Nah lihat dia masuk saya pilih yang
kosong nah dia hilang karena kita
masuknya ke di sini new value-nya false
ya lalu masuknya ke sini nah jadi
teman-teman bisa gunakan watch untuk
mendeteksi Apakah sebuah set berubah
atau tidak Nah kalau berubah kita mau
melakuin apa Nah jadi teman-teman bisa
gunakan
watch seperti ini Jadi ini sering sekali
kita lakukan
Oke kita lanjut ya Nah kita bahas
sekarang tentang Watcher options-nya nah
secara default watch itu ya functionnya
itu lazy artinya dia akan menunggu sour
berubah duluah
callback function-nya akan dirigger dan
akan ditrigger ulang kalau source-nya
berubah lagi artinya kalau pertama kali
dioad dia tidak akan memanggil apapun ya
jadi di sini kalau kita refresh coba
saya tambahkan log ya di sini conso Tik
log Eh misalnya call watch callback Ya
saya akan save saya akan lihat di bagian
konso saya akan refresh ya Nah lihat dia
tidak muncul sama sekali ketika saya
ubah Nah baru dia muncul artinya dia
lazy ya jadi dia nunggu perubahan dulu
baru di panggil kalau tidak berubah dia
tidak akan dipanggil Nah kita bisa
menambah option di dalam watch function
ya untuk mengubah behavior default-nya
dari si watch function ini Nah kita bisa
menambah option yang namanya immediate
menjadi true kalau kita ingin watch-nya
itu langsung mengeksekusi callback saat
pertama kali Nah ini cocok kalau kita
ingin load data awal langsung misalnya
contohnya teman-teman e di awal kan
kebetulan di sini kosong ya Jadi kalau
saya refresh ini beneran kosong nah
teman-teman penginnya Oh kalau bisa di
awal e langsung aja Panggil contohnya
produk S gitu ya jadi di awal Tu
langsung muncul produk sat dulu Nah itu
kita bisa menggunakan yang option yang
namanya immediate true jadi di awal
langsung dipanggil baru nanti ketika
berubah baru Dipanggil lagi nah atau
kita juga bisa menambah option yang
namanya Once through defaultnya itu
ketika berubah ya state-nya dia ak
Dipanggil lagi nah kalau teman-teman
tambahkan wants true artinya dia tidak
akan dipanggil ulang atau dirigger ulang
ya jadi dia cuma sekali doang jadi
ketika diubah-ubah pun state-nya dia
tidak akan Dipanggil lagi jadi cuma
sekali aja Nah jadi ini cocok kalau
memang penginnya sekali aja gitu ya jadi
kalauya penginnya sekali enggak Mau
dipanggil lagi ya teman-teman bisa
gunakan Once through Nah jadi
teman-teman ada dua option nih ada
immediate ya ada juga wants kita akan
coba nih
jadi misalnya untuk data pertama saya
ganti dari yang tadinya string kosong
jadi produk 1 nah lalu saya pengen
tambahkan di sini immediate-nya adalah
true jadi di sini Saya tidak perlu pakai
if else lagi jadi saya tahu kalau di
awal itu pasti minimal produknya adalah
produk sat Oke kita akan coba jadi di
sini ya kita akan Hapus yang option yang
kosong Nah kita hapus Nah di sini itu
kita pakai yang produk sat saya save Nah
Lihat ini produk satu Ya nah tapi ini
tidak muncul Kenapa tidak muncul ya
karena tidak dipanggil Nah kita pengin
ya Harus dipanggil di awal gitu ya Nah
kita bisa ubah ya Jadi ini saya tinggal
e pindahkan ini kita hapus Nah karena
saya yakin ya e ada satu data pertama
jadi di sini kita tambahkan parameter
yang ketiga itu adalah option contohnya
immediate menjadi true Saya save Nah
lihat yang terjadi dia langsung
dipanggil nah Ketika saya ubah pun nanti
dia dipanggil lagi Ketika saya ubah
Dipanggil lagi Nah jadi seperti ini jadi
kalau teman-teman pengin di awal
langsung dipanggil Git ya ya teman-teman
tinggal tambahkan immediate true kalau
teman-teman tambahkan on-nya true ya
Saya save saya akan refresh saya akan
coba pindahkan ke produk 2 lihat dia
tidak dipanggil lagi karena kita
tambahkan once-nya adalah true jadi dia
cuma sekali aja Nah jadi teman-teman
harus dicek dulu ya maunya pakainya yang
seperti apa contohnya Saya maunya yang
imediate aja jadi di sini ee Dipanggil
lagi kalau datanya berubah
Oke selanjutnya kita bahas tentang e
watch effect ya nah salah satu yang
biasa dilakukan saat menggunakan watch
adalah menggunakan state sebagai
source-nya ya dan mengudakan immediate
true agar watch-nya itu langsung
mengeksekusi callback function-nya
seperti yang ini jadi kita menggunakan
state-nya adalah product ID dan kita
langsung menggunakan immediate true Jadi
pertama kali langsung dipanggil nah
Biasanya kita lakukan seperti itu Nah
view memiliki shortcut function yaitu
namanya watch effect ya lalu di sini
teman-teman masukkan callback-nya yang
bisa kita gunakan sebagai pengganti hal
yang tadi jadi teman-teman tidak perlu
menyebutkan state-nya apa tidak perlu
menyebutkan immediate true jadi
dua-duanya Sudah otomatis di-handle sama
si watch effect jadi watch effect itu
mirip kayak function yang watch dia
pakai state-nya apa lalu dia pakai media
true Nah jadi teman-teman tidak perlu
pakai ini lagi teman-teman bisa ganti
menggunakan watch effect kalau memang
penginnya seperti tadi Nah function
watch effect ini secara otomatis akan
bersifat immediate-nya True dan juga
akan melakukan track state yang terdapat
dalam callback function-nya Jadi nanti
dia akan deteksi di dalam callback
function ini kita pakai state Apa
contohnya di sini kita pakai state-nya
adalah contohnya eh nanti produk ID
misalnya gitu ya nanti di sini kita
ganti jadi produk ID berarti nanti dia
akan mendeteksi kalau ada perubahan
produk ID nah nah seperti itu
Oke jadi ini adalah watch effect ya jadi
ini lebih ke cara singkatnya kalau
teman-teman pengin melakukan hal tadi ya
jadi dibanding kita pakai watch
menyebutkan si state-nya apa yang mau
kita watch habis itu menambahkan
immediate through teman-teman bisa ganti
lebih cepat menggunakan watch effect
Oke contohnya Ini kita ganti ya jadi
kita gunakan watch effect langsung di
sini jadi di sini saya akan pakainya di
sini adalah produ ID Ti value ya at di
sini ya lebih simpel jadi teman-teman
tidak perlu menambahkan di sini produk
id-nya karena sudah bisa dibaca Oh di
dalam ini dia akan detect produk ID lalu
di sini teman-teman tidak perlu
menambahkan immediate through karena
kalau watch effect Itu otomatis langsung
di awal akan dipanggil Oke kita akan
coba ganti ya jadi ini ini saya tidak
akan hapus ya saya akan komen aja biar
tidak hilang saya akan copy dulu saya
komen Nah jadi seperti ini jadi
teman-teman bisa ganti ya di sini
pakainya watch EF nah seperti ini watch
effect di sini ini kita hapus Berarti
produk id-nya ya Nah ini berarti kita
pakainya yang produc id. value nah
seperti ini ini tidak perlu pakai
imediate lagi karena sudah otomatis
imediate Saya save Nah lihat yang
terjadi ya saya refresh langsung ya nah
jadi saya ubah pun jalan nah jadi
seperti ini ya kalau teman-teman mau e
pakai yang versi di atas itu bisa versi
yang lebih sengkat nya menggunakan watch
effect oke yang terakhir kita bahas
tentang Clean
Up pada beberapa kasus mungkin kita
ingin melakukan proses Clean Up sebelum
proses Trigger ulang callback function
di watch selanjutnya jadi contohnya
teman-teman pengin melakukan apapun itu
contohnya menghapus data kah atau apapun
itu sebelum
eh watch callback selanjutnya itu
dipanggil Nah kita bisa melakukan yang
namanya Clean Up Nah untuk melakukan ini
di dalam back function watch kita bisa
menggunakan on Watcher Clean Up J
teman-teman nanti tambahkan on Watcher
Clean Up nah tapi untuk onwer Clean Up
tidak mendukung asing Nah jadi ini yang
agak ribetnya Sebenarnya ya jadi dia
tidak mendukung asinkronus sehingga kita
harus meregistrasikan sebelum kita
menggunakan uit ya jika menggunakan
asing function Nah kita bisa lihat di
sini onwer Clean Up jadi simpelnya
adalah contohnya Ketika teman-teman
pakai watch Kalau teman-teman pengin
Saya mau manggil ini gitu ya jadi
teman-teman tinggal tambahkan onwer
Clean Up Nah di sini function
callback-nya apa Nah jadi seperti itu
Nah Tapi sayangnya ini tidak jalan di
asinkronus Jadi teman-teman kalau kode
di sini adalah asinkronus teman-teman
harus tambahkan ini sebelum kode
asinkronusnya dipanggil Nah kita akan
coba lihat
contohnya jadi di sini karena kode di
sini saya pakainya asinkcronus jadi
onwer clean up-nya harus saya tambahkan
sebelum Saya manggil wiight
jadi itu harus yang harus teman-teman
lakukan kecuali ini kodenya di dalamnya
bukan asing ya Nah contohnya teman-teman
pakainya promise Nah itu bisa tuh nah
tapi kalau misalnya teman-teman pakainya
e asing di sini ya teman-teman harus
tambahkan onwer clean up itu sebelum
memanggil awt ya Nah kita akan coba
tambahkan jadi nanti ketika pergantian
eh state ya Nah nanti akan dipanggil
clean up-nya terlebih dahulu sebelum
dipanggil selanjutnya Oke kita akan coba
nih Oke jadi di sini misalnya nya saya
akan
tambahkan on Watcher Clean Up ya Nah di
sini saya akan tambahkan Eh callback
function-nya misalnya
consol.log Clean Up nah misalnya seperti
ini Oke saya akan refresh teman-teman
lihat walaupun ini dipanggil ya tapi
yang onwer clean up-nya ini belum
dipanggil
ya Nah terus kapan dipanggilnya
dipanggilnya adalah kalau watch
selanjutnya itu dipanggil jadi kalau
saya ubah ke yang kedua baru nanti dia
dipanggil dulu clean up-nya ya kalau
kita lihat nah lihat dia dipanggil dulu
clean up-nya baru dipanggil yang
callback watch yang keduanya nah sampai
sini clean up-nya belum dipanggil juga
nah itu dipanggil kalau saya ubah lagi
kalau saya ubah lagi berarti di akhir
dipanggil dulu clean up-nya baru
di call backack lagi nah seperti itu
jadi bukan berarti dipanggil
callback-nya langsung dipanggil clean
up-nya enggak jadi ini nunggu dulu
sampai state-nya berubah jadi cocok cok
banget nih contohnya teman-teman di sini
akan connect ke websocket misalnya gitu
ya Nah nanti sebelum berpindah contohnya
berpindah webscket Nah teman-teman bisa
disconnect dulu websocketnya Nah di sini
nah jadi teman-teman bisa lakukan hal
itu jadi ini memang e untuk proses Clean
Up sebelum proses eh callback watch
selanjutnya jadi ini adalah eh watch
function ya Jadi teman-teman bisa
explorasi ya Kalau teman-teman pengin
mendeteksi perubahan state teman-teman
mau melakuin apapun itu teman-teman
tinggal bikin watch function seperti
ini sekarang kita bahas tentang template
reference
ya view sendiri itu sudah memiliki fitur
untuk melakukan input binding
menggunakan directive V model nah tapi
pada keadaan tertentu mungkin kita masih
butuh mengakses langsung elemen di dalam
dom-nya Nah kita bisa saja menggunakan
domome api ya yang biasa kita lakukan ya
Seperti contohnya menggunakan get elemen
by ID misalnya nah tapi view sendiri
memberi cara yang lebih mudah
menggunakan reference nah dalam elemen
kita bisa tambahkan atribut yang namanya
reference yang bisa digunakan untuk
melakukan binding dari elemen yang ada
di dalam eh html-nya atau template-nya
ke variabel di javascript nah caranya
kita perlu menggunakan use template
reference ya untuk membuat variabelnya
Nah jadi kita bisa lakukan seperti ini
jadi kita bisa lihat di sini ya Jadi ini
ada use template reference jadi
simpelnya nanti teman-teman contohnya di
sini bikin sebuah variabel namanya
contohnya input reference lalu kita
bilang use template reference namanya
adalah input Nah nanti di sini misalnya
kita gunakan input reference-nya dia ke
input jadi ini sama dengan ini secara
otomatis ini ya variabel ini ini adalah
representasi dari elemen ini nah jadi
teman-teman tidak perlu lagi gunakan get
documen by id misalnya jadi kita enggak
perlu nambahin id di sini jadi enggak
perlu jadi kita bisa lakukan seperti ini
jadi melakukan binding elemen ini itu
adalah variabel ini nah jadi teman-teman
mau ini contohnya variabel ini mau
teman-teman ambil value-nya mau
modifikasi atributnya menggunakan
javascrip itu bebas jadi input ini itu
sama dengan yang ini karena ini kita
gunakan reference-nya adalah input ya
dan sama seperti ini Jadi ini sama
seperti ini ya ini input dan ini juga
input
Oke kita akan coba ya Jadi kita akan
coba membuat halaman notes management
Nah kita akan bikin halamannya dulu
namanya notde html lalu kita
registrasikan n kita bikin komponennya
adalah notde kita akan coba
langsung Oke kita akan buat dulu ya di
dalam Fed config-nya di sini saya akan
bikin namanya adalah
notde ini note oke lalu kita akan copy
paste yang Hello menjadi Note
ini kita ganti menjadi note ya Oke
selanjutnya ya Nah kita akan copy yang
Hello menjadi note ya di sini nah kita
akan ganti Hello view menjadi
note Oke selanjutnya berarti kita
tinggal bikin di sini elementen not
Oke selesai
Oke nextnya kita akan bikin komponennya
kurang lebih seperti ini jadi di sini
kita punya input e ada buat notde ya Nah
di sini ada Div ada input di sini ya ini
adalah tulis note di sini nanti Nah di
sini kita akan binding model ya ke notde
di sini jadi nanti kita binding ke notde
ini nah tapi saya juga pengen dapetin si
input ini jadi nanti kita akan e
reference kan ke note input jadi di sini
kita bikin variabel namanya note input
misalnya nah use template reference itu
note input jadi kita ambil ya jadi
variabel ini diambil dari elemen yang
punya reference-nya adalah not input Nah
jadi simpelnya kayak gitu Nah
selanjutnya misalnya kita bikin di sini
notes ya ini adalah reaktif Aray kosong
nah lalu di sini saat diklik contohnya
tombolnya kita akan tambahkan ke add
note jadi di sini add note-nya itu
simpelnya Di notes-nya kita push ya kita
masukkan datanya lalu notde-nya Nah kita
kosongkan lagi nah lalu misalnya di sini
yang note input ini kan representasi
dari elemen ini ya nah saya ingin
dapetin value-nya jadi ini secara
default eh ini itu adalah ee ini ya
Ee representasi dari elemennya lalu kita
tinggal lakukan ee contohnya ee ambil
atau Panggil yang fokusnya misalnya
seperti itu Oke kita akan coba sekarang
ya
Oke kita akan buka dulu di sini berarti
note.tik html nah seperti ini ya ini
masih kosong berarti ya Oke kita akan
coba di sini kita akan ee bikin notes
dulu ya sama dengan eh reaktif ini array
kosong nanti kita akan simpan semua
notes-nya di sana Lalu kita bikin note
sama dengan eh reference ini ya string
kosong dulu ini adalah notde yang nanti
di inputnya lalu kita akan bikin notde
input
ya Nah ini kita ambil dari use template
reference nanti namanya adalah notde
input Nah nanti di elemen Kita akan
ambil yang note input oke selanjutnya di
sini berarti kita akan bikin contohnya
H1 e buat Note
Oke selanjutnya kita bikin Div lalu kita
bikin input di sini contohnya ya Nah di
sini eh modelnya kita akan binding
dengan yang not Nah jadi perubahan di
sini akan impact langsung ke note lalu
di sini kita akan tambahkan type-nya
contohnya text lalu e place order
misalnya tulis not di sini oke selesai
Nah kita tambahkan kan button misalnya
ya di sini tambah note Nah kita akan eh
ketika diklik misalnya saya mau panggil
add note Nah kita akan bikin di
sini
function add note Oke jadi di sini isi
function-nya eh notes ya kita push data
notde ya Nah kita ambil value-nya nah
Lalu setelah itu not titik value-nya
kita kosongkan lagi ya nah selesai Nah
selanjutnya di bawah sini saya akan
Tampilkan H1 misalnya daftar note ya
Jadi kita gunakan Ul contohnya Le lalu
kita akan gunakan for ini adalah not in
notes misalnya nah saya akan Tampilkan
not-nya Oke saya akan coba tambahkan di
sini contohnya e s not-nya Tambah Nah
dia masuk di sini ya Nah ini jadi kosong
lagi nah lalu tambah 2 Saya klik nah
seperti ini nah misal saja setelah saya
klik Saya pengin Fokusnya ke sini lagi
nih jadi biar saya bisa langsung ketik
lagi kalau ini kan Ketika saya e
tambahkan fokusnya enggak ke mana-mana
ya jadi saya enggak bisa langsung ngetik
nah saya pengin Fokusnya ke sini nah
jadi kita bisa lakukan setelah misalnya
eh di sini inputnya kita tambahkan
reference contohnya namanya not input
nah seperti ini Jadi ini kita bisa ambil
menggunakan use template reference jadi
kita ambil di template ya yang
reference-nya adalah note input jadi ini
adalah representasi dari elemen ini jadi
teman teman-teman bisa langsung gunakan
note input titik misalnya E fokus
misalnya seperti ini ya Nah kita akan
coba misalnya saya akan tambahkan E
chcho saya tambah Oh ya Sorry error ya
eh sori ini harusnya reaktif ya Jadi
kita ambil value-nya dulu nah seperti
ini baru yang fokus Oke saya refresh
ulang Echo misalnya saya tambah Nah
Lihat dia langsung Fokusnya ke sini Jadi
kalau saya ketikkan Tambah Nah Lihat
fokusnya baik lagi ke sini karena di
sini kita note input-nya kita ambil
value-nya lalu kita lakukan fokus nah
seperti ini Jadi saya tambahkan Nah
lihat dia fokus terus ya nah jadi
kadang-kadang kita memang butuh misalnya
seperti itu Jadi kita butuh ngambil
elemennya jadi simpelnya Di elemen yang
kita butuh ambil teman-teman tinggal
tambahkan reference nanti di sini
teman-teman tinggal gunakan template
reference lalu gunakan dengan nama
reference yang sama Nah jadi ini adalah
Eh ini ya template reference
Oke sekarang kita bahas reference dalam
for Kita juga bisa menambahkan reference
pada elemen yang menggunakan directive
for nah tapi hasil dari elemen
bending-nya itu adalah Aray karena kan
bisa lebih dari satu kalau kita
menggunakan for Nah jadi jadi kita bisa
lihat contohnya di sini ya Nah di sini
misalnya ya Nah di sini Ul Li nah Li di
sini Saya misalnya mau tambahkan
reference notes list nah problemnya
adalah notes list ini itu kan berarti
bisa lebih dari satu ya kalau saya
tambahkan Jadi intinya itu bisa 0 1 2
dan seterusnya Nah karena dia bisa
banyak Nah ini ya teman-teman juga bisa
lakukan seperti itu jadi di sini
contohnya reference-nya notes list ya
kalau di sini saya tambahkan notes list
ya di sini adalah use template reference
notes list juga jadi kita ngambil di
sini nah lalu karena ini adalah Aray ya
jadi di sini teman-teman tinggal cek
contohnya kalau misalnya not listnya itu
ada kan defaultnya kalau belum ada
apa-apa berarti dia kosong ya
benar-benar kosong ya datanya Nah kalau
misalnya ada ya teman-teman contohnya di
sini tinggal ambil jadi valueya itu
sudah seperti Aray biasanya Nah jadi
teman-teman mau manipulasi atau mau
ambil elemennya dan sebagainya Itu
terserah teman-teman Jadi intinya yang
not list ini ini isinya adalah Aray
karena lebih dari satu elemen Oke kita
akan coba
Oke kita akan coba lagi ya ditambahkan
di sini jadi saya akan tambahkan di sini
eh reference-nya adalah note list
misalnya ya seperti ini Oke saya akan
coba tambahkan di sini not list ama use
template reference not list
Oke selesai ya Nah sekarang berarti eh
kita punya nih notis ini saya akan coba
E consol misalnya ya consol log misalnya
not list. value nah kita akan lihat ya
Nah di sini saya akan masukkan contohnya
eh saya akan Refresh dulu ya Nah Lihat
kosong saya akan coba tambahkan Echo
saya tambah Nah lihat dia pertama kali
N0 dulu ya Kenapa N0 karena pertama kali
itu belum ada nah sekarang baru ada jadi
ketika pertama kali saya tambahkan not
list di sini ini belum ada kenapa Loh
kok belum ada kan di sini ada ya karena
ketika kita tambahkan di sini template
di sini tu belum dirender ulang karena
dia belum dirender ulang makanya masih
N0 masih kosong nah kecuali saya
sekarang Tambahkan lagi Ketika saya
tambahkan lagi bukan berarti not listnya
itu ada dua kenapa Karena kan belum
dirender ulang yang sekarang saat ini
itu adanya cuma satu jadi ketika saya
tambahkan itu saat ini cuma ada satu nah
lihat dia cuma ada satu le-nya ya Jadi
ini ada le-nya nih le-nya satu ya 0 no0
tuh maksudnya indeks ke nol ya lalu saya
tambahkan lagi Nah lihat linnya ada du
saya tambahkan lagi linnya ada 3 nah
seperti itu Nah sekarang saya Coba
lakukan perulangan kalau not list-nya
value-nya ada nah saya akan not list
titik value eh for each
misalnya ya Nah ini adalah elemennya
misalnya atau
le-nya seperti ini ya nah saya akan
konsol info yang Li titik teks ktennya
Saya mau ambil ya Oke ini saya coba
Hapus dulu nah saya coba
Echo Tambah Nah ini masih kosong ya Nah
karena baru dirender nah saya coba
tambahkan Kurniawan Nah ini baru eh
muncul yang ekonya nah seperti ini saya
tambahkan kanedi Nah baru muncul yang
Eko Kurniawan nah seperti ini
saya tambahkan lagi
Eh Budi
misalnya nah baru dia muncul Eko
Kurniawan kanedy jadi eh use template
reference itu juga bisa kalau memang dia
lebih dari satu elemen Nah jadi
teman-teman bisa lakukan seperti ini
jadi kalau teman-teman mau ambil Eh
elemennya dan disimpan sebagai variabel
teman-teman tinggal gunakan reference
dan juga di sini gunakan use template
reference
sekarang kita bahas tentang life cycle
Hook setiap komponen diw yang dibuat ya
Dan nanti ditampilkan itu terdapat
tahapan alur hidup yang dilaluinya atau
istilahnya itu adalah life cycle nah dan
kita itu diberi kemudahan untuk
melakukan sesuatu pada setiap tahapan
alur hidupnya nah sehingga ini
mempermudah kita ketika kita ingin
melakukan proses pada tiap alur hidup si
komponennya Nah kita bisa melihat detail
alur hidupnya tuh ada apa aja kita bisa
lihat diagramnya ada di sini ya nah saya
Ee tidak bisa Tampilkan di sini karena
lumayan panjang diagramnya jadi
teman-teman bisa lihat eh langsung di
halaman dokumentasi resminya jadi ini
adalah life cycle dari si
react Oke jadi saat pertama kali kita
buat komponen lalu komponennya itu ingin
ditampilkan ya jadi di sini mulainya ya
Jadi kita pertama kali akan memulai
proses render misalnya nah pertama kali
kalau kita menggunakan composition api
maka dia akan di-set up dulu jadi di-set
up dulu composition api-nya Nah nanti
setelah itu ada tahapan alur hidup yang
namanya before create Jadi sebelum
dibuat Nah nanti composition api-nya itu
akan diganti atau diubah menjadi option
api ini sudah otomatis oleh si view-nya
Nah nanti setelah berubah nanti dia akan
masuk ke alur hidup yang namanya created
dibuat jadi komponennya sudah dibuat Nah
setelah itu nanti dia akan dicek apakah
e komponennya sudah dicompile atau belum
Sama view-nya ya kalau belum maka dia
akan dicompile dulu ya kalau sudah dia
akan lanjut ke sini nah kalau misalnya
sudah ya Jadi kalau belum dicompile dulu
kalau sudah ya langsung lanjut ke sini
maka dia akan masuk ke fase alur
hidupnya namanya before monoun monoun
itu berarti ya sebelum dimasukkan ke e m
itu maksudnya dimasukkan ke dom-nya ya
berarti ini before m Jadi sebelum
dimasukkan ke domnya J ini tahapannya
nah Lalu nanti nanti akan dilakukan
inial render ya entah itu nanti
di-create atau di-insert ke Dom noes-nya
Nah nanti kalau sudah dimasukkan ke Dom
notes-nya artinya sudah dimasukkan ke
Dom artinya sudah tampil gitu ya maka
dia akan masuk ke fase yang namanya
mounted berarti sudah
ditampilkan Nah nanti otomatis dia ada
di fase mounted atau sudah ditampilkan
Nah nanti kan akan ada interaksi
contohnya perubahan state nah ketika ada
perubahan state contohnya di sini ya
ketika data berubah maka di dia akan
masuk ke before update jadi before
update itu adalah sebelum diender ulang
jadi ketika ada perubahan state maka dia
akan masuk ke pase before update nanti
akan dirender dan di-patch ulang Jadi
tergantung dokumen eh sorryi elemen mana
yang berubah maka dia akan dipat dan
dirender ulang Nanti kalau sudah selesai
dipage atau dirender ulangnya maka dia
akan masuk ke alur hidup yang namanya
updated dan terus seperti ini kalau
memang selalu berubah ya Dan setelah
misalnya teman-teman misalnya sudah eh
ganti halaman atau misalnya ee ditutup E
elemennya atau komponennya maka dia akan
masuk ke fase atau tahapan yang
unmounted Nanti sebelum unmounted itu
ada alur hidup yang namanya before
unmounted dan juga unmounted kalau sudah
selesai nah yang yang merah-merah ini ya
yang kotak merah ini ini namanya adalah
Life cycle-nya atau alur hidupnya nah
setiap tahapan alur hidup ini kita bisa
menambahkan aksi jadi contohnya
teman-teman Oh sebelum before create
Saya mau nambahin aksi apa teman-teman
bisa tinggal nanti bikin function-nya
kalau contohnya Oh setelah mounted
teman-teman Mau melakuin apa atau
contohnya before unmount teman-teman mau
ngelakuin apa Nah itu juga bisa kita
lakukan
Oke jadi ini adalah life cycle hooks api
Nah jadi kita kalau misalnya ingin
menambahkan kode Pada tahapan alur hidup
kita bisa menggunakan function yang
disediakan oleh view-nyaya Nah kita bisa
lihat di life cycle api di sini Jadi ini
adalah life cycle hooks-nya ya Jadi ada
banyak sekali jadi simpelnya itu tinggal
teman-teman nanti Panggil on lalu di
sini adalah Life cycle-nya contohnya
mounted ya Ada banyak di sini kalauan
perhatikan Jadi mirip seperti yang tadi
kita Jelaskan onmounted berarti ketika
dimount ya on updated on unmounted
before Mount before update before unmoun
Nah di sini ketika ada error ya dan
lain-lain ini ada banyak ya sebenarnya
detailnya teman-teman bisa baca di sini
detailnya dan caranya itu simpel banget
ya teman-teman lihat di sini
function-nya itu unmounted contohnya di
sini teman-teman tinggal masukkan
callback function yang akan dipanggilnya
Nah jadi simpel banget Contohnya seperti
ini ya Jadi tinggal tambahkan lalu di
sini adalah callback function yang nanti
mau dipanggil ketika alur hidup ini
dieksekusi jadi simpel sekali Oke kita
akan coba misalnya teman-teman silakan
tambahkan contohnya e on before Mount ya
ya onmounted on updated Nah teman-teman
bisa tambahkan seperti ini nanti ini
akan dipanggil terus ketika before Mount
ini setelah Mount ya kalau di sini
setiap diupdate Nah kita akan coba
Oke di dalam notes ini ya Eh komponen
note saya akan tambahkan contohnya on
before e Mount ya J di sini ya simpel
banget sih ya kita tambahkan log aja
console info misalnya on before m
misalnya ya kita Tambahkan lagi di sini
on mounted misalnya ya Nah di sini
on mounted seperti ini jangan lupa ya
diimport di dalam view-nya ini lumayan
panjang juga lalu di sini saya tambahkan
lagi ini adalah on updated saya akan
tambahkan ini adalah on
updated Oke saya akan hapus ulang ya
saya akan Coba refresh ulang semuanya
Saya akan Coba refresh Nah lihat dia
akan manggil on before Mount ya Jadi
sebelum ya Lalu setelah mounted-nya nah
muncul ketika berubah contohnya saya
coba tambahkan Echo Nah lihat dia akan
manggil unupdated karena kebetulan ini
tiap karakter saya ketikkan dia akan
Trigger render ulang ya nah jadi ini
otomatis unmountednya eh sorry
onupdated-nya dipanggil tiga kali jadi
Setiap saya rubah ya Nah dia selalu
dipanggil on updatednya Nah jadi
teman-teman kalau mau menambah sesuatu
ya di alur hidup si komponennya atau
Life cycle-nya teman-teman tinggal
tambahkan aja life cycle hooks ini
Oke sebenarnya di awal-awal ya sampai
sekarang kita sudah belajar membuat
komponen Ya nah tapi mulai materi ini
kita akan coba perdalam lagi tentang
komponen di vuejs ini Oke Jadi
sebelumnya di awal materi kita sudah
bahas tentang komponen ya nah jadi mulai
materi ini kita bahas komponen lebih
dalam lagi dan fitur-fitur apa aja sih
yang ada di komponen itu
oke sebelumnya kita tahu ya tentang
single file component jadi seperti yang
kita sudah tahu view itu membuat
komponen dalam SFC ya atau single file
component dan biasanya dia disimpan
dalam dotview nah dalam file tersebut ya
terdapat kode javascript di bagian
scriptnya lalu kode template-nya ya
html-nya di bagian template dan juga
css-nya di bagian style-nya nah saat
kita membuat komponen biasanya akan
menggunakan formatnya adalah Pascal case
jadi nama komponen itu adalah Pascal
case jadi depannya huruf besar kalau
kita ada dua kata ya depannya selalu
huruf
besar selanjutnya setelah kita membuat
komponen kita kan pasti menggunakan
komponennya Nah untuk menggunakan
komponen cara penggunaannya seperti kita
menggunakan tag HTML biasanya nah
sebelumnya kita selalu memanggil
komponen menggunakan create app ya ya
Nah sebenarnya kita bisa memanggil
komponen di dalam komponen lainnya jadi
kan kalau sebelumnya kita sudah bikin
komponen contohnya notde gitu ya ini kan
kita panggilnya di dalam notde JS ini
Nah kita panggilnya di sini nih Nah bisa
enggak sih di dalam notde ini misalnya
kita bikin komponen lain Jadi kita di
sini manggil komponen yang lainnya nah
sebenarnya itu diperbolehkan Jadi
teman-teman cukup lakukan hal yang sama
kita import misalnya note dari
komponennya Ya seperti ini Nah
teman-teman tinggal nanti bikin di dalam
si template di sini tag-nya ya nah jadi
itu bisa kita lakukan juga
Oke kita akan coba Sudah di kasus juga
ya Jadi sebelumnya kita sudah membuat
halaman counter html untuk menampilkan
komponen counter Nah sekarang kita akan
coba tambahkan komponen namanya adalah
multiple counter Nah nanti di dalamnya
kita akan coba memanggil si komponen
counter Oke jadi kita akan buat namanya
adalah multiple counter ya di sini jadi
saya akan buat view komponen namanya
multiple counter Oke selesai Nah
sekarang ya kita akan Panggil nih ya
counter caranya misalnya di sini di
bagian template misalnya saya akan
tambahkan di sini contohnya counter Echo
lalu di sini saya akan Panggil counter
Nah jadi kita tinggal import counter
from counter selesai jadi kita tinggal
gunakan si counter ini Jadi tinggal
gunakan counter seperti ini jadi seperti
tag HTML biasanya Oke kita akan coba ya
jadi saya di sini bisa langsung ya
counter seperti ini ya nah jadi ini
otomatis diimport seperti ini nah jadi
kita bisa lakukan seperti itu oke
misalnya kalau teman-teman pengin
misalnya ya kita akan coba eh ini ya Eh
Tampilkan ya jadi di dalam halaman
counter JS di sini saya akan ganti yang
tadinya counter jadi multiple counter ya
nah saya akan ganti ini
nah ini nah jadi multiple counter ya nah
jadi kita ganti seperti ini ini kita
coba
buka counter html Nah lihat Muncul ya
sama ya Counter eeko di sini Oh ya di
sini saya e akan Tambahkan lagi
contohnya H1 untuk melihat perbedaannya
counter Echo misalnya seperti ini nah
muncul ya ini counter eo nah ini
kebutuhan counter nah ini saya hapus deh
ya yang namanya ini di dalam counter Nah
ini kan ada name ini saya hapus dulu deh
name-nya Biar tidak bentrok ya Nah di
sini ini counter eo ya nah jadi ini saya
bisa panggil di dalam multiple counter
ya
itu komponen counter jadi teman-teman
boleh tuh di dalam komponen manggil
komponen yang lainnya itu diperbolehkan
jadi enggak harus satu halaman itu satu
komponen enggak harus jadi teman-teman
bisa bikin banyak komponen yang
dipanggil oleh komponen yang lainnya
Oke saat kita memanggil komponen ya yang
memiliki state di dalamnya jadi kan tadi
counter itu ada state-nya ya Nah ini kan
eh komponen counter ya tapi dia ada
state-nya Jadi kalau kita incremen Dia
ada nih
Nah jadi saat dia memiliki state di
dalamnya perlu diketahui bahwa state itu
akan berada di dalam Instance
komponennya Jadi bukan nempel di eh satu
tempat yang global gitu ya jadi kalau
kita pakai berkali-kali dia akan pakai
state yang sama enggak jadi saat kita
panggil si komponennya itu kan jadi
Instance ya jadi saat kita memanggil itu
jadinya Instance Ya anggap aja jadi obek
gitu ya Nah itu state-nya itu akan
nempel di instance-nya atau di objek
komponennya artinya kalau kita manggil
komponennya dua kali dia akan jadi dua
Instance yang berbeda dan state-nya itu
akan berada di masing-masing jadi
artinya ketika kita memanggil komponen
yang sama berkali-kali maka state-nya
akan dibuat di dalam Instance komponen
itu dan dia akan saling terisolasi atau
terpisah satu sama lain dengan Instance
yang lainnya Nah jadi kita tidak perlu
khawatir kalau state-nya akan bentrok
antar komponen
contohnya kita akan Panggil dua kali
Counter di sini kita counter lagi nah
counter ini otomatis dia akan jadi
Instance sendiri counter ini jadi di
Instance sendiri di dalam counter ini
itu kan ada state nah state itu akan
nempelnya di Instance di sini nah
termasuk yang ini dia juga punya state
dan akan nempel di sini Jadi dua
Instance dari komponen ini walaupun dia
komponen yang sama tapi dia dianggapnya
berbeda jadi anggap aja teman-teman
punya kelassas teman-teman bikin dua
objek misalnya variabel a new class
class A variabel B new class A lagi nah
itu sebenarnya kan dua variabel yang
berbeda ya a dan juga B nah ini juga
sama ini Instance yang counter a ini
Instance counter B misalnya jadi state
di dalamnya atau data di dalamnya itu
akan terpisah satu sama lain kita akan
Coba buktikan ya Jadi ini kan ada
counter Nah kita akan coba lagi di sini
saya akan copy paste ini contohnya Budi
misalnya nah lihat counternya berbeda
kalau saya refresh ulang ya dari kosong
saya akan cobain kremen yang Budi nah
lihat
dia naik ini tetap tidak berubah Kenapa
karena state-nya dia nempel di counter
di sini nah ini juga state-nya dia
nempel di counter di sini Jadi ini lihat
dia benar-benar terpisah ya satu sama
lain Nah jadi teman-teman enggak usah
khawatir Ketika nanti teman-teman
Panggil eh elemennya eh sor komponennya
berkali-kali ya di dalam satu eh halaman
itu tidak masalah karena mereka akan
punya state masing-masing jadi tidak
akan saling tertukar
sekarang kita bahas tentang komponen
props
ya komponen itu bisa memiliki properties
nah sehingga saat kita memanggil
komponennya ya itu kita bisa menambahkan
value pada propertinya nah caranya
seperti menggunakan atribut pada elemen
jadi kan ketika teman-teman Misalnya
menggunakan elemen Seperti contohnya eh
Div paragraf dan lain-lain kita kan
banyak atributnya ya contohnya ada ID
clas dan lain-lain nah pertanyaannya
Apakah komponen juga bisa kita tambahkan
atribut seperti itu Nah di dalam
komponen namanya adalah komponen props
ya atau properties Nah itu teman-teman
bisa tambahkan juga nah untuk
menambahkan properties-nya kita bisa
menggunakan function yang namanya define
props jadi kita harus definisikan dulu
kira-kira properties-nya yang ada apa
aja nanti baru bisa dipanggil ya lewat
atribut jadi kita gunakan define props
Nah jadi teman-teman pakai function yang
namanya define define props ya jadi
teman-teman contohnya define props
tipenya adalah e sorryi namanya adalah
Fu Jadi nanti dia akan punya atribut Fu
ketika teman-teman panggil si
komponennya nanti kita bahas secara
detail Ini contohnya ya contohnya di
sini teman-teman define props Nah di
sini teman-teman bilang props-nya adalah
name jadi nanti ketika pemanggilan itu
teman-teman Panggil menggunakan
atributnya adalah name nah ini ketika
diine props teman-teman bisa bisa simpan
di dalam props Nah ini adalah nanti
jadinya objek ketika teman-teman Oke
saya mau ambil yang name teman-teman
tinggal panggil props.k nameame jadi dia
jadinya objek ya Jadi kalau teman-teman
di sini definisikan ada empat misalnya
name contohnya lalu a b c kayak gitu ya
nanti di sini tinggal profs-nya dia ada
profs tik name profs. a dan seterusnya
jadi teman-teman di sini Sebutkan dulu
kira-kira nama-namanya apa saja jadi
simpel sekali kalau teman-teman mau
menambahkan eh properties ya Oke kita
akan coba nih di dalam counter kita akan
Coba ubah jadi di counter di sini saya
akan coba di bagian paling atas di sini
tambahkan e props misalnya sama dengan
define eh props ya Nah seperti ini kalau
di sini saya bilang dia punya nama nah
seperti ini Nah selanjutnya nah di dalam
sini counter saya mau tambahkan nama di
sini jadi di sini eh props tadi ya kita
nama variabelnya lalu name nah selesai
seperti ini Oke Berarti sekarang Ketika
saya memanggil ini ya memanggil si
counter saya bisa menambahkan name nah
caranya Seperti apa caranya adalah
ketika kita Panggil counternya jadi kita
bisa tambahkan atribut name Oh di sini
value-nya apa Nah jadi kita bisa lakukan
seperti itu Oke jadi contohnya yang
multiple counter ya ini berarti saya
tidak perlu masukkan ini ya nah saya
bisa tambahkan name ya contohnya di sini
Echo ini name Ini Budi Saya save Nah
lihat hasilnya Jadi dia masuk ya ke sini
J teman-teman bisa tambahkan juga nah
ini kalau teman-teman oke saya punya
variabel di sini misalnya cons counter 1
ama eo gitu ya nah saya mau pakai di
sini ya teman-teman tinggal pakai
directive binding aja contohnya di sini
saya panggil yang counter 1 seperti ini
ini kalau saya punya counter 2 Misalnya
ini adalah Budi saya mau pakai directive
binding binding tinggal bind name ya
seperti ini tinggal counter 2 ini juga
bisa nah hasilnya sama aja tidak ada
bedanya Nah jadi kalau teman-teman sudah
definisikan props-nya di sini ya Nah
teman-teman bisa Set menggunakan
langsung kayak tadi atribut biasa kayak
elemen atau menggunakan directive
binding untuk ngambil data dari sini
dari javascript itu juga boleh jadi
teman-teman tinggal fleksibel ya tinggal
lakukan seperti itu Jadi ini kalau
teman-teman mau menambah
props Oke kita bahas sekarang tentang
aturan dari props nah saat kita membuat
props Biasanya kita membuat dengan
format yang namanya camel case Nah
kenapa camel case Karena kan dia nanti
akan jadi ini ya E atribut atau variabel
di dalam javascript jadi teman-teman
enggak bisa pakai strip misalnya karena
di javasip itu enggak bisa Ya nah tapi
kalaupun teman-teman pakainya nanti
camel case Tapi saat nanti menambahkan
atribut pada komponen kita menggunakan
kebab eh sorryi ya kebab case Ya seperti
ini ya nah jadi pakainya strip Jadi
kalau teman-teman misalnya punya
props-nya namanya adalah first name atau
juga last name maka saat kita
menggunakan atribut di komponen kita
gunakannya first strip name dan last
strip name Nah kenapa seperti ini ini
sebenarnya karena limitasi dari
javascript ya karena javascript enggak
bisa kita bikin variabel kayak gini Jadi
kita harusnya kayak gini tapi nanti di
atribut pakainya kayak
gini nah saat kita menggunakan atribut
untuk mengubah value props-nya Kita juga
bisa menggunakan directive bind Ya
seperti yang tadi kita demokan jadi sama
seperti atribut biasanya di Dom
elemen Oke kita akan coba misalnya ya di
sini ya saya akan tambahkan satu buah
props baru namanya Initial con jadi ini
sebagai Initial datanya Nah ini saya
akan konversi ke number karena kan kita
biasanya masukinnya dalam bentuk string
misalnya jadi kita akan convonversi ke
number ini props eh kita ambil Initial
con-nya Oke kita akan coba tambahkan
jadi di counter di sini saya akan
tambahkan di sini e baru ya Initial con
Nah jadi ini kita
ambil number kita konversi dari props
Initial con nah seperti ini nah ini
keluarnya nan dulu ya karena memang
belum kita set jadi masih kosong nanti
kita akan coba modifikasi jadi kita ma
modifikasi jadi saat memanggil
counternya kita akan tambahkan Initial
con-nya berapa teman-teman Tinggal
masukkan aja di sini Oke kita akan coba
tambahkan jadi di sini contohnya Initial
con-nya itu misalnya Ini mulainya dari
10 ini iniisal con-nya misalnya mulai
dari 20
Oke kita Refresh dulu nah hasilnya ini
10 dan ini adalah 20 jadi mulainya itu
dari 10 dan ini dari 20 nah jadi
teman-teman juga Bisa tambahkan props ya
yang seperti ini
Oke sekarang kita bahas tentang One Way
data flow nah semua props itu sifatnya
adalah one way data flow maksudnya Apa
maksudnya itu adalah satu arah ya jadi
alirannya satu arah satu arahnya Seperti
apa satu arahnya adalah dari parent ya
Jadi yang memanggilnya ya atau parent
komponennya ke child componennya atau
yang dipanggilnya
artinya ketika props ini berubah ya dari
parentnya secara otomatis dia akan
berubah juga di semua child-nya apalagi
kalau dia yang kita kirim adalah
reactive state maka otomatis ketika
parentnya mengubah datanya maka otomatis
child-nya juga akan ikutan berubah
datanya Nah tapi tidak sebaliknya kalau
kita ubah props-nya di child-nya maka
parent tidak akan berubah datanya karena
dia tidak tahu perubahannya Nah jadi
perlu teman-teman lakukan secara
hati-hati ya Jadi kalau teman-teman
berharap Oke saya pengen eh
properties-nya dikirim dari parent ke
child tapi child-nya bisa ngubah-ngubah
Nah itu mungkin enggak bagus ya hal
seperti itu Nah kalau teman-teman mau ya
teman-teman tambahkan event handler ya
nanti event handler-nya dilakukan di
parents-nya nanti kita akan e bahas juga
nah Oleh karena itu biasanya props itu
memang digunakan sebagai data yang
sifatnya read only ya oleh si child-nya
dan hanya parent yang bisa mengubah data
props-nya nah contohnya misal kita akan
buat komponen baru namanya adalah
counter stateless nah di mana Data
counter akan dilakukan di parent-nya Nah
si e counter statess itu cuma
menampilkan counternya Oke kita akan
coba
buat kita akan buat ya namanya adalah
counter stateless nanti di sana kita
bikin di sini eh counter name ya ini
define prop Saya langsung pakai
destructuring aja biar saya enggak pakai
props titik kontor props titik name gitu
ya jadi di sini saya tinggal langsung
define e props counter dan juga Name
jadi di sini saya langsung tampilkan
counternya namanya apa name e eh value
counternya berapa jadi saya langsung
seperti ini aja Oke saya akan buat di
sini counter stateless ya
Oke kita akan bikin di sini define props
Eh ada counter dan juga ada name-nya nah
ini saya akan bikin langsung pakai
destructuring aja ya
E itu counter dan juga Name nah seperti
ini Oke Nah selanjutnya kita akan Coba
akses di template di sini H1
misalnya
counter name ya lalu di sini counternya
nah
selesai jadi di sini tidak melakukan
modifikasi data counter sama sekali jadi
modifikasinya kita nanti lakukan di
parent-nya
Oke di parent-nya ya Nah di sini saya
akan bikin counter ya dimulai dari no0
lalu saya akan Panggil counter statess
name-nya adalah Joko counternya kita
kirim data counter state yang ini ya ke
sini nah lalu di sini juga kita bikin
counter status namanya Moro Oh di sini
counternya kita akan isi data counter
yang dari sini nah lalu di sini kita
bikin button untuk melakukan counter
plus+ ya untuk melakukan incrementen
counternya Nah nanti Saat saya ubah ya
data counter ini Ketika saya Klik tombol
incrementnya berarti kan state counter
berubah secara otomatis si ini ya Child
component ini yang counter status karena
dua-duanya dia memegang data state
counter maka dia otomatis akan dirender
ulang nah jadi seperti itu Oke kita akan
coba lihat hasilnya
Oke kita akan buka yang multiple counter
dulu ya Nah di sini saya akan tambahkan
counter stateless ya jadi di sini eh
saya akan tambahkan name-nya contohnya
eh Joko ya Lalu ada counternya nah ini
saya akan ambil ya Eh directive binding
dari nanti kita bikin E counter lalu di
sini yang kedua adalah Moro Nah jadi
kita di sini akan bikin eh
cons di sini adalah counter ya Nah itu
sama dengan
ref dimulai dari nol Oke selesai Nah
selanjutnya di sini ya kita akan bikin
button misalnya
increment counter Nah di sini kita akan
eh Buat Add Click ya sama dengan
counter plus plus
Oke selesai Nah di sini ada counter Joko
dan counter Moro dan di sini ada
incremen counternya saya akan coba
incremen ya Nah Lihat yang terjadi
adalah dua-duanya itu dia berubah Nah
kenapa dua-duanya berubah karena dia
memegang data state counter ini nah
sedangkan di parentnya ya di sini di
multiple counter ini saya ubah datanya
jadi secara otomatis si counter status
pun akan dilakukan render ulang karena
dia memegang data si state ini nah jadi
seperti ini kalau teman-teman istilahnya
itu kayak mau sharing state ya Jadi kita
bikinnya di parentnya lalu kita k
kirimkan state-nya ke dalam SI child-nya
jadi ini seperti mirip sharing state
Oke selanjutnya kita bahas tentang props
validation ya Nah ini di akhir contohnya
kita akan coba melakukan validasi nah
sebelumnya pada counter kita lakukan
konversi tipe data dari props-nya
menjadi number contohnya nah hal ini
sebenarnya sangat menyulitkan kalau
harus dilakukan secara manual karena kan
bisa aja tipenya nanti ada yang bullan
dan lain-lain nah komponen itu boleh
menentukan requirement untuk props-nya
seperti tipe datanya apa dan dia wajib
atau opsional atau kita bilang namanya
adalah prop validation nah caranya saat
kita menggunakan define props kita nanti
ubah tadinya kan kita pakai Aray ya Jadi
kita buatnya pakai Aray lihat di sini
ini Aray Nah kita bisa ganti ya menjadi
objek ya Nah nanti objeknya itu itu
berisikan key sebagai nama
properties-nya dan nanti value-nya
berisi objek lagi nah di dalam objeknya
itu kita bisa Tentukan type-nya untuk
tipe datanya required-nya ya untuk wajib
atau tidak lalu default-nya kalau
teman-teman mau memasangkan atau
menentukan default value-nya Jadi kalau
tidak diisi kita pakai default value
misalnya ya Nah teman-teman juga bisa
menambahkan validator function kalau
teman-teman pengin memvalidasi si
datanya Nah teman-teman bisa lihat di
Detailnya ada di sini ya ini adalah prop
validation jadi saat kita bikin
contohnya teman-teman bisa define props
contohnya Ini pakai eh objek jadinya
contohnya di sini properti a teman-teman
kalau Oh saya penginent menentukan ini
aja misalnya tipe datanya contohnya
number teman-teman bisa langsung number
atau Saya mau props dan dia bisa string
bisa number teman-teman bisa pakai array
seperti ini atau pengin Lebih detail
lagi Oh saya penginnya ini Prof C
misalnya lalu kita bikin dalam bentuk
objek type-nya itu string dan dia
requir-nya adalah true jadi wajib Nah
kita bisa lakukan seperti itu atau
contohnya yang prop d type-nya adalah
string atau boleh null requir-nya adalah
true misalnya seperti ini kalau
contohnya Ini properti e type-nya adalah
number default-nya adalah 100 nah atau
di sini properti F typ-nya adalah objek
misalnya ya dan defaultnya ini dalam
bentuk function misalnya ya nah jadi
kita bisa lakukan seperti ini Jadi ini
kalau teman-teman contohnya mau
melakukan validasi juga nah seperti ini
nah contohnya di sini properti G itu
harus antara sukses warning dan Danger
nah jadi kita tinggal returnkan di sini
true atau false ya J ini value-nya ini
prop semuanya kalau teman-teman mau
compare dengan properti yang lain
contohnya jadi ini kalau value-nya
contohnya ada di dalam success warning
Danger kita anggap valid kalau tidak
tidak valid Nah jadi teman-teman bisa
lakukan prop validation seperti ini Oke
kita akan coba ya
nah sebelumnya kita sudah membuat
halaman produk Nah sekarang kita akan
coba pecah halaman produknya menjadi
komponen yang lebih kecil yaitu adalah
produk detail nah komponen produk detail
ini akan kita lakukan validasi untuk
props-nya ya yang diperbolehkan tipe apa
saja Oke kita akan
coba Jadi kita akan buat dulu di sini
namanya
adalah produk detail ya nama komponennya
nah isinya seperti apa kita lihat di
sini jadi di sini di produk detail kita
akan bikin di sini eh produk misalnya ya
kita akan define props nah define
props-nya di sini yang pertama dia ada
id-nya type-nya number required Lalu ada
name-nya type-nya string required kita
validasi dia e tidak boleh kosong
contohnya ya Jadi enggak boleh string
kosong lalu price-nya juga ini type-nya
adalah number required ya dan fas-nya
contohnya lebih dari harus lebih dari
nol lalu di sini kita tampilkan seperti
biasa nah seperti ini nah jadi kita bisa
lakukan seperti itu Oke kita akan coba
Oke jadi di sini kita akan eh
definisikan props-nya dulu ya jadi di
sini saya akan simpan di dalam variabel
produ misalnya eh define props nah
seperti ini Jadi nanti dia ada ID ini eh
type-nya dia harus number ya dan dia
required-nya adalah true nah seperti ini
lu nanti dia ada name ya Nah nanti dia
ada price ya Nah seperti ini nah ini
type-nya dia harus string eh requir-nya
juga
true Nah kita akan tambahkan validator
misalnya ya Nah di sini eh itu harus
return value eh trim misalnya gitu ya
itu lengnya itu tidak sama dengan 0 Jadi
tidak boleh kosong lalu di sini
price-nya contohnya type-nya adalah
number lalu required-nya juga true
misalnya lalu e harus ada Val datornya
misalnya jadi di sini return value-nya
itu harus lebih dari 0 Nah kita bisa
lakukan seperti ini Jadi ini props-nya
Oke kita akan coba tambahkan di
template-nya kita akan copy dari yang
produk aja nah ini yang produk nah ini
saya akan copy Ya saya akan pindahkan ke
produk detail
Oke selesai ini kita enggak perlu lagi
tambahin if di sini Oh ya kita cuma
h1unnya aja nah sampai sini
nah selesai jadi kita sudah tambahkan
produk detail Nah sekarang kita akan
coba tambahkan ke produk elemennya e sor
komponennya Nah jadi di sini kita cukup
ubah ya di bagian bawah yang tadi jadi
kita Panggil produk detail id-nya kita
ambil dari produk ID price-nya kita
ambil dari produk price name-nya kita
ambil dari produ name seperti ini Oke
kita akan coba modifikasi lagi ya Yang
produk jadi ini kita akan hapus ya yang
ini ini kita saya komen aja biar tidak
hilang nah ini kita ganti jadi produk
detail nah seperti ini id-nya berarti
kita ambil ya Ini pakai binding ya Nah
seperti ini kita pakai binding nah ini
kita ambil dari produk titik id ini
produk titik price ini produk tik
name nah selesai kita akan coba buka
lagi produk html Nah lihat hasilnya sama
seperti yang tadi jadi saat kita buka
Nah lihat hasilnya sama ya Jadi tidak
ada perbedaan jadi ini
adalah komponen props ya Jadi kalau
teman-teman mau menambahkan props ya
atau properties atau jadi atribut
seperti ini teman-teman juga bisa
tambahkan ya caranya teman-teman tinggal
gunakan define props atau Tentukan
kira-kira props-nya apa saja
sekarang kita bahas tentang komponen
event
ya Selain props ya Kita juga bisa
menambahkan event handler ke komponen
Sebelumnya kan kita selalu menambahkan
event handler ya ke elemen-elemen ya Nah
kita juga bisa tambahkan event handler
ke komponen nah caranya kita bisa
menggunakan function yang namanya define
emit Jadi kalau sebelumnya kita gunakan
define props kita sekarang kalau
menambahkan event itu pakainya adalah
define emit Nah kita bisa lihat di sini
ya Jadi ini mirip seperti define props
ya Jadi selain define props itu
teman-teman juga bisa gunakan define
emits Nah di sini teman-teman tinggal
Tentukan nanti nama eventnya Apa
contohnya di sini change ini
Delete nah jikalau kita menambahkan
event ke komponen maka kita bisa
menggunakan directive Vion atau ya
menggunakan add ya lalu diikuti dengan
nama eventnya jadi simpel banget jadi
saat teman-teman nanti menggunakan si
komponennya teman-teman tinggal pakai
seperti itu aja
Oke kita akan coba ya E Sekarang kita
akan coba tambahkan event di counter
stateless ya di dalam counter stateless
kita akan tambahkan event dan kita akan
gunakan event tersebut untuk button
misalnya ya Nah kita akan coba Jadi kita
akan coba
modifikasi jadi di sini kita akan define
emit ya namanya adalah klik Nah jadi
nanti ketika kita Panggil komponen
counter statess-nya jadi kita bisa
menambahkan event clikck Nah nanti event
ini ada di sini emit nah caranya gimana
ya caranya kalau teman-teman mau manggil
si event handlernya Nah kita bisa
gunakan yang emage ini nah contohnya di
sini saya tambahkan button ketika diklik
saya akan Panggil emage ini ya l di sini
kita Panggil function-nya ya Jadi emit
ini ini adalah function dan teman-teman
harus tambahkan di di sini ee nama dari
ininya ya nama dari event-nya contohnya
di sini kan kita pakainya klik jadi
teman-teman di sini pakainya klik juga
jadi nanti ketika tombol ini diklik maka
event klik ini akan dipanggil Nah jadi
seperti itu Jadi yang memberikan event
handler-nya itu bisa dari parent
komponennya nah tapi nanti yang
ngetrigger ya Nah itu bisa dari si
komponen ini jadi ketika tombolnya
diklik Nah si parent itu ee ketika
ngirim eh hipen klik saya akan panggil
si kliknya Oke kita akan coba tambahkan
Oke kita akan buka yang counter
stateless Nah di sini di sini ya saya
akan coba tambahkan eh button misalnya
ya Nah di sini
incremen ya saya akan tambahkan name
seperti ini nah ini saya coba buka dulu
yang counter ya Nah di sini sekarang ada
nih ya Ada inkrementen Joko ada inkremen
Moro di sini nih ya Nah ini oh ini biar
ke bawah saya akan coba wrap ini dalam
Div aja
nih Nah jadi ini incremen yang Joko ya
incremen yang Moro nah saya pengin
nambahin aksi di sini tapi saya pengin
aksinya ini di incrementen Joko atau
incrementen Moro itu bisa diberikan oleh
si parentnya Nah jadi saya bisa di sini
contohnya e bikin variabel bebas ya nama
variabelnya contohnya emit itu sama
dengan define emit Nah di sini nanti
namanya contohnya klik jadi nanti si
parentnya itu bisa mengirimkan event ya
dengan nama event-nya adalah klik Nah
nanti event klik ini itu kalau
teman-teman mau panggil itu panggilnya
tinggal emits ya itu tinggal panggil
klik nah seperti ini ini cara manggilnya
nah contohnya Saya mau panggil ketika
tombol ini yang diklik jadi E saya
tambahkan ketika diklik ini panggil aja
yang emit Click ini Oh ya ini pakai
kutip sat nah seperti ini jadi saya mau
panggil yang ini misalnya seperti ini
jadi teman-teman bisa lakukan seperti
itu atau ee teman-teman juga bisa Oke
saya mau panggil function Ini contohnya
eh
button klik gitu ya Dan kita Panggil
emit-nya di sini misalnya jadi yang di
sini ini manggil contohnya button Click
Nah itu juga bisa yang penting pokoknya
nanti teman-teman panggil si emit-nya
Nah di sini parameternya adalah sesuai
dengan ya nama event-nya apa Oke Berarti
sekarang komponen counter status itu
sekarang punya event namanya adalah klik
jadi kita bisa tambahkan Oke sekarang
kita akan coba tambahkan
oke di sini misalnya ya ketika counter
stateless name Joko di sini eh
counternya kita ambil dari counter ini
Nah kita akan tambahkan klik nah ketika
diklik nah saya akan masukkan di sini
langsung ya Eh arrow function contohnya
teman-teman bisa bikin arrow function
atau mau di sini bikin function lagi
silakan ya Nah ini biar cepat aja kita
bisa tambahkan contohnya di sini adalah
arrow function ketika diklik contohnya
event yang klik ini nah saya akan
Panggil counter plus sama 1 Nah kalau
yang ini yang Moro itu counternya Plus =
2 jadi kita bisa tambahkan ini ya Jadi
ini harus sesuai dengan namanya jadi
kalau yang tadi di sini kita namanya
klik ya maka di sini juga harus klik
event-nya Oke kita akan coba
tambahkan jadi di multiple Counter di
sini saya akan coba
tambahkan di sini teman-teman bisa
gunakan V on ya Lau di sini e klik
misalnya seperti ini nah ini saya akan
coba tambahkan counter plus = 1 nah
seperti ini atau ya langsung aja ya klik
gitu ya sama dengan Nah di sini kita
tambahkan counter plus ama 2 Nah kita
bisa lakukan seperti ini nah Berarti
tombol ini saya akan hapus nih ya nah
jadi inkremennya langsung dari dalam
komponennya
Oke jadi saya coba ya incremen yang Joko
ini kan counter plus 1 ya Nah lihat dia
satu nah tapi yang increment Moro ini
kalau saya klik nah dia naiknya du2 nah
seperti
itu jadi teman-teman juga bisa
menambahkan event ke dalam SI komponen
Caranya teman-teman tinggal gunakan
define
emit Oke selanjutnya kita bahas tentang
event parameter Nah kita tahu ya saat
kita menggunakan event kita juga kan
bisa menambahkan parameter nah saat kita
memanggil event ya Kita juga bisa
menambahkan parameter Caranya tinggal
tambahkan ke parameter kedua dan
seterusnya jadi kalau teman-teman mau
menambahkan lebih dari satu parameter ya
teman-teman tinggal tambahkan parameter
kedua ketiga dan seterusnya nah misalnya
data nilai inkremennya akan kita kirim
via props ya Nah lalu eh sori yang
dikirim via props lalu value-nya
tersebut kita akan kirim ke event-nya
jadi misalnya yang di dalam counter
statusnya ya contohnya di sini ketika
diklik misalnya ya kita akan emit ya
kita Panggil yang klik lalu saya akan
kirimkan nilai inkremennya berapa jadi
Apakah inkremennya 1 2 atau 3 dan
seterusnya Nah jadi di sini saya akan
tambahkan ya berarti di sini saya akan
Tambahkan lagi incremen dan dia nilainya
harus number misalnya seperti ini nah
jadi nanti kita kirimkan lagi jadi nanti
di event handler-nya ya e yang
dikirimkan oleh si parent-nya itu harus
ditambahkan satu parameter isinya adalah
incremen Oke kita akan coba tambahkan
ini dulu
Oke kita akan modifikasi berarti counter
stateless-nya ini kita akan modifikasi
ya biar bisa divalidasi nah jadi kita
tambahkan yang
eh counter itu tipenya adalah number
lalu e name tipenya adalah string lalu
incrementen kita akan tambahkan ini
number ya jadi ini kenaikannya berapa
seperti itu ya Nah jadi ketika saya klik
itu kan dipanggil button Click ya Nah di
button clikck ini saya akan kirimkan
kenaikannya yaitu inkremen ah sorryi
kita lupa di sini tambahkan incremen Nah
jadi saya akan kirim kenaikannya
incremen Nah seperti itu jadi nanti biar
harapannya adalah ee biar tahu ya nanti
ketika kita mau naikin incremennya
berapa sih Nah kita akan kirimkan emit
klik
increment jadi nanti ya si parentnya itu
misalnya ketika dia tahu ya di sini
ketika dia panggil counter status kita
akan bilang ini inkremennya adalah 1 ya
Dan ini contohnya inkremennya adalah 2
Nah nanti ketika diklik saya akan
Panggil function increment berarti
function increment ini harus ada satu
parameter baru namanya adalah value
incrementennya contohnya di sini J di
sini saya tinggal counter titik value
plus sama dengan si value ini nah value
ini nanti dikirim dari si incremen di
sini incremen di sini kebetulan kita
ambilnya dari props ya nah jadi nanti
otomatis yang ini akan inkremennya satu
yang ini akan inkremennya dua Nah jadi
teman-teman kalau mau tambahkan
parameter teman-teman tinggal tambahkan
parameter di sini ya ketika emit klik
parameter pertama kedua ketiga dan
seterusnya teman-teman tinggal masukkan
aja Oke kita akan
coba tambahkan di sini ya Jadi kita
sudah tahu nih sudah ada
baru increment jadi di
sini saya akan hapus dulu ini saya akan
bikin function baru di sini function
incrementen nah ini value incrementennya
berapa gitu ya jadi tinggal e counter
value plus sama dengan value nah selesai
jadi yang ini ya ini sor ini berarti
tinggal panggil
incremen ini juga
Panggil inren nah tapi saya DII tent
buan dulu ya inkremennya contohnya yang
ini satu ya
Ee inkremennya yang ini adalah du nah
selesai kita akan coba sekarang saya
coba yang ini nah ini naiknya satu dan
ini ini naiknya
dua Nah jadi seperti ini ya kalau
teman-teman pengin menambahkan event
handler ya ke dalam
komponen sekarang kita bahas tentang
komponen
model sebelumnya kita sudah belajar
tentang input binding ya menggunakan
directive model nah hal ini juga bisa
kita lakukan di komponen Nah kita bisa
mengimplementasikan binding komponen ya
dengan data menggunakan function yang
namanya define model Nah jadi ini mirip
seperti sebelumnya ya Jadi untuk props
itu define props untuk event itu define
Eh emits kalau untuk model itu adalah
define model jadi kita bisa lakukan
menggunakan function yang namanya define
model nah caranya simpel ketika
teman-teman define model gitu ya nanti
dia akan jadi objek model nah
teman-teman juga nanti bisa Tentukan ya
type-nya apa untuk data model ini nanti
kita bahas lebih
lanjutnya Nah sekarang kita akan coba
modifikasi untuk halaman kontak html-nya
ya Nah kita akan coba buat form untuk
kontak ke dalam komponen baru yaitu
adalah kontak form Nah selanjutnya kita
akan bikin model ke dalam SI kontak
formnya nah jadi kita akan buat dulu ya
kontak form ya jadi di sini kita akan
buat namanya
adalah kontak form ya Nah selanjutnya
kita akan coba Bikin modelnya
Oke jadi simpel sekali untuk bikin model
kita cukup bikin model sama dengan
define model Berarti sekarang kalau udah
seperti ini berarti dia punya model
modelnya apa modelnya bebas teman-teman
bisa Tentukan ya kalau teman-teman mau
contohnya di sini Saya maunya bentuknya
objek gitu ya contohnya jadi di sini
kita bilang model contohnya ya Nah di
sini otomatis nanti ketika kita Set data
model ya ke dalam SI Eh kontak form
otomatis data modelnya ada di sini jadi
teman-teman bisa ambil contohnya Saya
mau ee ambil lagi data model ini Saya
mau masukkan ke dalam model lagi si
name-nya contohnya ke sini nah saya mau
ambil lagi yang emailnya ke sini
contohnya yang EE edge-nya ke sini dan
lain-lain jadi ini yang sama ya nanti
kita akan copy
Oke di kontak misalnya yang ini ya kita
akan coba copy semua yang form-nya saya
akan coba eh saya Cut aja ya saya potong
saya pindahkan ke template di sini nah
selesai Nah di sini kita akan bikin
model sama dengan define model nah
selesai Berarti model nanti kita
pakainya ini saya akan ganti semua
kontak menjadi model di sini
oke selesai Berarti kita bisa lakukan
seperti ini Jadi ini sudah selesai ya
Nah nextnya kita akan coba tambahkan ke
sini nah menambahkannya jadi simpel
sekali ya Jadi kalau kita lihat di sini
jadi simpel banget teman-teman cukup
Panggil contohnya di sini kontak form ya
lalu V model sama dengan kontak jadi
otomatis ketika kita define model
itu dapatnya adalah data kontak yang
kita kirim di sini kebetulan data kontak
ini adalah data ini kontak yang reaktif
yang di sini Oke kita akan coba
tambahkan jadi di sini
eh kontak form ya kontak form ya ini
modelnya Ya saya akan eh set modelnya
itu dari kontak ya Nah seperti ini Oke
kita akan coba
ya kontak harusnya hasilnya tetap sama
contohnya chcho Nah lihat ya ech atest
Jadi tidak ada perubahan Ya seperti
ini Nah Lihat sudah bisa jadi ini kalau
teman-teman mau menambahkan model itu
juga bisa
ya Oke selanjutnya kita bahas tentang
model option-nya nah saat kita membuat
model ya menggunakan define model kita
bisa menambahkan option untuk data
modelnya Nah kita bisa gunakan yang
pertama Ya option-nya adalah required
itu Bulian ini untuk menentukan apakah
wajib atau tidak data modelnya nah lalu
kita tambahkan type untuk menentukan
jenis tipe datanya dan kita bisa
tambahkan default ya untuk menentukan
default value value-nya kalau ternyata
modelnya tidak diisi Nah jadi
teman-teman bisa Tentukan tiga atribut
ini Oke kita akan bikin contohnya di
sini ya jadi di sini ee model contohnya
ya Yang sebelumnya kontak form define
model requir-nya saya bilang true
berarti dia wajib lalu di sini type-nya
adalah objek misalnya ya Nah kalau tidak
diisi Saya mau pakai default-nya yang
ini Nah teman-teman bisa lakukan seperti
itu Oke kita akan coba
nih jadi kita tinggal modifikasi aja
yang kontak form di sini define model
contohnya di sini eh type-nya Misalnya
ini kan objek ya kebetulan nah lalu di
sini Sebenarnya enggak harus objek ya
kalau teman-teman punya kelas misalnya
teman-teman juga bisa di situ e sebagai
kelasnya misalnya gitu ya teman-teman
juga bisa masukkan lalu di sini
requirnya misalnya saya bilang true nah
kalau teman-teman mau kasih defaultnya
silakan ya kalau teman-teman mau kasih
defaultnya e misalnya di sini id-nya
kosong dan lain-lain ya teman-teman
tinggal masukkan aja kalau teman-teman
memang mau ngasih defaultnya jadi ini
seb sebagai tanda aja ya kalau
teman-teman mau mana yang requir atau
tidak Nah nanti harusnya kalau misalnya
teman-teman tidak memasukkan contohnya
ya Itu kan tadi required ya Nah ini akan
error lihat seperti ini ya Nah kita bisa
inspect elemen e kita lihat
log-nya ya Nah ini Ya error ya missing
required prop jadi wajib nih kita tidak
memasukkan Nah jadi di sini harus
teman-teman model ya tambahkan yang
kontak Nah saya refresh ulang nah dia
tidak ada errornya atau warning-nya lagi
Nah jadi nanti kalau misalnya
teman-teman tidak masukkan dia ada
warning ya kalau ini adalah requir atau
wajib
Oke sekarang kita bahas tentang model
argumen nah saat kita membuat model kita
bisa menambahkan argumen pada model
ketika kita melakukan define model jadi
define model di sini ada argumennya lalu
koma option-nya Nah teman-teman bisa
langsung option aja tapi sebenarnya bisa
teman-teman tambahkan argumen Nah dengan
menggunakan argumen kita bisa membuat
model lebih dari satu untuk sebuah
komponen asalkan nama argumennya nanti
berbeda jadi kan pertanyaannya loh
Apakah cuma bisa satu model aja gimana
saya kalau pengin dua model atau tiga
model misalnya datanya Nah teman-teman
bisa tambahkan argumen ya Nah contohnya
kita akan coba buat komponen yang
namanya kontak list Ya nah tapi kita
tidak akan menggunakan satu model
melainkan nanti tiap field-nya gitu ya
Ee di dalam kontak kita akan jadikan
sebagai model argumen ini contoh aja ya
walaupun kenyataannya mungkin ya enggak
ideal Ya seperti ini tapi ini contoh aja
Oke kita akan bikin namanya adalah kakct
list ya Nah kita akan e set up eah kita
pertama define model namanya adalah name
ya Jadi ini adalah argumennya Oh di sini
tipenya string Lalu ada email as dan
lain-lain jadi ini sama seperti yang
tadi Kalau yang tadi kan dibikin dalam
satu ya Nah tapi dia bentuknya objek
tapi kalau sekarang kita penginnya
bentuknya persatu-satu aja gitu ya tapi
dia beda-beda tipenya dan dia punya nama
argumen ini
Oke kita akan coba Jadi yang di kontak
di sini di bagian paling bawah ini gitu
ya kita akan coba pindahkan ke dalam
kontak Eh list ya di sini
Oke kita akan pindahkan di sini saya
akan Cut Ya saya akan pindahkan ke
kontak list di sini nah saya akan bikin
ee Sor Sorry cons name ya sama dengan
define model nah ini name ya nah saya
akan tambahkan type-nya adalah string
Oke name habis itu email misalnya
ya setelah itu eh Edge
ede Ini tipenya
number Lalu ada type ya
ini type juga ini tipenya string juga
Lalu
ada complain ini komain Ini tipenya
Bulian Lalu ada eh message ya Ini
namanya message dan tipenya string juga
Oke jadi di sini kita langsung panggil
aja ini name Ini email ini ede ini type
ini complain ini message nah seperti ini
nih Nah teman-teman juga bisa bikin
model seperti
ini Nah selanjutnya karena tadi saya
bilang ini adalah argumen ya Jadi nanti
ketika teman-teman Panggil menggunakan
directive model itu teman-teman juga
harus
tambahkan directive argumennya J contoh
di sini V model.2 di sini nama
argumennya contohnya tadi nama names ya
Ada email ada Edge type complain dan
lain-lain Nah jadi ini teman-teman juga
bisa multi ee model ya Modelnya bisa
lebih dari satu tapi teman-teman gunakan
pembedaannya adalah menggunakan argumen
Nah jadi teman-teman lakukan seperti ini
walaupun ini sebenarnya enggak ideal ya
mungkin ini sebenarnya kita bisa bikin
dalam satu model aja kalau banyak
seperti ini sebenarnya mungkin ya udah
kita pindahin ke props aja sebenarnya
Tapi ini untuk belajar aja
oke di kontak berarti kita akan E
modifikasi di sini kita tambahkan kontak
list ya ya Nah di sini berarti V model
ya Nah jadi di sini ada name ya kita
ambil dari kontak titik name ya seperti
ini saya akan copy op Sorry
eh name email Edge type complain dan
message Nah jadi di sini eh kita
tambahkan semuanya ya Nah ini lumayan PR
juga kita harus satu-satu di sini apa ya
email email eh
lalu di sini
type
complain message ya Dan ini juga sama
message
complain type
ede email nah selesai Oh sepertinya ada
yang error
ya kita cek ada eror bagian
mana saya Cut dulu coba
Oh sorry belum di-refresh saja ya Oke
kita coba lagi Echo Ya udah ya email
ede ini kita masukkan dan semuanya sudah
berhasil Nah jadi ini kalau teman-teman
pengin modelnya bisa lebih dari satu ya
Jadi teman-teman tinggal tambahkan
argumen di modelnya
Oke selanjutnya ada yang namanya model
getter dan juga setter jadi di model
option itu memiliki yang namanya getter
dan setter dalam key ya itu key-nya itu
bisa menggunakan get dan juga set Nah
dengan menggunakan getter dan setter ini
kita bisa melakukan logic sebelum
datanya diambil atau di getternya atau
sebelum datanya diubah atau di setternya
nah misalnya kita ingin di kontak form
data emailnya harus selalu ercase jadi
ketika data kontak diambil kita akan
ubah dulu emailnya menjadi upper case
misalnya ya Nah kita akan coba
nih jadi di sini di kontak form ya di
define model kita bisa tambahkan get ya
Nah di sini get ini kan value yang
dikirimnya ya di modelnya ya Nah nanti
di sini kita akan cek value emailnya
kita akan ganti jadi value email to
uppercase lalu kita returnkan si
value-nya jadi setiap kali Diget
modelnya itu kita pengin upercas kan
terus ya si email-nya jadi artinya Apa
artinya nanti ketika kita mengetikkan
emailnya walaupun huruf kecil semua maka
dia akan otomatis diubah menjadi
uppercase ketika Diget datanya Nah kita
akan coba nih ya jadi di dalam kontak
form di sini Nah di sini saya akan
tambahkan misalnya ya eh get ya Nah di
sini saya akan tambahkan dia sebagai eh
value di sini ya Nah di sini saya akan
coba returnkan value aslinya Ya tapi
saya modifikasi dulu value titik email
contohnya sama dengan value email titik
to upper case nah misalnya seperti ini
nah yang terjadi adalah lihat dia
otomatis upper case saya akan Refresh
dulu ya nah saya akan coba mengetikan
pakai huruf kecil semua
echo@test.com lihat yang terjadi adalah
dia jadi ercase padahal saya tidak
menggunakan atau mengetik menggunakan
uppercase jadi saya huruf kecil semua
tapi dia jadinya case Nah jadi ini
dimodifikasi ketika Diget datanya dia
selalu di upper casase terlebih dahulu
Nah jadi teman-teman kalau ini kan pass
g-nya kalau teman-teman Oh saya enggak
mau pass set-nya aja teman-teman tinggal
bikin yang pass set-nya nah seperti itu
oke yang terakhir ya kita tahu ya di
dalam directive itu ada directif-nya ada
argumennya dan yang terakhir ada
modifier-nya model itu juga bisa
memiliki modifier
jadi seperti yang kita tahu bahwa
modifier ditambahkan di belakang ya
diikuti dengan titik dulu titik Lalu
diikuti dengan nama modifiernya Nah
untuk mendapatkan modifier yang
digunakan kita bisa melakukan array
destructuring ketika membuat define
modelnya misalnya ya kita bikin contoh
seperti ini cons name koma modifiers-nya
jadi kita otomatis nanti data
modifiersnya itu akan dikembalikan di
sini ya Nah variabel modifers akan an
objek dengan key berupa nama modifi yang
digunakan Nah jadi model modifier itu
sangat cocok dikombinasikan dengan
getter dan juga setter Sebenarnya ya Nah
sekarang kita akan coba tambahkan
modifier di Kak list misalnya Oke ini
contohnya jadi untuk name contohnya Saya
akan ambil
modifiers-nya jadi kita bisa gunakan
seperti ini define model name Nah kita
ambil name modifiers-nya J nanti ketika
nanti eh si user itu memanggil si
komponen kakct list lalu dia tambahkan
model plus modifier-nya maka semua key
dari si modifier ada di sini contohnya
di sini name modifier nah lalu di sini
saya cek nih ketika get kalau di name
modifier itu ada atribut upper case nah
saya akan upper case kan si value-nya
Kalau tidak ada maka saya tidak akan
upupper cas kan Nah Contohnya seperti
ini Jadi ini cocok banget dikombinasikan
Nah jadi fleksibel ya Ketika saya mau
nambahin upper case saya tinggal
tambahin modifier erce kalau saya gak
mau ya gak usah nah kita akan
coba Jadi dalam Kak list diame di sini
ya jadi di sini simpelnya saya Tinggal
ubah jadi destruct sharing contohnya di
sini name modifiers ya Nah seperti ini
jadi di sini saya tambahkan get ya E di
sini value misalnya Saya cek dulu nih
ketika name modifiers itu ada upper case
nanti ya Nah kalau tidak ada saya
returnkan value kalau ada saya returnkan
value to uppercease nah selesai nah ini
kalau saya refresh tidak ada perubahan
ya Nah name-nya seperti ini kenapa
karena tidak diupercase- kan nah tapi
apa yang terjadi kalau di dalam kontak
di sini ya di model c name-nya
belakangnya saya tambahkan modifier
titik up per case nah seperti ini yang
terjadi saya Coba refresh
saya Coba ketikkan
eeko Kurniawan Nah lihat di sini dia
berubah menjadi case jadi walaupun di
sini Saya ketiknya kecil tapi ketika
ditampilkan di preview ya di sini itu
saya nambahin upper Case di sini
modifier-nya dan kebetulan di sini ya
itu dicek kalau dia upper case ya
modifiers-nya maka saya akan jadikan
upper casase Nah jadi teman-teman juga
bisa lakukan seperti itu Jadi ini sangat
cocok ya dikombinasikan E modifier itu
dengan contohnya getter method seperti
ini nah jadi ini adalah komponen model
jadi kalau teman-teman mau bikin model
di komponen itu juga teman-teman bisa
lakukan sekarang kita bahas tentang
foldth
attributes foldthough attributes itu
merupakan atribut atau evenent listener
itu yang Diteruskan oleh komponen Nah
Tapi tidak secara eksplisit
dideklarasikan menggunakan props ya atau
e teman-teman deklarasikan menggunakan
define props atau event yang menggunakan
define emits contohnya misalnya ada
atribut yang namanya class ada style ada
ID gitu ya Nah itu kalau teman-teman
tambahkan gitu ya itu teman-teman
sebenarnya bisa tetap dapatkan walaupun
teman-teman tidak definisikan sebagai
properties nah ketika kita membuat
komponen yang di dalam template-nya ya
itu hanya berisi single elemen maka
secara otomatis F through attributes ya
itu akan ditambahkan ke elemen tersebut
dari komponen Jadi kalau teman-teman
nambahin nih ee atribut ya di dalam
komponennya tapi ternyata di dalam
komponennya cuma ada satu elemen saja
itu secara otomatis teman-teman tidak
perlu deklarasikan sebagai properties
itu langsung otomatis akan diambahkan ke
elemennya nanti kita akan praktiikkkan
nah misalnya kita akan coba membuat
sebuah komponen namanya adalah my button
isinya cuma satu ya atau single
elementen yaitu adalah button nah secara
otomatis kalau seperti ini kasusnya jadi
teman-teman isinya cuma ada satu elemen
ya atribut yang ditambahkan di my button
itu akan otomatis ditambahkan juga ke
button Nah kita akan lihat ya contohnya
Oke kita akan coba ya E buat halaman
button.html Nah nanti kita akan bikin
button app dan di dalamnya akan bikin my
button ya kita akan Coba bikin
dulu Oke kita akan bikin dulu di sini
misalnya saya akan tambah di feit
config-nya
button button html lalu eh ini saya akan
copy jadi
button ini kita ganti button
oke yang Hello saya akan copy paste jadi
button
Oke kita akan
replace jadi button app ya
oke selesai Nah sekarang kita akan coba
Bikin komponennya nah yang pertama kita
bikin button
app lalu kita bikin
lagi my button
Oke selesai kita coba buka
oke masih kosong ya
oke pertama kita akan update yang my
buttonnya dulu isinya cuma satu aja
yaitu adalah button my button jadi
simpel ya Oke kita akan akan coba my
button di
sini button ya lalu di sini my button
Oke selesai Nah next-nya kita akan
update yang button app-nya Oke di dalam
button eh app-nya itu kita tambahkan my
button nah tapi saya akan tambahkan
classnya apa lalu akan tambahkan Click
handler pertanyaannya loh kan saya tidak
menambahkan properties di sini dan saya
juga tidak menambahkan e event Nah kalau
misalnya kita di dalamnya cuma ada satu
elemen saja ini secara otomatis akan
melakukan fall through attributs jadi
atribut yang kita tambahkan di sini akan
secara otomatis ya semua atribut ini
akan ditambahkan ke single elemen ini
syaratnya adalah harus single elemen ya
di dalam template-nya kalau multiple
elemen dia tidak bisa nanti kita akan
coba lihat ya jadi kita bisa tambahkan
contohnya class atau juga klik ya
eventnya nah jadi seperti ini oke kita
akan
coba Oke jadi di sini kita tinggal bikin
my button misalnya Oh di sini eh saya
akan bikin dulu eh function eh Click
handler
oke ya simpel aja alert
misalnya you Click me gitu ya Nah di
sini ya nah saya akan tambahkan add
Click itu misalnya sama dengan Click
Handler Nah kita akan bikin misalnya
button Nah teman-teman tinggal tambahkan
aja style-nya coba saya akan pakai ai
eh Nah nanti teman-teman tinggal
tambahkan style-nya ya bebas Nah seperti
ini Oke ini saya akan Cut
dulu Nah di sini saya tinggal tambahkan
misalnya class button Nah ya ya jadi
button Ya seperti ini nah artinya Apa
artinya ketika kita tambahkan di sini
class dan juga klik Itu otomatis dia
akan diteruskan ke dalam SI button ini
padahal kita tidak definisikan kan
mungkin teman-teman Loh kenapa enggak
definisikan eh props-nya dulu gitu ya
define props misalnya dia ada class
seperti ini lalu eh emits ya define emit
dia ada klik kayak gitu nah ini ribet
banget Padahal ujung-ujungnya cuma di eh
ke sinikan aja gitu
ya class sama dengan misalnya E props
tik class ya atau add kck sama dengan
emit gitu ya Eh
klik nah seperti ini ya Nah ini ribet ya
kalau kayak gini nah jadi teman-teman
enggak perlu jadi tidak wajib kalau
memang dia cuma satu elemen kecuali dia
multiple elemen Ya tapi kalau satu
elemen itu tidak wajib lihat hasilnya
sama saya klik dia keluar alert-nya Nah
jadi ini namanya fultth attributes ya
Jadi otomatis diteruskan ke elemen di
dalamnya
oke sekarang pertanyaannya Gimana
caranya menonaktifkan F through atribut
ini jikalau kita tidak ingin menggunakan
foldth atribut sehingga atributnya tidak
diteruskan ke elemen di dalam komponen
kita bisa menambahkan option pada
komponen ya dengan menggunakan metode
yang namanya define option yang ada di
sini ya define option jadi kalau
teman-teman mau menambahkan define
option teman-teman tambahkan inherit
atributnya menjadi false maka otomatis
dia tidak akan eh meneruskan ya
atribut-atribut yang kita definisikan
jadi secara otomatis tidak akan
diteruskan atau diwariskan ke elemen
yang ada di dalamnya
Oke kita akan coba misalnya eh di dalam
my button ya contohnya di sini eh
teman-teman tambahkan di dalam my button
misal aja di sini di setup-nya
[Musik]
define options ya Nah di sini
eh inherit atribute-nya jadiadi false
Nah lihat jadi dia tidak diterusin lagi
ya Jadi ini tombolnya tidak bisa diklik
Oh sori bisa diklik maksudnya tapi tidak
ada action-nya jadi semua yang tadi itu
tidak diturunkan lagi atau ya ini kan
bisa ya kalau teman-teman bikin dua ya
buttonnya lihat dia tidak mau ya jadi
dia tidak diturunkan kalau dua jadi
harus single elemen baru dia diturunkan
seperti ini Oke jadi sekarang
teman-teman tahu ya bisa di bikin lebih
dari satu elemen atau ditambahkan yang
tadi define props ya Nah teman-teman
jadikan false untuk yang
eh ini inherit attribut-nya
Oke sekarang pertanyaannya misalnya
teman-teman punya multip atau dan
sebagainya gitu ya Nah teman-teman
pengin akses secara manual untuk
atribut-atribut yang ditambahkan tanpa
didefinisikan via properties nah jikalau
kita butuh mengakses fth attribut ya di
javascript Kita juga bisa menggunakan
function yang namanya use attribut jadi
saat teman-teman gunakan ini use
attribut ya Nah itu dia balikannya
adalah E ini ya Eh objek ya Di mana
objeknya itu key-nya itu adalah
nama-nama atributnya dan value-nya
adalah ya value-nya nah tapi perlu
diperhatikan atribut yang didefinisikan
di props ya Jadi kalau teman-teman juga
definisikan di props juga atau di event
ya menggunakan define emage itu dia
tidak akan masuk ke use atribute jadi
yang tidak didefinisikan aja yang akan
masuk ke situ Kalau didefinisikan di
dalam props atau di emit itu dia tidak
akan masuk jadi jangan berharap semuanya
masuk ke atribut ya Nah itu cuma yang
tidak didefinisikan aja oke contohnya
misalnya ya kita akan ee gunakan di sini
ya E atribut sama dengan use atribut
misalnya ya Jadi saya mau ambil nih
atributnya Nah nanti kita akan print ya
atributnya isinya apa aja Nah lalu di
sini saya mau ambil atribut titik name
jadi nanti harapannya akan ada atribut
namanya adalah name kita akan coba jadi
di sini
misalnya atribut sama dengan use
attribut ya Nah lalu saya coba
consol info e atribut misalnya ya Nah
lihat di sini atributnya ada ya ada
class button e ada onclick function nah
seperti itu Nah lalu saya harapannya
nanti ada atribut ada name nah ini kalau
kita lihat ini masih kosong ya karena
memang tidak ada Nah jadi di sini kita
bisa tambahkan Ya nantinya J teman-teman
bisa tambahkan name-nya apa gitu ya
contoh di sini
name name sama
misalnya nah lihat hasilnya dia muncul
di sini nah jadi teman-emana ba
tambahkan seperti ini ya jadi tanpa
teman-teman ee gunakan properties Nah
kalau teman-teman di sini bikin
properties contohnya eh properties gitu
ya define props misalnya contoh gitu ya
Nah teman-teman Lihat tambahkan di sini
misalnya ya Nah itu kita akan konsol
info props misalnya ya Nah kita lihat ya
saya akan clear dulu Nah lihat di sini
ini props-nya contoh kosong ya lalu di
sini kalau teman-teman perhatikan
atributnya ada class ada name dan ada
oncilick ya Nah kalau saya tambahkan di
sini
contohnya contoh sama dengan eh
Kurniawan Saya save nah teman-teman
perhatikan di sini ya sekarang yang
props-nya contohnya ada Kurniawan Nah
tapi di atribut contoh itu tidak masuk
ke sini Nah jadi teman-teman harus
perhatikan juga ya Jadi kalau misalnya
teman-teman definisi kan props-nya maka
atributnya yang masuk ke props dia akan
masuk ke sini kalau yang tidak
didefinisikan baru dia masuk ke sini nah
kecuali teman-teman ini saya komen ya
saya komen Saya save Nah Lihat baru yang
contoh itu masuk ke dalam SI atributs
Nah jadi tidak semuanya itu masuk ke
atributs kalau teman-teman definisikan
di props dia akan masuknya ke props
kalau tidak didefinisikan dia baru
masuknya ke atribut Nah jadi ini adalah
fth attribut ya jadi teman-teman bisa
bikin atribut tanpa harus definisikan
dulu ya menggunakan define props cuma
memang sebenarnya lebih disarankan ya
definisikan dulu ya E pakai props kalau
misalnya nanti teman-teman pengen
dapetin ya karena kan kalau yang ini kan
kita enggak bisa nambahin kayak tipe
datanya validasinya dan
lain-lain sekarang kita bahas tentang
komponen
slot saat kita membuat komponen
kadang-kadang ada kasus di mana komponen
tersebut bisa diisi template yang
lainnya atau ya istinya tu ada isi
kontennya yang bisa kita isi dengan
template yang lain ya atau bahkan
komponen-komponen yang lain nah
contohnya misalnya kita buat komponen
tipenya misalnya layout atau tipenya
container artinya isi dari layout atau
kontainernya itu bisa diubah-ubah ya nah
jadi kalau seperti ini ya kita bisa
gunakan fitur namanya adalah slot
caranya kita bisa menggunakan tag yang
namanya slot ya Di dalam komponen
tersebut Nanti secara otomatis ya Ee
kita bisa mengubah isi slotnya dengan
template lain ketika kita menggunakan si
komponen tersebut Nah jadi kalau
teman-teman butuh ya kasusnya memang mau
bikin komponennya pengin ada isinya tapi
isinya bisa diganti-ganti gitu ya Nah
kita bisa gunakan slot
Oke misalnya ya Sekarang kita akan coba
Bikin komponen yang namanya kontainer
Nah nanti di isinya itu ada title dan
juga ada konten nah konten pada
kontainer ini itu harapannya bisa
diubah-ubah ya Nah kita akan bikin dulu
namanya adalah container.vw
Oke kita akan buat di
sini kontainer ya nah selesai Nah
sekarang kita akan coba tambahkan isi
dari kontainernya
Oke simpel di sini kita akan define
props title ya untuk nanti kita
tampilkan di title-nya lalu di sini
harapannya nanti ada kontennya dan kita
gunakan slot ya artinya Apa artinya
kontennya nanti bisa diisi ketika kita
panggil si kontainernya Oke kita akan
coba
Oke jadi di sini kita akan define dulu e
sor e cons ini nanti e title ya sama
dengan define
props title Ini tipenya nanti string
misalnya seperti ini Oke selanjutnya di
dalam template ada H1 kita ambil title
lalu di sini ada Div misalnya ya Nah
nanti di sini kita pakai eh slot ya Nah
seperti ini jadi nanti slot itu
menandakan bahwa di sini itu nanti bisa
diubah-ubah isinya
Oke sekarang kita akan coba ganti yang
button app ya Nah button app ini
misalnya nah saya akan gunakan container
jadi di sini kontainer title-nya adalah
contoh button lalu di dalam kontainer
nah saya tambahkan komponen yang my
button tadi jadi yang sebelumnya my
button kita tempatkan di dalam kontainer
jadi nanti slot yang tadi ya yang kita
tambahkan di kontainer itu akan
di-replace ya diganti oleh isi dari ini
yang my button nah ini teman-teman bebas
ya mau masukkan berapa elemen di sini
intinya nanti di bagian slot akan
digantikan Oke kita akan coba update
yang my buttonnya
Oke kita cek eh sorry button app ya
button app nah ini
Oke jadi di sini saya akan Cut dulu ya
Nah kita ganti container nah seperti ini
ini ada title-nya contohnya Ini
title-nya adalah contoh button Nah Lihat
ini masih kosong ya karena dalam eh tadi
yang eh content slotnya itu belum kita
masukkan apa-apa sekarang saya masukkan
my button Saya save Nah Lihat
otomatis yang contonent slot tadi ini
digantikan teman-teman boleh bikin
berapap pun contohnya eh empat gitu ya
nah lihat content slot tadi itu
digantikan oleh empat button nah seperti
ini Oke saya ganti jadi satu aja nah
seperti ini kalau teman-teman mau
masukkan lagi di sini paragraf misalnya
lorem gitu ya Nah lihat dia akan
menggantikan Jadi seluruh isi dari sini
itu akan menggantikan yang slot yang
tadi yang
ini jadi seperti ini ya kalau
teman-teman emang mau bikin komponen
yang memang bisa ada isinya
Oke sekarang kita bahas tentang Fallback
content nah slot itu bisa memiliki yang
namanya Fallback content Nah kita cukup
isi di dalam tag slot-nya jadi misalnya
Oke kalau misalnya orangnya tidak atau
penggunanya tidak e memasukkan kontennya
ya di dalam eh komponennya Saya pengin
isi default data gitu ya Nah otomatis
foldback contentnya akan ditampilkan ya
Nah kalau ketika kita menggunakan
komponen yang memiliki slot kita tidak
menambahkan template di dalamnya
contohnya misalnya ya yang tadi kita
ganti jadi slot di dalamnya ada ini
adalah default content jadi artinya
tidak dimasukkan kontennya Oke kita akan
coba kontainer jadi kita ganti tag-nya
eh slot tapi ada isinya saya akan
tambahkan P ya Misalnya Anda belum
mengisi kontennya ya Saya save tidak
terjadi apa-apa nah tapi kalau saya
hapus ya isinya di sini ya ini saya
hapus gitu ya Saya save Nah lihat dia
berubah Anda belum mengisi kontennya Nah
jadi seperti ini jadi teman-teman bisa
ngasih default juga jaga-jaga orangnya
misalnya tidak mengisi isi dari konten
ee ini ya slotnya Oke saya undo lagi nah
saya save Nah baru dia
muncul Oke selanjutnya kita bahas yang
namanya named slot ya e komponen ya itu
juga mendukung memiliki banyak slot
Maksudnya apa Ya maksudnya bisa aja kan
kalau teman-teman bikin kontainer atau
bikin layout itu kan posisi yang
teman-teman pengin e tambahkan slotnya
mungkin tidak di satu tempat tapi banyak
tempat ya Nah kita juga bisa melakukan
hal tersebut nah tapi saat kita membuat
banyak slot kita perlu memberi nama pada
slotnya jadi enggak bisa pakai slot aja
kayak gitu ya jadi teman-teman harus
kasih nama Oh ini slot yang bagian
misalnya header ini slot slot bagian E
konent ini slot bagian footer misalnya
kayak gitu nah fitur ini cocok ketika
kita ingin membuat komponen berupa
contohnya lout template ya Misalnya kita
akan ubah kontainer tersebut menjadi
memiliki slot untuk header content dan
juga footer Nah kita bisa menentukan
nanti slot yang menjadi default-nya ya
dengan nama default jadi kalau namanya
default berarti dia otomatis dia jadi
default-nya jadi tidak wajib disebutkan
namanya nah dan ketika menggunakan
komponen yang memiliki banyak slot kita
bisa menentukan ya nanti slot mana yang
ingin kita isi dengan menggunakan
directive slot seperti itu Nah jadi ini
ada directive slot untuk menentukan kita
mau ngisi slot mana jadi contohnya nanti
teman-teman Oh ini e kontainernya lalu
teman-teman bikin pakai template gitu ya
lalu ini nih slotnya adalah yang header
ini slotnya yang default Misalnya ini
slotnya yang footer misalnya seperti
ini atau misalnya ya kalau teman-teman
capek ketikan V slot teman-teman bisa
langsung ketikkan gunakan tanda Crash
seperti ini ya lalu nama slotnya jadi
ini shortcut-nya lebih cepat Oke kita
akan coba nih Saya akan ganti yang tadi
yang kontainer Ya saya akan tambahkan
tiga berarti di sini ada yang headernya
di sini ada yang default-nya ya ada yang
footernya Oke kita akan Coba ubah ya Oke
saya ubah berarti ya Yang kontainernya
ini saya hapus ya ini Eh slotnya
name-nya misalnya default
ya saya akan
copy nah
ini H1 default
header ini
header ini saya copy paste dan
ini default
footer kalau saya save Nah Lihat default
headernya muncul default foternya muncul
tapi yang defaultnya yang ini yang di
tengah ini slot ini ini kan default ya
berarti konten utamanya ada di sini maka
dia akan ditimpa oleh slotnya jadi saat
kita bikin kita cuma menentukan satu ya
di sini berarti ini cuma pakai yang
default berarti yang slot yang header
dan slot yang footer itu belum diubah
nah kalau teman-teman mau ubah
teman-teman juga bisa ubahnya
Oke jadi cara ngubahnya simpel
teman-teman tinggal gunakan ini template
ya template lalu slot yang header
teman-teman pengin ganti jadi apa lalu
ate slot yang default teman-teman pengin
ganti jadi apa lalu template slot yang
footer itu peng teman-teman pengin ganti
jadi apa jadi benar-benar seperti layout
ya Nah kita akan coba nih jadi ini saya
akan e tutup
ya template gitu ya Nah seperti ini itu
eh V slot
misalnya itu yang default nah keluar
yaah lalu saya akan bikin
lagi template misalnya ya Nah ini yang
header misalnya seperti ini H1
ee button app
misalnya nah muncul ya nah saya akan
bikin lagi template ya Nah ini
foter nah lihat dia muncul Oh ya ini
saya bungkus pakai p misalnya ya nah
muncul seperti ini nah jadi teman-teman
bisa
ubah ya Jadi tiap slotnya yang penting
teman-teman sebutkan namanya bisa pakai
kayak gini atau bisa pakai kayak gini
nah jadi hasilnya akan jadi seperti ini
Jadi ini benar-benar dinamis teman-teman
bisa ganti isi dari si e kontainernya ya
atau
slotnya Oke sekarang kita bahas
conditional slot Nah kadang-kadang
mungkin kita ingin melakukan pengecekan
Apakah slot tersedia atau tidak nah
jikalau tidak maka kita memang tidak in
menampilkan elemen apapun misalnya ya
jadi contohnya kalau orangnya tidak
memberikan ee footer misalnya Ya udah
saya enggak mau Tampilkan footer sama
sekali termasuk default-nya juga ya Nah
kita bisa mendapatkan informasi slot ya
menggunakan function yang namanya use
Slots jadi otomatis kita bisa dapatin
nih slot mana aja yang di set up ya
nanti ini balikannya adalah record ya
Nah nanti di sini stringnya atau ada
key-nya Jadi teman-teman bisa gunakan
use
Slots nah lalu kita bisa mengecek ya
menggunakan directive if ya Apakah
slotnya ada atau tidak Oke contohnya
misalnya ya Nah kita pengen dicek nih di
sini ya jadi saya ambil dulu slot sama
dengan New Slots jadi saya akan ambil
semua slot ya yang dikirim nah lalu kita
cek kalau Slots headernya ada maka saya
Tampilkan header kalau Slots default-nya
ada saya akan Tampilkan default ya kalau
Slots footernya ada maka saya akan
Tampilkan foternya Nah jadi teman-teman
bisa lakukan seperti ini juga Oke kita
akan coba update ya oke yang
kontainernya misalnya ya di sini saya
akan Tampilkan cons Slots ya sama dengan
use slot ya Nah ini propose-nya kita
udah enggak butuh lagi Ya Nah kita akan
cek di Div ini ya Nah bukan di slot ini
ya tapi di Div ini kita cek e if
Misalnya ini kalau
eh slots-nya itu dia punya
header seperti ini kalau ini if eh
slotsnya di dia punya default ya Nah ini
if eh slots-nya dia punya foter
oke tidak terjadi apa-apa tapi sekarang
kita coba Hapus yang header ini saya
comen Saya save Nah lihat dia hilang
sama sekali total termasuk div-nya juga
hilang harusnya ya Nah kalau yang putar
saya hapus Nah lihat dia juga hilang
total Nah jadi teman-teman juga bisa ya
Ee melakukan
pengecekan scope seperti tadi eh sori
bukan scop E ini eh slot ya Nah ini saya
balikkan lagi nah hasilnya muncul lagi
Oke sekarang kita bahas scop slot ya Nah
saat kita mengisi slot menggunakan
template kita tahu bahwa ini dilakukan
di parent komponennya Artinya kita tidak
bisa mengakses state yang terdapat di
dalam Child komponennya Nah karena kan
waktu kita bikin isi dari slotnya itu
dilakukan di contohnya di sini parent
komponennya adalah button app Jadi kalau
teman-teman bikin nanti bikin state di
dalam kontainer ini tidak bisa diakses
karena kita bikinnya ini ada di dalam SI
button app jadi memang default-nya
seperti itu ya Nah tapi mungkin saja ya
walaupun jarang ada kondisi di mana isi
dari slot ingin bisa mengakses parent
state dan juga Child state jadi
duaduanya bisa diakses misalnya nah hal
ini bisa dilakukan dengan mudah caranya
kita bisa mengirim atribut ke ya dan
secara otomatis atribut tersebut bisa
diakses di konten slotnya Nah jadi ya
sebenarnya SII semacam akalakalan ya
Jadi kita dari parent ngirim ke komponen
berupa atribut nanti di sana dikirim
balik lagi ke dalam SI slotnya
menggunakan atribut lagi jadi semacam di
e kirim-kirim gitu ya Nah kita bisa
lakukan seperti itu
oke misalnya ya di sini kita punya
counter ya lalu di sini ada reference
no0 nah lalu misalnya counternya saya
akan kirim ke slot jadi di slot ini kita
tambahkan counter sama dengan counter
seperti ini jadi teman-teman bisa
seperti ini juga tambahkan jadi mengirim
data ke slot Nah nanti isi dari slot ini
kan adanya di parent nanti kita bisa
ambil menggunakan atribut si counter ini
Oke kita akan coba ya
tambahkan jadi di dalam kontainer
misalnya saya bikin sebuah state namanya
counter sama dengan ref misalnya mulai
dari nol lalu di bawah sini saya akan
tambahkan button
increment counter misalnya ya Nah ini
ketika diklik itu saya mau eh counternya
plus plus ya dinaikkan nah counter ini
kan otomatis tidak bisa diakses ya Jadi
kalau saya refresh itu ya tidak bisa
diakses teman-teman Gimana cara
ngaksesnya dari sini ya Dari sini kita
enggak bisa akses nah caranya kita bisa
kirim ke slotnya ya di sini saya akan
kirim contohnya pakai eh counter
misalnya nya ya ini bebas namanya itu
saya kirim counter nah seperti ini ini
juga sama counter ya ini juga
sama counter nah seperti ini nah artinya
sekarang ada atribut yang namanya
Counter di dalam slotnya jadi di sini
itu kita bisa ambil
counternya nah caranya gimana caranya
adalah ya kalau teman-teman pengin
mengakses atribut dari slot ya caranya e
untuk mengakses dari content slot
slot-nya caranya kita bisa menggunakan V
slot nama
variabel jadi nanti artinya Apa artinya
ya Nah kita bisa ambil dari nama
variabel ini jadi Selanjutnya kita bisa
mengakses semua atributnya itu
menggunakan nama variabelnya jadi
seakan-akan yang dikirimkan oleh si
childt-nya itu akan disimpan ke dalam
sebuah variabel ya Nah jikalau hanya ada
satu slot kita bisa gunakan V slot di
komponen ya Nah jikalau ada multiple
slot kita bisa gunakan V slot di tiap
template-nya nah jadi teman-teman bisa
lakukan seperti itu Nah karena sekarang
kita punya multiple eh slot ya jadi kita
bisa tambahkan V slot di tiap
template-nya Oke jadi di sini contohnya
ya Eh template ya lalu di sini header
sama dengan ini kan sebenarnya kan V
slot header ya sama dengan atribut jadi
semua atribut yang nanti tadi itu
dikirim itu akan ada di sini contohnya
Saya mau ngambil yang counter Nah jadi
teman-teman kan V slot ini kan tadi kan
kita pakai yang default ya sama dengan
atribut nah ini itu atribut itu adalah
maksudnya nanti akan dibikinkan variabel
namanya adalah atribut nanti semua
atribut yang dikirim oleh Child elemen
tadi itu akan disimpan di objectjek
atribut ini jadi kalau teman-teman nanti
ngirimnya ada banyak ya teman-teman
tinggal akses dari sini atribut titik
nama atributnya nah Contohnya seperti
itu Oke kita akan coba nih ya
Oke jadi di
sini sama dengan langsung atribut gitu
ya kalau teman-teman mau ini ini bebas
ya ini kan kayak nama variabel artinya
Apa artinya di sini saya bisa akses
menggunakan atribut titik tadi ya
counter nah seperti ini karena di sini
kita pakainya nama atributnya adalah
counter oke di sini juga Sama ya kalau
teman-teman mau akses tinggal tambahkan
ke variabel contohnya atribut gitu ya
Nah ini saya coba tambahkan
eh name-nya saya ganti ya menjadi
binding ini saya tambahkan jadi atribut
titik counter nah selesai Nah lihat
hasilnya ini ada counternya nol dan ini
juga nol Nah kalau saya incremen Nah
lihat dia
naik seperti ini ya Jadi ini kayak dari
Child ya itu eh states-nya itu dikirim
Eh via slot ya Nah nanti di parent-nya
itu kita ambil data atribut-nya ya lalu
kita akan Tampilkan di template-template
di sini jadi seakan-akan itu ngirim dari
bawah ke atas ya Nah jadi seperti itu
Nah jadi ini adalah slot ya Jadi kalau
teman-teman memang butuh bikin elemen
yang seperti ini teman-teman bisa
gunakan fitur slot
ini sekarang kita bahas tentang Dynamic
komonen kadang-kadang ada kasus di mana
kita ingin berpindah dari suatu komponen
ke komponen yang lain tapi tetap di
lokasi Dom yang sama misalnya ketika
teman-teman bikin Tab misalnya ya jadi
saya klik Tab satu dia muncul di dalam
eh content tab-nya itu komponen 1 Tab 2
komponen 2 dan seterusnya artinya data
di lokasi Dom tersebut bisa dinamis ya
dan berganti-ganti komponen Nah untuk
melakukan hal ini kita bisa memanfaatkan
tag komponen dan atribut yang namanya is
ya Nah ini untuk menentukan apakah
komponen tersebut harus muncul atau
tidak Nah jadi teman-teman bisa gunakan
tag-nya adalah komponen ya Jadi ini
adalah spesial tag ya komponen Nah
teman-teman bisa tambahkan is
atributnya jadi di sini ada atribut yang
namanya is ya Nah ini untuk menampilkan
ya Nah apakah dia muncul atau tidak ya
nah jadi teman-teman bisa lakukan
seperti itu
oke tugasnya misalnya ya kita akan coba
studi kasus sederhana misalnya kita akan
bikin halaman home html nanti isinya ada
menu ada isi konten ya Nah nanti isi
kontennya nya itu akan berganti-ganti
sesuai dengan menu yang dipilih jadi
kalau saya Klik tombol home tombol about
tombol blog itu nanti isi kontennya
berubah-rubah nah itu kan sering sekali
kita lakukan kita akan Coba bikin dulu
ya
Oke kita akan registrasikan dulu ke Fed
ya di sini eh bikin
home home Oke saya akan copy yang
Hello home ya Nah seperti
ini home nah n lalu kita akan
coba copy yang Hello ini home ya Nah
kita ganti hello-nya jadi Eh ini ya home
app
Oke selesai Berarti sekarang kita akan
bikin di sini komponen ada home app
ya lalu kita bikin lagi komponen ada
about lalu kita bikin lagi komponen ada
blok Ya seperti ini Oke selesai
Oke teman-teman silakan isi yang abot
yang blognya Sori kita tambahkan kontak
juga ya saya tambahkan
kontak di
sini nah silakan ya Oh sudah ada ya Oh
sudah ada Sori kontak udah udah kita
bikin ya sebelumnyaak kita akan pakai
yang sebelumnya aja ya Nah caranya
adalah kita bikin sebuah variabel lalu
kita bikin ee variabel tersebut ada
atributnya dan atributnya namanya
misalnya eh key value-nya itu isinya
adalah si komponennya jadi key-nya
adalah about komponennya adalah about
ini sebenarnya ya about.2 about gitu ya
Nah lalu blog.2 blog tapi kita bisa
bikin shortcut seperti ini di javascript
jadi kita bikin eh satu buah objek
isinya key-nya itu nama komponen dan
valu-ya AD adalah si komponennya nah
lalu kita bikin di sini state namanya
current page lalu default-nya adalah
about misalnya Nah nanti ada tombol di
sini kalau misalnya Eh ini ya
Eh saya Klik tombol about nah current
page-nya kita ganti jadi about kalau
saya Klik tombol blog current page-nya
saya ganti jadi blog kalau kontakct saya
klik current page-nya saya ganti jadi
kontakct Nah nanti untuk menampilkannya
kita gunakan komponen is komponennya
adalah Nah kita ambil dari variab ini
page kita ambil yang current page-nya
apa Jadi kalau current page-nya adalah
about maka dia akan tampil yang about
componen Nah jadi seperti itu Oke kita
akan coba praktikan
Oke e di dalam blog teman-teman bebas
sih ya contohnya H1 blog ya P misalnya
lorem ya bebas isinya apa aja lalu e
about juga sama H1 misalnya about lalu P
lorem misalnya
Oke jadi sekarang kita fokusnya di home
app-nya jadi di home app-nya pertama
kali teman-teman harus bikin navigasi ya
contohnya navigasinya kita gunakan e
pages sama dengan ini teman-teman bisa
gunakan Aray atau apapun itu tapi
intinya key-nya contohnya di sini about
gitu ya E itu adalah about jadi kita
ambil page-nya nah habis itu misalnya
ada blog itu kita ambil blog misalnya ya
Lalu ada kontak itu
adalah kontak Nah teman-teman bisa bikin
ini kayak navigasinya ya teman-teman
bisa bikin dalam ini ya objek atau mau
bikin dalam are juga bebas tapi intinya
nanti si komponen ini kita tampilkan di
is-nya Oke jadi di sini kita bikin eh
current page sama dengan eh ref misalnya
ya Nah ini key-nya Kebetulan about ya
Nah huruf kecil Kalau yang di sini biar
teman-teman tahu aja ya jadi enggak
kayak gini takutnya teman-teman Bingung
jadi saya bikin yang lebih sederhana ya
lebih manual Oke jadi di sini kita akan
gunakan komponen ya Nah lalu di sini
yang mau ditampilkan is ya Nah itu
teman-teman mau Tampilkan apa Nah ini
kita gunakan binding karena kita mau
ngambil variabel nah saya mau Tampilkan
pages ya Dan saya mau ambil Yang Eh ini
ya yang current page nah seperti ini
jadi atribut current page atributnya kan
di sini default-nya adalah about ya Jadi
yang tampil adalah nanti yang ini elemen
about Nah kita coba dulu deh ini
home.html Nah Lihat yang muncul adalah
about ya jadi komonen is berarti di sini
kita ambilnya yang about nah saya akan
tambahkan tiga tombol button ini adalah
about ya lalu di sini ketika diklik itu
saya mau ganti current page-nya sama
dengan itu saya ganti jadi about
ya Nah nanti saya akan ganti jadi blog
saya akan ganti jadi kontak Ini berarti
eh blog ya
kontak Nah Lihat di atas ada tombol Nah
kalau saya klik
blognya lihat dia berubah menjadi blog
kalau saya klik kontak Nah dia berubah
menjadi kontak kalau saya klik about nah
dia berubah menjadi about Nah jadi
seperti ini caranya ya kalau teman-teman
memang pengen bikin yang dnamic ya isi
dari komponennya bisa berubah-rubah jadi
teman-teman cukup gunakan tag-nya adalah
komponen ini bawaan dari view-nya nah
is-nya itu Tentukan kira-kira komponen
Mana yang mau teman-teman Tampilkan
contohnya di sini Apakah about blog dan
kontak jadi teman-teman bisa bikin
seperti ini untuk Dynamic
component sekarang kita bahas tentang
provide dan
inject kita bahas dulu tentang props
problem ya Nah biasanya Saat kita ingin
mengirimkan data dari parent ke child
lalu di dalamnya ada chat lagi dan di
dalamnya ada chat lagi gitu ya ya maka
kita harus menggunakan props nah artinya
tiap Child ya berapa dalam pun child-nya
contohnya ada dua atau tiga kedalamannya
kita harus bikin props yang sama agar
bisa dikirim ulang ya dari parent-nya ke
Child pertama Child kedua ketiga dan
seterusnya nah hal ini kadang jadi
masalah karena terlalu banyak kode props
yang harus kita buat dan pastinya rentan
terjadi kesalahan kalau sampai kita lupa
misalnya eh melakukan atau pengiriman
props-nya jadi ini props problem ya jadi
ketika memang komponennya sudah dalam
Misalnya kadang-kadang ini sulit ya
ketika kita harus gunakan
props jadi seperti ini contohnya ya
diagramnya Jadi kita punya parent
contohnya root Nah kita pengin ngirim
data ke Deep Child ini nah biasanya yang
kita lakukan adalah kita akan kirim
props-nya dulu ke child-nya Nah dari
sini child-nya misalnya ada footer kita
kirim ulang lagi ke CH selanjutnya kalau
ada di bawahnya lagi kita kirim ulang
lagi walaupun misalnya profsnya itu
tidak dipakai di footer ini tetap dia
harus bikin karena dia harus menerima
props dari parent lalu dia kirim ulang
jadi semacam cuma bikin props tapi
ujung-ujungnya cuma dikirim ke child
selanjutnya nah kadang-kadang ini bikin
ribet ya kalau misalnya kita terlalu
banyak child-nya
oke masalah props tersebut bisa kita
atasi dengan function yang namanya
provide dan juga inject parent componen
itu bisa menyediakan data menggunakan
provide J nanti parent komponen ketika
mau mengirim data itu dia kirimnya atau
Simpannya di provide jadi provide itu
untuk menyimpan datanya Nah dan semua
Child komponen ya tidak peduli berapa
dalam pun itu bisa mengambil datanya
menggunakan inject jadi anggap aja ini
ada satu tempat si parent itu akan
menyimpan menggunakan profile ke tempat
tersebut ya Nah nanti siapun yang butuh
semua Child komonennya Silakan ambil
dari yang dipride ini tapi cara
ngambilnya menggunakan function inject
Nah jadi ini Mungkin kelihatan kayak Wah
ini apakah Global variabel mirip Tapi
enggak juga karena ini cuma e jalannya
dari parent ke child Jadi kalau dia
bukan parentnya ya dia enggak bisa
ngambil jadi cuma dari parent ke child
aja jadi enggak bisa tuh tiba-tiba
parentnya beda teman-teman mau ambil ya
itu enggak bisa Jadi beneran Harus satu
garis ee ini ya istilahnya itu garis e
inheritance-nya jadi Contohnya kayak
gini kita punya root di sini ada Child
child-nya di sini ada Child yang lagi
gitu ya jadi simpelnya root ini atau
parentnya itu ngirim data ke provide ya
Nah nanti siapapun yang mau ambil semua
child-nya di sini itu boleh header boleh
main boleh footer Boleh deepch juga
boleh jadi dengan seperti ini kita tidak
perlu kirim lagi Via props Nah jadi
seperti
ini Oke kita bahas dari yang pertama
adalah profile-nya nah untuk menyediakan
data kita bisa menggunakan function
provide jadi simpel sekali jadi kita
bisa lihat di sini ya ini provide ya
Jadi ini adalah function provide untuk
menyediakan datanya Nah provide itu dia
punya dua parameter ya parameter pertama
adalah key-nya dan parameter kedua
adalah value-nya Nah jadi dia ada
key-nya ada value-nya karena dia ada
key-nya Jadi teman-teman bisa provide
banyak Data tergantung q-nya yang
penting q-nya beda Nah kita bisa mengisi
value dengan tipe apapun ya ya Misalnya
contohnya teman-teman mau masukkan data
primitif kah atau objek sampai ke state
juga
bisa Oke selanjutnya ada function yang
namanya inject nah ini untuk mengambil
data yang disimpan di profile Nah kita
bisa gunakan inject nah inject juga
punya dua parameter key dan default
value key itu berarti eh sebutkan ya
Jadi kan tadi ketika inject eh sori
ketika provide kita sebutkan key-nya Nah
kalau kita mau ambil menggunakan injject
kita juga ambil ke-nya sama nah tapi
kalau tidak ada misalnya kita bisa
tambahkan default
value jadi teman-teman bisa lihat ini
adalah function inject ya Jadi
teman-teman bisa ambil ya contohnya di
sini inject pat ya Jadi kita ambil yang
di profile key-nya adalah Pat kalau
teman-teman mau ngasih default value
Contohnya seperti ini teman-teman juga
bisa ambil default
value-nya Oke sekarang kita akan bikin
ya Ee simpel sederhana kasus misalnya ya
Sekarang kita akan coba membuat halaman
profile ya nanti ada komponen profile
app ya Nah di dalam profile app ini kita
akan provide data profile misalnya user
yang saat ini sedang login misalnya lalu
CH komponennya kita akan injject data
profile-nya Jadi teman-teman silakan
bikin seberapa banyak pun chart
elemennya Nah kalau kita pengin dapatin
data profilennya misalnya kita akan
gunakan Inject untuk dapetin data
profilennya nah contohnya misalnya kita
akan buat nanti ada Prof file ada juga
profile address Nah kita akan coba
praktikkan langsung Oke kita akan
modifikasi dulu yang fed-nya di sini
saya tambahkan profile
oke yang Hello saya akan copy paste
menjadi profile ini kita ganti profile
JS
ya yang Hello saya akan copy paste
menjadi profile Nah kita ganti jadi
profile app
Oke Nah selanjutnya kita akan bikin yang
pertama saya akan bikin yang profile ya
Nah lalu kita
bikin profile app ya lalu saya akan
bikin profile address
Oke selesai Nah kita punya parent-nya
nanti profile app ya
oke kira-kira isi profile kurang lebih
seperti ini misalnya ya jadi di sini eh
caranya profile kita inject profile jadi
nanti harapannya si parent itu akan
melakukan provile data profile Nah nanti
kita tinggal Tampilkan contohnya di
halaman profile ini ada profile name
profile email dan lain-lain Oke kita
akan coba
tambahkan jadi di dalam profile
contohnya ya Saya akan ambil dulu ya
profile itu kita ambil dari inject ya
Nah itu nanti inject di sini kita
harapannya nanti ada key-nya adalah
profile Oke di template-nya di sini saya
akan tambahkan profile misalnya ya lalu
di sini name teman-teman bebas ya
masukin profile name misalnya Lalu
ada nanti ada email misalnya ya
email Oke selesai nah ini kita tampilkan
dulu profile Nah ya masih kosong Oke
selesai Nah sekarang kita akan lihat
yang profile address profile address
juga Sama ya harapannya nanti akan ada
eh provile profile jadi kita ambil via
inject lalu kita akan Tampilkan nah ini
bebas aja ya nanti teman-teman Tampilkan
apapun itu jadi di sini kita cuma demo
si profile dan inject-nya jadi di sini
sama ya profile sama dengan kita ambil
dari inject di
sini ini adalah profile
Oke misalnya di sini
profile address nah ini saya mau
Tampilkan namanya profile name ya Nah
teman-teman mau Tampilkan di sini
addressnya apa gitu Ya silakan
Oke selesai nah next-nya nah kita akan
lihat yang profile app-nya atau si
parent-nya nah simpelnya Di sini
contohnya misalnya saya akan bikin di
sini ya Eh profile ya ini adalah tipenya
reactive state nah isinya ada name dan
juga ada email nah lalu saya akan
masukkan ke dalam profile jadi profile
key-nya adalah profile dan data profile
ini yang saya masukkan nah lalu di sini
saya tinggal panggil profile dan profile
address Nah di sini saya akan tambahkan
contohnya input untuk memodifikasi
namanya secara Real Time Nah jadi
profile ini kita tidak perlu kirimkan
via props ya atau via atribut karena
kita Kirimnya via provide dan juga
inject Oke kita akan
coba Oh sor ya ini kenapa saya
modifikasi profile app ini saya akan
copy pindahkan ke address nah ini
harusnya diadress ya oke
Ini jadi yang kita lakukan di sini e
kita bikin reactive state dulu
ya cons di sini
profile sama dengan reactif ya di sini
eh name Echo contohnya
email e Echo
@test.com misalnya ya ini kita hapus
dulu nah Oke selanjutnya provide ya kita
provide key-nya adalah profile ya lalu
data profile jadi kita ngirimnya itu
reactive state Nah selanjutnya kalau
teman-teman coba Tampilkan profile
ya lalu profile
address Oh sorry profile address nah oh
ini saya L belum keimport yang
profile-nya
Oke selesai kita Coba refresh Nah lihat
hasilnya muncul ya profile ini yang
dapatin dari Eh injject ini profile Dan
ini juga didapatin dari injject nah
seperti ini Oke saya kan saya masukinnya
dia berupa reaktif ya apakah dia akan
impact juga render ulang ya padahal kan
kita tidak kirimkan Via props di sini
nah kita akan coba di sini tambahkan
input misalnya ya jadi di sini input e
modelnya saya ambil dari profile titik
name nah seperti ini lalu eh type-nya
sorry typ-nya Tex lalu di sini place
holdernya contohnya
name Nah lihat dia cheko masuk ya saya
akan ubah
Kurniawan Nah
lihat dia juga Real Time berubah ke
bawahnya ya Jadi teman-teman enggak usah
khawatir yang e menggunakan profet dan
juga inject itu juga bisa otomatis
berubah secara Real Time di Child
child-nya yang menggunakannya
Oke jadi mungkin teman-teman bertanya
Oke kalau gitu Ngapain saya pakai props
atau saya pakai atribut Kenapa saya
enggak pukul rata aja semuanya pakai
profide dan inject
Oke perlu ada peringatan ya Nah mungkin
teman-teman e akhirnya sekarang tahu
bisa profide dan juga inject makanya
saya simpan di bagian akhir materinya
nah provide dan juga inject itu hampir
mirip seperti Global variabel ya dari si
parent ke child-nya atau dari parent ke
child Child komponennya karena semua
Child komonen itu bisa mengakses data
yang sama nah artinya Apa artinya kalau
teman-teman gunakan seperti ini ini beda
dengan state ya kalau state itu dia
saling terisol isolasi antar komponen
ketika teman-teman ubah dari komponen
mana gitu ya maka ee komponen yang lain
tidak akan ada impact-nya nah kalau
state eh sori kalau provide inject
ketika teman-teman ubah maka dia akan
impact ke semua komponennya jadi
teman-teman perlu hati-hati juga jadi
ini benar-benar harus yang satu sumber
ya Eh dan memang sumbernya harus sama
datanyaah teman-teman bisa pakai profile
dan injject tapi kalau teman-teman
penginnya memang tiap komponen itu
beda-beda datanya maka teman-teman lebih
cocoknya menggunakan state saja jadi
jangan guna profile dan injject ya Nah
Oleh karena itu harap diperhatikan
ketika teman-teman menggunakan profile
dan inject nah sebisa mungkin gunakan
ini kalau memang sulit menggunakan props
Jadi kalau misalnya Oh kedalamannya udah
ada dua e Sor di atas tig misalnya gitu
ya Atau memang banyak banget ya di
tempat semua e komponen itu butuh
profile kayak tadi ya teman-teman bisa
pakai provide dan inject nah ingat ya
profide dan inject itu kalau sekilas
diperhatikan itu akan membingungkan
Contohnya seperti ini saya kan Panggil
profile ya Kok tiba-tiba di dalamnya ada
data profile-nya ini dikirimnya dari
mana Nah jadi kita tuh enggak bisa lihat
secara detail ini profile dikirimnya ke
mana saja dan siapa yang memodifikasinya
Nah jadi kadang-kadang kalau semua
tempat itu kita pakai profile dan inject
ini akan membingungkan kalau nanti
projectnya lebih besar lagi jadi memang
tolong digunakan profile dan inject itu
secara bijak ketika kasus-kasus tertentu
aja Contohnya kayak kalau kita ee bikin
web itu kan biasanya setelah login kita
simpan data profile-nya tuh nah kita
pengin di semua komponen bisa dapetin
data profile yang sedang login Nah itu
cocok tuh kasusnya kalau kita
menggunakan profile dan inject tapi
kalau teman-teman cuma oh saya mau
submit data e nanti ada di form ada di
eh view dan lain-lain Nah itu mungkin
kalau kasusnya sederhana teman-teman
tidak butuh eh profide dan inject cukup
gunakan eh state biasa atau gunakan
props ya atau bahkan gunakan model saja
Nah jadi ini peringatan ketika teman
teman-teman gunakan profile dan inject
ya Jadi harap gunakan dengan
bijak sekarang kita bahas tentang
komponen
Instance sebelumnya saat ingin
mendapatkan data di komponen kita akan
menggunakan function-function diview ya
contohnya seperti Slots use attributes
dan lain-lain nah sebenarnya semua hal
ini sudah dibuatkan dalam properties di
dalam komponennya secara otomatis kita
tinggal mengaksesnya saja menggunakan
nama properties-nya Kalau teman-teman
mau ya Nah kita bisa lihat semua daftar
properties yang tersedia di komponen
teman-teman bisa lihat di
sini jadi saat saat kita bikin komponen
gitu ya sebenarnya sudah dibuatkan
propertis-properties bawaannya contohnya
ada data ada props ada lain-lain ini ada
banyak ya yang bisa kita gunakan
termasuk ada Slots gitu ya ada attribut
gitu ya Bahkan ada function emit ya Nah
seperti ini jadi depannya ada tanda
dolarnya seperti ini ya Nah sebenarnya
kalau teman-teman pengin teman-teman
bisa pakai k ini ya Nah caranya gimana
maaksesnya caranya karena dia adalah
komponen Instance jadi teman-teman bisa
gunakan disk ya Dis titik Ya terus akses
nih instance-nya mau yang mana ya eh
atributnya Jadi sebenarnya ya kita akan
coba modifikasi yang sebelumnya
sebelumnya kan kita pakai yang ini ya
yang kontainer kita akan gunakan Slots
gitu ya Nah itu sebenarnya kalau di sini
kalau di dalam template teman-teman
tidak perlu mention disk Ya itu bisa
teman-teman langsung gunakan slots.
header Misnya seperti itu Jadi
teman-teman bisa lakukan seperti itu
kalau teman-teman mau nah kita
modifikasi nih sekarang jadi contohnya
misalnya yang eh ktainer
ya Nah
ini ini teman-teman enggak perlu Slots
karena sebenarnya sudah ada di sini ya
Dis titik Slots nah seperti ini sudah
ada nah kecuali kalau teman-teman
pakainya Slots Ya otomatis dia ada di
sini ya Nah kalau di sini misalnya saya
bisa langsung akses aja Nah di sini
Slots kayak gini nah ini juga sama saya
akses langsung
aja ini juga sama saya akses langsung
aja nah selesai kita akan coba buka ya
yang button ya Kalau tidak salah nah
lihat hasilnya sama aja tidak ada yang
berbeda jadi teman-teman bisa akses ya
menggunakan atributsi instance-nya jadi
simpel sekali sebenarnya nah yang
lainnya contohnya Sebelumnya kan kita
pernah bikin counter stateless ya Nah di
mana Di sana kita punya event handler
menambahkan event lalu kita Panggil emit
nah sebenarnya teman-teman bisa juga
engak definisikan emitnya teman-teman
bisa langsung Panggil di sini contohnya
ketika klik emit l di sini adalah klik
Nah jadi teman-teman bisa lakukan
langsung seperti ini kalau teman-teman
mau Oke kita akan coba praktikkan jadi
contohnya yang counter stateless ya Nah
di sini ini kan kita Panggil yang emage
ya kita ini define emage ya Nah kalau
teman-teman sudah tahu memang ada klik
gitu ya ini kita tidak perlu lakukan
lagi ya teman-teman bisa langsung di
sini
emit ya lalu di sini kita tambahkan klik
ya lalu contohnya di sini incrementen
oke nah jadi teman-teman bisa lakukan
seperti ini Oke sekarang kita coba buka
yang counter
ya Nah kita akan Coba klik loh kok ini
keluarnya objectek pointer ya Nah kalau
perhatikan lihat ketika saya Klik di
sini juga dia berubah padahal harusnya
tombolnya Nah kenapa ini terjadi
teman-teman mungkin agak bingung ya loh
saya kan udah beneran kirim incremen
gitu ya Kenapa dia malah jadi pointer
event ya di dalam SI e ininya yang
ngaksesnya nih di multiple ini nih
karena kan saya Beneran udah kirim Nah
kalau teman-teman bingung ya kenapa ini
sebenarnya E gara-gara ada event ya Nah
kenapa ada terjadi event propagation
event propagation itu adalah ketika kita
nambahin event dia juga ditambahin
eventnya di atasnya juga ada di atasnya
ada event yang sama ya kebetulan kita di
sini ada button di atasnya ini ada Div
Div ini dia punya event oncilick
pertanyaannya loh Dari mana Kan saya gak
pernah nambahin onclick di sini kalau
teman-teman tidak sadar ini kita adalah
single elemen single elemen artinya
semua yang kita kirimkan di sini ya yang
teman-teman kirimkan di sini ya itu akan
diforward ke dalam elemennya atau kita
bilang namanya fult through attributes
jadi yang Klik di sini otomatis ada juga
di Div ini nah Caranya gimana biar tidak
terjadi karena di sini kita single
elemen ya teman-teman tinggal
definisikan define options ya kalau kita
mau eh atribut inherit atribut-nya jadi
false nah artinya nanti yang semua ini
termasuk event yang ini oncilick itu
tidak di kirimkan ke Div ini karena kan
kita memang tidak mau e Div ini diklik
ya nah jadi teman-teman bisa tambahkan
define options Oke kita akan Coba
refresh Nah sekarang kita coba lagi nah
sudah jalan normal ya Nah seperti itu
Nah jadi atau ya kalau teman-teman
pengin stop propagation ya masih tetap
misalnya ada tapi pengen stop ya ketika
diklik titik stop kayak gitu jadi
propagation-nya diop ke atas Nah Lihat
tidak Ya nah tapi sih idealnya kalau
teman-teman memang tidak mau di ee ini
ya di default through atribute ya
teman-teman tambahkan si define option
seperti ini
nah nah jadi ini yang komponen Instance
ya Jadi teman-teman bisa ee baca di sini
ya itu adanya apa aja jadi teman-teman
kalau mau akses langsung di dalam
template-nya ya tanpa harus bikin eh
variabelnya dulu di kode javascript
teman-teman bisa langsung akses
Oke teman-teman harusnya materi untuk
view JS dasar itu sudah selesai ya Jadi
kita sudah bahas lengkap semua fitur
yang ada di view JS dasar Nah kalau
teman-teman ingin baca detail dari
referensinya jadi misalnya teman-teman
kan kita udah bahas banyak fitur ya
teman-teman pengin perdalam lagi nih
fiturnya nah saya sarankan teman-teman
baca langsung referensi lengkapnya Nah
mungkin ada beberapa juga metode-metode
atau function-function yang tidak Saya
bahas di sini karena mungkin memang
jarang digunakan Nah teman-teman kalau
pengin tahu Lebih Detail teman-teman
bisa baca langsung di api documentation
nya si viuejs jadi ini saya sarankan
teman-teman ee ini jadi acuan referensi
ya jadi kan sebelumnya kita sudah banyak
bahas contohnya eh bikin application
menggunakan create app contohnya gitu ya
Oh teman-teman kita udah Eh ini
contohnya menggunakan eh reactive state
contohnya ref gitu ya reactive compute
dan lain-lain Sebenarnya masih banyak
function-function ya Yang teman-teman
bisa gunakan Ya nah tapi secara garis
besar kita sudah bahas semuanya di sini
nah jadi ini saya sarankan teman-teman
baca ya Jadi kalau kalau teman-teman
pengin lihat lebih detail di ref itu apa
aja yang bisa digunakan kita bisa Klik
di sini ya Nah ini penggunaannya jadi
example exampel-nya juga ada compute
juga ada gitu ya dan lain-lain jadi
semuanya dibahas di sini jadi
teman-teman tinggal buka ini jadi
kalaupun nanti teman-teman lupa gitu ya
teman-teman enggak perlu lagi tonton
dari awal lagi teman-teman Oh saya lupa
nih penggunaan profide misalnya
teman-teman Tinggal Cari aja di sini ya
di keyword-nya di sini provide gitu ya
Nah di sini ada eh Dependency injection
provide misalnya nah teman-teman bisa
baca penggunaannya Contohnya seperti apa
Nah jadi ini saya sangat sarankan
teman-teman selalu baik lagi ke
referensi eh lengkapnya di sini ya
ketika teman-teman lupa atau belajar
pengin lebih detail dan lain-lain jadi
ini adalah referensi lengkap untuk vuejs
Oke teman-teman selesai sudah materi
tentang vuejs dasar jadi saya ucapkan
selamat ya kalau teman-teman sudah
menyelesaikan materi viewjs ini nah
next-nya di kelas viewjs ini kita akan
bahas apa lagi nah Sebenarnya ada dua
bagian penting yang akan kita bahas
Selanjutnya ya Nah next-nya kita akan
bahas tentang viuejs routing jadi yang
namanya menggunakan viewjs Biasanya kita
akan bikin aplikasinya dalam single page
application Nah sekarang kan kita bikin
multipage ya jadi banyak file html-nya
nanti sebenarnya nanti saat kita bikin
pakai viuejs kita akan fokusnya pakainya
single page application Nah jadi kita
butuh yang namanya routing Ya gimana
satu halaman itu bisa handle banyak eh
url ya Nah nanti kita bahas di materi
viewjs routing Nah nanti juga kita bahas
tentang vuejs pinia ini adalah state
managementnya nah Sebelumnya kan sudah
ada set managementennya Sebenarnya ya di
dalam C view tapi ketika aplikasinya
sudah besar dan butuh yang kompleks Nah
kita butuh state management yang di luar
dari si view-nya Nah kita akan bahas
viewjs pinia nanti untuk state
managementennya Jadi sebenarnya untuk
front end Framework tiga hal yang
penting teman-teman pelajari yaitu
adalah komponennya yang kita sudah bahas
yang tadi ya di materi vuejs dasar
routing-nya yang nanti kita bahas dan
juga state managementnya yang kita bahas
nanti di vuejs pinia Oke jadi itu aja ya
teman-teman materi untuk vuejs dasar Nah
kalau teman-teman ada kritik saran atau
pertanyaan teman-teman juga bisa
masukkan di kolom komentar atau kita
bisa diskusi di discord-nya programmer
zaman now kita ketemu lagi di materi
selanjutnya salam programmer zaman now
Bye bye
# Sistem Perpustakaan
## Mermaid
```mermaid
erDiagram

kategori {
    int id_kategori PK
    string nama_kategori
}

rak_buku {
    int id_rak PK
    string nama_rak
    string lokasi
}

buku {
    int id_buku PK
    int id_rak FK
    int id_kategori FK
    string judul
    string penulis
    string penerbit
    int tahun_terbit
}

petugas {
    int id_petugas PK
    string nama_petugas
    string no_hp
}

peminjaman {
    int id_peminjaman PK
    int id_petugas FK
    int id_buku FK
    string nama_peminjam
    date tanggal_pinjam
    date tanggal_jatuh_tempo
    date tanggal_kembali
}

rak_buku ||--o{ buku : "menyimpan"
kategori ||--o{ buku : "memiliki"
petugas ||--o{ peminjaman : "mengatur"
buku ||--o{ peminjaman : "dipinjam"
```
## dbdiagram
```
Table kategori {
  id_kategori int [pk]
  nama_kategori string
}

Table rak_buku {
  id_rak int [pk]
  nama_rak string
  lokasi string
}

Table buku {
  id_buku int [pk]
  id_rak int [not null]
  id_kategori int [not null]
  judul string
  penulis string
  penerbit string
  tahun_terbit int
}

Table petugas {
  id_petugas int [pk]
  nama_petugas string
  no_hp string
}

Table peminjaman {
  id_peminjaman int [pk]
  id_petugas int [not null]
  id_buku int [not null]
  nama_peminjam string
  tanggal_pinjam date
  tanggal_jatuh_tempo date
  tanggal_kembali date
}


Ref: "petugas"."id_petugas" < "peminjaman"."id_petugas"

Ref: "buku"."id_rak" ?> "rak_buku"."id_rak"

Ref: "kategori"."id_kategori" < "buku"."id_kategori"

Ref: "peminjaman"."id_buku" ?> "buku"."id_buku"
```

## Penjelasan relasi
1. Rak buku dan buku (one to many)
- Satu rak buku bisa menyimpan nol atau banyak buku.
- Satu buku disimpan pada satu rak buku.
2. Kategori dan buku (one to many)
- Satu kategori bisa memiliki nol atau banyak buku.
- Satu buku masuk ke tepat satu kategori.
3. Petugas dan peminjaman (one to many)
- Satu petugas bisa mengatur nol atau banyak peminjaman.
- Satu peminjaman diatur oleh tepat satu petugas.
4. Buku dan peminjaman (one to many)
- Satu buku bisa tercatat di nol atau banyak peminjaman.
- Satu peminjaman hanya untuk tepat satu buku.
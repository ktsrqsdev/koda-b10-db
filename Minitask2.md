# Sistem E-Wallet

```mermaid
erDiagram

users {
    int id_user PK
    string nama
    string email
    string no_hp
    string password
    string pin
}

wallet {
    int id_wallet PK
    int id_user FK
    int saldo
}

transaksi {
    int id_transaksi PK
    int id_wallet FK
    string jenis
    int nominal
    string status
    datetime tanggal
}

users ||--|| wallet : "memiliki"
wallet ||--o{ transaksi : "mencatat"
```
## dgdiagram
```
Table users {
  id_user int [pk]
  nama string
  email string
  no_hp string
  password string
  pin string
}

Table wallet {
  id_wallet int [pk]
  id_user int [not null, unique]
  saldo int
}

Table transaksi {
  id_transaksi int [pk]
  id_wallet int [not null]
  jenis string
  nominal int
  status string
  tanggal datetime
}


Ref: "users"."id_user" - "wallet"."id_user"

Ref: "wallet"."id_wallet" <? "transaksi"."id_wallet"
```


## Relasi

1. Users dan wallet (one to one)

- Satu user memiliki tepat satu wallet.
- Satu wallet dimiliki tepat satu user.

2. Wallet dan transaksi (one to many)
- Satu wallet bisa mencatat nol atau banyak transaksi.
- Satu transaksi dimiliki tepat satu wallet.
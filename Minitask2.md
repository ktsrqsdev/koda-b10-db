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

top_up {
    int id_topup PK
    int id_wallet FK
    int id_transaksi FK
    string metode
    string status
    datetime tanggal
}

users ||--|| wallet : "memiliki"
wallet ||--o{ transaksi : "mencatat"
wallet ||--o{ top_up : "mengajukan"
transaksi ||--o| top_up : "mencakup"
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

Table top_up {
  id_topup int [pk]
  id_wallet int [not null]
  id_transaksi int
  metode string
  status string
  tanggal datetime
}

Ref: "users"."id_user" - "wallet"."id_user"

Ref: "wallet"."id_wallet" <? "transaksi"."id_wallet"

Ref: "wallet"."id_wallet" <? "top_up"."id_wallet"

Ref: "transaksi"."id_transaksi" - "top_up"."id_transaksi"
```


## Relasi

1. Users dan wallet (one to one)
- Satu user memiliki tepat satu wallet.
- Satu wallet dimiliki tepat satu user.
2. Wallet dan transaksi (one to many)
- Satu wallet bisa mencatat nol atau banyak transaksi.
- Satu transaksi dimiliki tepat satu wallet.
3. Wallet dan top_up (one to many)
- Satu wallet bisa mengajukan nol atau banyak top up.
- Satu top up diajukan oleh tepat satu wallet.
4. Transaksi dan top_up (one to one)
- Satu transaksi bisa terkait tepat satu detail top up (atau tidak terkait jika bukan top up).
- Satu detail top up merujuk ke tepat satu transaksi.
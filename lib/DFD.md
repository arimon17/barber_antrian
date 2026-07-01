%%{init: {"flowchart": {"nodeSpacing": 30, "rankSpacing": 50, "curve": "linear"}} }%%
flowchart TD
 
    PELANGGAN["PELANGGAN"]
    BARBER["BARBER"]
    ADMIN["ADMIN"]
 
    SAOBS("0.0\nSISTEM ANTRIAN\nONLINE BARBER SHOP\nSAOBS")
 
    PELANGGAN -->|data registrasi akun| SAOBS
    PELANGGAN -->|data pendaftaran antrian| SAOBS
    PELANGGAN -->|data update profil| SAOBS
    SAOBS -->|info registrasi berhasil| PELANGGAN
    SAOBS -->|info estimasi waktu tunggu| PELANGGAN
    SAOBS -->|info status antrian| PELANGGAN
 
    BARBER -->|data login barber| SAOBS
    BARBER -->|data jadwal barber| SAOBS
    BARBER -->|input start stop layanan| SAOBS
    SAOBS -->|info antrian aktif| BARBER
    SAOBS -->|info monitoring durasi| BARBER
 
    ADMIN -->|data login admin| SAOBS
    ADMIN -->|data master layanan dan estimasi durasi| SAOBS
    ADMIN -->|data akun barber| SAOBS
    SAOBS -->|laporan performa barber| ADMIN
    SAOBS -->|data riwayat antrian| ADMIN
    SAOBS -->|info manajemen akun berhasil| ADMIN
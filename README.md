# projek-mikrotik-firewall-filtering

# Konfigurasi Firewall Filtering & Web Blocking pada MikroTik

**Nama:** Rava Pradipta Wardana  
**Kelas:** 10  
**Perangkat:** MikroTik RB941-2nD (RouterOS v7.17.2)

## 📌 Deskripsi Projek
Projek ini bertujuan untuk membangun jaringan lokal (LAN) menggunakan MikroTik sekaligus menerapkan pembatasan akses situs web (*website blocking*) menggunakan berbagai metode **Firewall Filter** (Address List, Content, dan Layer-7 Protocol).

## 🌐 Topologi & Pengalamatan IP
- **WAN (`ether1`):** Mendapatkan IP otomatis menggunakan DHCP Client.
- **LAN (`ether2`):** `172.16.10.1/25`
- **DHCP Pool:** `172.16.10.2 - 172.16.10.126`
- **NAT:** Masquerade pada `ether1` untuk akses internet klien.

## 🛡️ Fitur Firewall yang Diterapkan
1. **Blokir via Address List (`ipb`):** Memblokir akses HTTP/HTTPS (port 80, 443) ke IP `202.124.205.29` (ipb.ac.id).
2. **Blokir via Content & IP Tujuan (`wikipedia.org`):** Memblokir akses ke situs Wikipedia (`103.102.166.224`).
3. **Blokir Spesifik per Klien (`wattpad.com`):** Memblokir akses ke Wattpad khusus untuk klien dengan IP `172.10.16.2`.
4. **Blokir via Layer-7 Protocol (`ui.ac.id`):** Memblokir akses ke domain `ui.ac.id` menggunakan pola Regexp `^.+ui.ac.id.*$`.

## 🎯 Manfaat Pemblokiran Situs Web (Firewall Filtering)
- **Meningkatkan Fokus & Produktivitas:** Mencegah pengguna (siswa atau karyawan) membuka situs hiburan/bacaan non-akademis seperti Wattpad saat jam belajar atau kerja.
- **Menghemat Penggunaan Bandwidth:** Mengurangi beban lalu lintas data jaringan lokal agar koneksi internet tetap stabil dan cepat untuk kebutuhan utama.
- **Meningkatkan Keamanan Jaringan:** Melindungi perangkat klien dari risiko akses ke situs yang tidak diizinkan atau berpotensi mengandung celah keamanan.
- **Kontrol Akses yang Fleksibel & Terpusat:** Administrator jaringan dapat mengatur hak akses secara spesifik—baik memblokir untuk seluruh jaringan maupun membatasi perangkat tertentu saja berdasarkan alamat IP.

## 📂 File Konfigurasi
Seluruh skrip konfigurasi router dapat dilihat pada file [`config-mikrotik.rsc`](./config-mikrotik.rsc).

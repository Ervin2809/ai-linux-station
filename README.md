# AI Linux Station

Dashboard web responsif dan konfigurasi Ubuntu untuk menjalankan Linux sementara melalui GitHub Codespaces. Proyek ini terpisah dari repository AL-Store.

## Jalankan dari iPhone

1. Login ke GitHub.
2. Buka [Codespaces](https://github.com/codespaces).
3. Pilih Codespace dari repo `Ervin2809/ai-linux-station`. Jika belum pernah dibuat, gunakan [buat Codespace dari repo ini](https://github.com/codespaces/new?repo=Ervin2809/ai-linux-station).
4. Untuk menerapkan perubahan konfigurasi terbaru, Codespace perlu dibuat ulang dengan **Rebuild Container** dari Command Palette. Ini hanya perlu dilakukan setelah perubahan konfigurasi devcontainer.
5. Tunggu proses setup otomatis selesai. Script akan memasang utilitas Linux, Node.js (melalui Dev Container Feature), 9Router, Hermes Agent, dan ttyd.
6. Buka tab **Ports**, lalu pilih **Open in Browser** pada port `7681` untuk terminal Linux. Pastikan visibilitas port tetap **Private**.

## Port

- `7681`: terminal browser (ttyd).
- `20128`: port dashboard/API 9Router. Port ini diteruskan secara private; proses 9Router perlu dijalankan di terminal setelah setup.

## Setelah instalasi

Periksa hasil setup dari terminal Codespaces dengan:

```bash
node --version
9router --version
hermes --version
ttyd --version
```

Jalankan 9Router dengan perintah `9router`. Ikuti instruksi dashboard untuk konfigurasi provider dan kredensial. Jangan menebak nama model atau API key; gunakan data dari provider yang memang kamu punya aksesnya.

Hermes Agent sudah dipasang, tetapi belum dikonfigurasi untuk memakai provider/model tertentu. Konfigurasi itu perlu dilakukan setelah 9Router disiapkan. Instalasi tool tidak otomatis memberi akses model AI gratis; provider bisa memiliki kuota, langganan, atau biaya sendiri.

Panduan: https://9router.github.io/en/getting-started/quick-start/ dan https://hermes-agent.nousresearch.com/

## Keamanan dan batasan

- Port terminal dan 9Router disetel **private** di Codespaces. Jangan ubah menjadi Public.
- Jangan simpan API key, token Telegram, password, atau file `.env` ke GitHub.
- Codespaces bukan server 24/7. Sesi dapat berhenti otomatis dan kuota gratis bulanan terbatas.
- Dashboard statis di Cloudflare tidak menjalankan proses Linux. Linux berjalan hanya ketika Codespace aktif.
- Jangan menaruh password terminal pada HTML atau JavaScript publik.

## Struktur

- `index.html`: dashboard web.
- `.devcontainer/devcontainer.json`: konfigurasi Ubuntu Codespaces, Node.js, dan port privat.
- `.devcontainer/install-tools.sh`: pemasang otomatis yang bisa dijalankan ulang.
- `.devcontainer/start-terminal.sh`: menjalankan terminal browser pada port 7681.

## Dashboard

- Live URL: https://linux.vinzprostore.web.id
- Cloudflare Pages project: `ai-linux-station`

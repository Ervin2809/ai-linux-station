# AI Linux Station

Dashboard web responsif dan konfigurasi Ubuntu untuk menjalankan Linux sementara melalui GitHub Codespaces. Proyek ini terpisah dari repository AL-Store.

## Jalankan dari iPhone

1. Login ke GitHub.
2. Buka [Create Codespace](https://github.com/codespaces/new?repo=Ervin2809/ai-linux-station).
3. Pilih branch `main`, lalu buat Codespace.
4. Tunggu proses setup selesai. Codespaces akan meneruskan port `7681` sebagai **private**.
5. Buka tab **Ports**, lalu pilih **Open in Browser** pada port `7681` untuk terminal Linux.
6. Port `20128` disiapkan untuk dashboard 9Router setelah router dipasang dan dijalankan.

## Instalasi 9Router

Di terminal Linux:

```bash
node --version
npm install -g 9router
9router
```

9Router memerlukan Node.js 20+ dan dashboard default berjalan di port 20128. Saat pertama kali dibuka, segera ganti password default dan atur provider yang memang kamu punya aksesnya. Instalasi router tidak otomatis memberi akses model AI gratis; provider bisa memiliki kuota, langganan, atau biaya sendiri.

Panduan upstream: https://9router.github.io/en/getting-started/quick-start/

## Instalasi Hermes Agent

Ikuti instruksi instalasi resmi Hermes Agent: https://hermes-agent.nousresearch.com/

Setelah terpasang, konfigurasi Hermes agar memakai endpoint 9Router sesuai panduan integrasi resmi. Jangan menebak nama model atau API key; ambil dari dashboard 9Router milikmu.

## Keamanan

- Port terminal dan 9Router disetel **private** di Codespaces. Jangan ubah menjadi Public.
- Jangan simpan API key, token Telegram, password, atau file `.env` ke GitHub.
- Codespaces bukan server 24/7. Sesi dapat berhenti otomatis dan kuota gratis bulanan terbatas.
- Dashboard statis di GitHub Pages/Cloudflare tidak menjalankan proses Linux. Linux berjalan hanya ketika Codespace aktif.
- Jangan menaruh password terminal pada HTML atau JavaScript publik.

## Struktur

- `index.html`: dashboard web.
- `.devcontainer/devcontainer.json`: konfigurasi Ubuntu Codespaces dan port privat.
- `.devcontainer/install-tools.sh`: memasang utilitas dan ttyd.
- `.devcontainer/start-terminal.sh`: menjalankan terminal browser pada port 7681.

## Dashboard

- Live URL: https://linux.vinzprostore.web.id
- Cloudflare Pages project: `ai-linux-station`

## Status saat ini

Dashboard dan konfigurasi dasar Codespaces sudah disiapkan. Hermes Agent dan 9Router belum dipasang otomatis; keduanya perlu dikonfigurasi dari terminal setelah Codespace dibuat.

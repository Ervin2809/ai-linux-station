# AI Linux Station

Dashboard web responsif untuk AI chat melalui 9Router dan terminal Linux sementara melalui GitHub Codespaces. Proyek ini terpisah dari repository AL-Store.

## Jalankan Codespaces

1. Buka [GitHub Codespaces](https://github.com/codespaces).
2. Pilih Codespace repo `Ervin2809/ai-linux-station`.
3. Setelah perubahan konfigurasi devcontainer, jalankan **Rebuild Container** sekali.
4. Tunggu setup selesai. Port `7681` (terminal), `20128` (dashboard 9Router), dan `20129` (relay API terbatas) akan diteruskan.
5. Dari terminal, jalankan `9router` jika belum berjalan.
6. Buka tab **Ports**. Port `7681` dan `20128` harus tetap **Private**. Port `20129` adalah satu-satunya port yang disetel **Public**: relay ini hanya meneruskan `GET /v1/models` dan `POST /v1/chat/completions`, bukan dashboard 9Router.

## Kunci keamanan 9Router

1. Masuk ke dashboard 9Router pada port `20128`.
2. Ganti password dashboard default jika belum diganti.
3. Buka **Settings → API Keys**, buat/salin API key.
4. Aktifkan opsi **Require API Key** untuk endpoint API. Jangan biarkan API tanpa autentikasi.
5. Jangan kirim API key ke chat, jangan masukkan ke HTML/JavaScript, dan jangan commit ke GitHub.

## Hubungkan domain Cloudflare Pages

Website `https://linux.vinzprostore.web.id` menggunakan Cloudflare Pages project `ai-linux-station`. Di Cloudflare Dashboard buka **Workers & Pages → ai-linux-station → Settings → Variables and Secrets → Production** lalu tambahkan:

| Nama | Jenis | Nilai |
| --- | --- | --- |
| `APP_PASSWORD` | Secret | Password pribadi untuk masuk ke chat website |
| `ROUTER_API_KEY` | Secret | API key dari Settings → API Keys di 9Router |
| `ROUTER_BASE_URL` | Variable | `https://<nama-codespace>-20129.app.github.dev/v1` |

Untuk nilai `ROUTER_BASE_URL`, buka tab **Ports** Codespaces, klik kanan port `20129`, pilih **Copy Local Address** atau **Open in Browser**, lalu ambil URL HTTPS-nya dan tambahkan `/v1`. Jangan gunakan URL port `20128`.

Setelah menyimpan variable/secret, lakukan redeploy Pages jika perubahan tidak langsung diterapkan. Buka `https://linux.vinzprostore.web.id`, pilih **AI Chat**, masukkan `APP_PASSWORD`, lalu kirim pesan.

## Batasan

- Chat website hanya dapat menjangkau 9Router saat Codespace hidup dan port relay `20129` tersedia.
- Codespaces dapat berhenti otomatis dan bukan server 24/7. Setelah Codespace berhenti, chat tidak dapat menjangkau 9Router sampai Codespace dinyalakan kembali.
- Port `20128` (dashboard) dan `7681` (terminal) jangan diubah menjadi Public.
- Port relay `20129` hanya membuka dua endpoint API yang diizinkan dan meneruskan Bearer API key ke 9Router. **Require API Key wajib aktif di 9Router.**
- API key dan password hanya disimpan sebagai Cloudflare Secrets, bukan di repository.
- Model dan penggunaan AI tetap mengikuti kuota/provider yang sudah dikonfigurasi di 9Router.

## Struktur

- `index.html`: dashboard dan antarmuka chat.
- `functions/api/chat.js`: backend Pages Function yang memeriksa password dan meneruskan chat ke 9Router.
- `.devcontainer/router-proxy.mjs`: relay terbatas untuk endpoint API 9Router.
- `.devcontainer/devcontainer.json`: konfigurasi Ubuntu Codespaces dan port.
- `.devcontainer/install-tools.sh`: pemasang utilitas, 9Router, Hermes, dan ttyd.
- `.devcontainer/start-terminal.sh`: menjalankan terminal dan relay API.

## Dashboard

- Live URL: https://linux.vinzprostore.web.id
- Cloudflare Pages project: `ai-linux-station`

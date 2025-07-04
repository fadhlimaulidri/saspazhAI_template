### STEP 6: README Ringkas
# File: README.md

```bash
# Jalankan di VPS
sudo apt install postgresql

# Jalankan docker
docker compose build
docker compose up

# Cek API (contoh):
curl -X POST http://localhost:3000/api/v1/messages \
  -H 'Content-Type: application/json' \
  -d '{"phone":"6281234567890", "message":"Halo dari Rails!"}'

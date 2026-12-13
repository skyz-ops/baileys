#!/bin/bash
# ========================================================
# Script Auto Upload Project ke GitHub (skyz-ops/baileys)
# ========================================================

# Warna untuk tampilan terminal
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Konfigurasi Tetap
REPO_URL="https://github.com/skyz-ops/baileys.git"
BRANCH="main"
COMMIT_MSG="Auto upload Baileys: $(date '+%Y-%m-%d %H:%M:%S')"

echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}  Mulai Upload ke: $REPO_URL ${NC}"
echo -e "${GREEN}=========================================${NC}"

# 1. Cek apakah Git sudah terinstall
if ! command -v git &> /dev/null; then
    echo -e "${RED}[ERROR] Git belum terinstall!${NC}"
    echo -e "Install dulu dengan perintah: sudo apt install git -y (VPS) atau pkg install git (Termux)"
    exit 1
fi

# 2. Cek apakah sedang berada di folder project yang benar
if [ ! -f "package.json" ]; then
    echo -e "${RED}[WARNING] File 'package.json' tidak ditemukan di folder ini.${NC}"
    echo -e "${YELLOW}Pastikan kamu menjalankan script ini di dalam folder 'Baileys-main'.${NC}"
    read -p "Lanjutkan saja? (y/n): " confirm
    if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
        echo -e "${RED}Dibatalkan.${NC}"
        exit 1
    fi
fi

# 3. Setup identitas Git (Ganti dengan email GitHub kamu)
# Jika kamu sudah pernah setting git config global, baris ini akan menimpanya (opsional)
git config --global user.name "skyz-ops"
git config --global user.email "email-kamu@gmail.com" # <--- GANTI EMAIL INI!

# 4. Pastikan file berat & zip tidak ikut terupload
echo -e "${YELLOW}[1/5] Memeriksa .gitignore...${NC}"
touch .gitignore # Buat jika belum ada

# Cek dan tambahkan aturan ke .gitignore jika belum ada
grep -qxF 'node_modules/' .gitignore || echo 'node_modules/' >> .gitignore
grep -qxF '*.zip' .gitignore || echo '*.zip' >> .gitignore
grep -qxF '.env' .gitignore || echo '.env' >> .gitignore
grep -qxF '*.log' .gitignore || echo '*.log' >> .gitignore

# 5. Inisialisasi Git
if [ ! -d ".git" ]; then
    echo -e "${YELLOW}[2/5] Inisialisasi repository Git baru...${NC}"
    git init
else
    echo -e "${YELLOW}[2/5] Repository Git sudah ada.${NC}"
fi

# 6. Tambahkan file dan Commit
echo -e "${YELLOW}[3/5] Menambahkan file...${NC}"
git add .

# Cek apakah ada perubahan sebelum commit
if git diff-index --quiet HEAD --; then
    echo -e "${YELLOW}Tidak ada perubahan file baru. Melanjutkan ke proses push...${NC}"
else
    echo -e "${YELLOW}[4/5] Melakukan commit...${NC}"
    git commit -m "$COMMIT_MSG"
fi

# 7. Set Branch dan Remote URL
git branch -M $BRANCH
if git remote | grep -q origin; then
    git remote set-url origin "$REPO_URL"
else
    git remote add origin "$REPO_URL"
fi

# 8. Push ke GitHub
echo -e "${YELLOW}[5/5] Mengunggah ke GitHub...${NC}"
echo -e "${YELLOW}CATATAN: Jika diminta password, masukkan Personal Access Token (PAT) GitHub kamu!${NC}"

git push -u origin $BRANCH

# 9. Selesai
if [ $? -eq 0 ]; then
    echo -e "${GREEN}=========================================${NC}"
    echo -e "${GREEN} ✅ BERHASIL! Project sudah di GitHub. ${NC}"
    echo -e "${GREEN} 🔗 Cek di: https://github.com/skyz-ops/baileys ${NC}"
    echo -e "${GREEN}=========================================${NC}"
else
    echo -e "${RED}❌ Gagal push. Periksa pesan error di atas.${NC}"
fi
#!/bin/bash
# PFX kalitlarini buzzish uchun avtomatlashtirilgan skript

echo "=== PFX Crack Tool ==="
echo "Muallif: [Sizning ismingiz]"
echo "Maqsad: Ta'lim va pentest uchun"
echo ""

# Papkani tekshirish
if [ ! -d "pfx_files" ]; then
    echo "[!] 'pfx_files' papkasi topilmadi"
    echo "[*] Iltimos, .pfx fayllaringizni 'pfx_files' papkasiga joylang"
    exit 1
fi

cd pfx_files

# Hash olish
echo "[*] Hash olish..."
for f in *.pfx; do
    pfx2john "$f" >> ../hashes.txt 2>/dev/null
done

# Wordlist yaratish (fayl nomlaridan)
echo "[*] Wordlist yaratish..."
ls *.pfx | sed 's/\.pfx$//' | grep -oP '[A-Za-z0-9]{6,}' | sort -u > ../wordlist.txt

# John bilan tekshirish
echo "[*] John bilan tekshirish..."
cd ..
john hashes.txt --wordlist=wordlist.txt

echo "[*] Natijalar:"
john hashes.txt --show

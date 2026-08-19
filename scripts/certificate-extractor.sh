#!/bin/bash
# Sertifikat ma'lumotlarini parolsiz olish skripti

echo "=== Certificate Extractor ==="
echo ""

if [ ! -d "pfx_files" ]; then
    echo "[!] 'pfx_files' papkasi topilmadi"
    exit 1
fi

cd pfx_files

echo "=== Sertifikat ma'lumotlari ==="
echo ""
echo "Fayl nomi | Egasi | Firma | STIR | Muddati"
echo "-----------|-------|-------|------|---------"

for f in *.pfx; do
    [ -f "$f" ] || continue
    
    # Sertifikat ma'lumotlarini olish
    info=$(openssl pkcs12 -in "$f" -nokeys -passin pass:"" 2>/dev/null | \
           openssl x509 -noout -subject -dates 2>/dev/null)
    
    if [ -n "$info" ]; then
        cn=$(echo "$info" | grep -oP 'CN=\K[^,]+' || echo "Noma'lum")
        o=$(echo "$info" | grep -oP 'O=\K[^,]+' || echo "Noma'lum")
        stir=$(echo "$info" | grep -oP '1\.2\.860\.3\.16\.1\.1=\K[^,]+' || echo "Noma'lum")
        end=$(echo "$info" | grep -oP 'notAfter=\K.*' || echo "Noma'lum")
        
        echo "$f | $cn | $o | $stir | $end"
    else
        echo "$f | [To'liq shifrlangan]"
    fi
done

cd ..

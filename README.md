# 🔐 White-Box Pentest: Buxgalteriya Firmasi

![Status](https://img.shields.io/badge/status-completed-success)
![Severity](https://img.shields.io/badge/highest%20severity-CRITICAL-red)
![License](https://img.shields.io/badge/license-MIT-blue)
![Tools](https://img.shields.io/badge/tools-Kali%20Linux%20%7C%20John%20the%20Ripper%20%7C%20OpenSSL-brightgreen)

## 📋 Umumiy ma'lumot

| Maydon | Qiymat |
|--------|--------|
| **Loyiha turi** | White-Box Penetration Testing |
| **Maqsad tizim** | Buxgalteriya firmasi ishchi kompyuteri |
| **Sana** | 2026 yil may |
| **Metodologiya** | PTES (Penetration Testing Execution Standard) |
| **Eng yuqori zaiflik** | CRITICAL |

## 🎯 Loyiha haqida

Ushbu loyiha buxgalteriya firmasining ishchi kompyuterida o'tkazilgan white-box pentest natijalarini o'z ichiga oladi. Tekshiruv davomida **elektron raqamli imzo kalitlari** bilan bog'liq jiddiy xavfsizlik zaifliklari aniqlandi.

## 📊 Asosiy natijalar


┌─────────────────────────────────────────────────────────┐
│ Jami kalitlar: 94 ta │
│ Paroli topilgan: 56 ta (60%) │
│ Paroli topilmagan: 38 ta (40%) │
│ Zaif parol andozalari: 8 xil │
│ Eng ko'p ishlatilgan: 10102020 (7 marta) │
└─────────────────────────────────────────────────────────┘

## 🛠 Ishlatilgan vositalar

| Vosita | Maqsadi |
|--------|---------|
| Kali Linux | Asosiy pentest OS |
| John the Ripper | Brute-force va hash cracking |
| pfx2john | .pfx fayllardan hash olish |
| OpenSSL | Sertifikat tahlili |
| Bash | Avtomatlashtirish |
| Python | Skript yozish |

## 📂 Repo tuzilishi
├── report/ # Batafsil hisobotlar
├── scripts/ # Ishlatilgan skriptlar
├── screenshots/ # Skrinshotlar joyi
├── methodology/ # Metodologiya
└── README.md # Siz shu yerdasiz


## 🚀 Boshlash

```bash
git clone https://github.com/cerberax/e-imzo_white-box_pentetst
cd e-imzo_white-box_pentetst
```

📖 Batafsil
To'liq hisobot

Anonymizatsiya qilingan topilmalar

Ishlatilgan skriptlar

Metodologiya

⚠️ Disclaimer
Ushbu repo faqat ta'lim va portfolio maqsadida yaratilgan. Barcha maxfiy ma'lumotlar (STIR, firma nomlari, shaxs F.I.Sh., parollar) olib tashlangan yoki *** bilan almashtirilgan. Pentest faqat yozma ruxsatnoma asosida amalga oshirilgan.

👤 Muallif
Kiberxavfsizlik mutaxassisi | Pentester | Red Team / Blue Team

GitHub | LinkedIn

🏷 Teglar
#cybersecurity #pentest #whitebox #kali-linux #john-the-ripper #pfx #openssl #bash #python #uzbekistan


---

### Fayl 2: `report/pentest-report.md`

```bash
cat > report/pentest-report.md << 'EOF'
# 🔐 White-Box Pentest — To'liq Hisobot

## 1. Kirish

Ushbu hisobot buxgalteriya firmasining ishchi kompyuterida o'tkazilgan white-box pentest natijalarini o'z ichiga oladi. Tekshiruv yozma ruxsatnoma asosida, belgilangan doirada amalga oshirilgan.

## 2. Metodologiya

### 2.1. Razvedka (Reconnaissance)

```bash
# Kompyuterda saqlangan ma'lumotlarni tekshirish
dir /s /b C:\*.pfx
dir /s /b C:\*.key
cmdkey /list
netsh wlan show profiles
```

2.2. Topilgan ma'lumotlar
```markdown
Ma'lumot	Tavsif
.pfx kalitlar	94 ta elektron imzo kaliti
RDP kredensiallari	Saqlangan ulanish ma'lumotlari
Brauzer parollari	Didox va bank tizimlari
Wi-Fi parollari	Saqlangan tarmoq parollari
```

3. Kalitlarni buzish jarayoni
3.1. Sertifikat ma'lumotlarini olish
```bash
for f in *.pfx; do
    openssl pkcs12 -in "$f" -nokeys -passin pass:"" 2>/dev/null | \
    openssl x509 -noout -subject -dates 2>/dev/null
done
```
3.2. Hash olish
```bash
for f in *.pfx; do
    pfx2john "$f" >> all_hashes.txt
done
```

3.3. Brute-force
```bash
john all_hashes.txt --wordlist=wordlist.txt
```

4. Natijalar
4.1. Parol andozalari
```markdown
Andoza	Soni	Foiz
DDMMYYYY	8	14%
8 xonali raqam	16	29%
AA10102020aa	5	9%
Aa123456aA	5	9%
12341234	3	5%
Yil (2025)	3	5%
Tasodifiy string	5	9%
Boshqa	11	20%
```
4.2. Umumiy statistika
Jami kalitlar: 94 ta

Paroli topilgan: 56 ta (60%)

To'liq ma'lumot: 45 ta

Faqat egasi: 11 ta

5. Zaifliklar
Kritik
```markdown
ID	Tavsif
Z-001	Zaif parol siyosati
Z-002	Markazlashtirilgan kalitlar ombori
Z-003	.pfx fayllarning himoyasiz saqlanishi
```
Yuqori
```markdown
ID	Tavsif
Z-004	Brauzerda saqlangan kredensiallar
Z-005	RDP parollari
Z-006	Wi-Fi parollari
```
6. Tavsiyalar
Barcha kalitlarni DSKey qurilmalariga qayta yuklash

Har bir kalit uchun noyob, murakkab parol (16+ belgi)

Brauzer parollarini o'chirish

2FA joriy etish

Parol menejeridan foydalanish

Xodimlar uchun kiberxavfsizlik treningi

7. Xulosa
Ushbu pentest natijasida jiddiy zaifliklar aniqlandi. Eng muhimi — bir nechta firmaning elektron imzo kalitlari zaif parollar bilan saqlanayotgani aniqlandi. Bu holat zanjirli reaksiya orqali o'nlab firmalarning moliyaviy xavfsizligiga tahdid soladi.

---
# e-imzo_white-box_pentetst

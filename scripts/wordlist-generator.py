#!/usr/bin/env python3
"""
Wordlist generator - PFX parollarini topish uchun
Fayl nomlaridan potensial parollarni ajratib oladi
"""

import os
import re
import sys

def generate_wordlist(directory):
    """Kalitlar papkasidan wordlist yaratish"""
    
    passwords = set()
    
    # Asosiy andozalar
    patterns = [
        r'\d{6,}',                    # 6+ raqam
        r'[A-Za-z0-9]{6,}',           # Harf va raqam kombinatsiyasi
        r'(?i)password|parol|admin',   # Keng tarqalgan so'zlar
        r'\d{2}\d{2}\d{4}',           # DDMMYYYY
    ]
    
    # Fayl nomlaridan olish
    for filename in os.listdir(directory):
        if filename.endswith('.pfx'):
            # Fayl nomidan raqamlar
            numbers = re.findall(r'\d+', filename)
            for num in numbers:
                passwords.add(num)
                passwords.add(num + num)  # Takrorlash
                passwords.add(num + "1234")
                passwords.add("1234" + num)
            
            # Fayl nomidan matn
            words = re.findall(r'[A-Za-z]{4,}', filename)
            for word in words:
                passwords.add(word)
                passwords.add(word.capitalize())
                passwords.add(word.upper())
                passwords.add(word + "1234")
                passwords.add("1234" + word)
    
    # Standart parollar
    common = [
        "123456", "12345678", "123456789", "1234567890",
        "1234", "1111", "0000", "password", "admin",
        "12341234", "10102020", "01012020", "20010101",
        "Aa123456aA", "AA10102020aa",
    ]
    passwords.update(common)
    
    # Wordlist'ni faylga yozish
    with open("wordlist.txt", "w") as f:
        for password in sorted(passwords):
            f.write(password + "\n")
    
    print(f"[+] {len(passwords)} ta parol wordlist.txt fayliga yozildi")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Ishlatish: python3 wordlist-generator.py <papka_manzili>")
        sys.exit(1)
    
    directory = sys.argv[1]
    if not os.path.isdir(directory):
        print(f"[!] {directory} papkasi topilmadi")
        sys.exit(1)
    
    generate_wordlist(directory)

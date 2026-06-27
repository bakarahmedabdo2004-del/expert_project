from pathlib import Path
path = Path('lib/app_translations.dart')
text = path.read_text(encoding='utf-8')
english_insert = "          'shop_pharmacy': 'Shop Pharmacy',\n"
arabic_insert = "          'shop_pharmacy': 'تسوق الصيدلية',\n"
if "'shop_now': 'Shop Now'" not in text:
    text = text.replace(english_insert, english_insert + "          'shop_now': 'Shop Now',\n          'medi_store': 'MediStore',\n")
if "'shop_now': 'تسوق الآن'" not in text:
    text = text.replace(arabic_insert, arabic_insert + "          'shop_now': 'تسوق الآن',\n          'medi_store': 'ميدي ستور',\n")
path.write_text(text, encoding='utf-8')
print('added' if "'shop_now': 'Shop Now'" in text else 'no change')

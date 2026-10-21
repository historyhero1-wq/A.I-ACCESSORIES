# 🚀 A.I Mobile Accessories — مکمل ڈیپلائمنٹ گائیڈ (Hostinger + Vercel)

یہ پروجیکٹ اب مکمل طور پر لائیو ڈیپلائمنٹ کے لیے 100% تیار اور ٹیسٹ شدہ ہے۔
اس گائیڈ کے مطابق چند منٹوں میں آپ کی ویب سائٹ بغیر کسی ایرر کے آن لائن ہو جائے گی۔

---

## 🗄️ مرحلہ 1: ڈیٹا بیس سیٹ اپ (Hostinger MySQL & phpMyAdmin)

1. **Hostinger کنٹرول پینل (hPanel) میں لاگ ان کریں:**
   - **Databases** > **Management** پر جائیں۔
   - نیا ڈیٹا بیس بنائیں (مثلاً نام: `u123456789_aimobile`, صارف: `u123456789_user`, ایک مضبوط پاس ورڈ رکھیں)۔
   - ڈیٹا بیس نام، یوزر نیم اور پاس ورڈ محفوظ کر لیں۔

2. **`database.sql` فائل امپورٹ کریں:**
   - Hostinger پر اسی ڈیٹا بیس کے سامنے **Enter phpMyAdmin** پر کلک کریں۔
   - اوپر مینو سے **Import** ٹیب پر کلک کریں۔
   - **Choose File** پر کلک کریں اور پروجیکٹ سے [`database.sql`](file:///c:/xampp/htdocs/abid%20bahi%20project/acceserios%20website/database.sql) سلیکٹ کریں۔
   - نیچے جا کر **Import / Go** بٹن دبائیں۔
   - تمام 17 ٹیبلز، 10 کیٹیگریز، 20 موبائل ایکسیسریز پروڈکٹس، بینرز، اسٹور سیٹنگز اور ایڈمن اکاؤنٹ بغیر کسی ایرر کے کامیابی سے امپورٹ ہو جائیں گے۔

---

## ⚙️ مرحلہ 2: بیک اینڈ اپلوڈ (Hostinger File Manager)

1. **Hostinger File Manager کھولیں:**
   - `public_html` فولڈر کے اندر جائیں۔
   - ایک نیا فولڈر بنائیں جس کا نام **`backend`** رکھیں (یا اگر آپ سب ڈومین `api.yourdomain.com` بنا رہے ہیں تو اس کے روٹ فولڈر میں جائیں)۔

2. **فائلیں اپلوڈ کریں:**
   - لوکل پروجیکٹ کے [`backend`](file:///c:/xampp/htdocs/abid%20bahi%20project/acceserios%20website/backend) فولڈر کی تمام فائلیں اور سب فولڈرز (`api`, `config`, `uploads`, `.htaccess`) Hostinger کے `backend` فولڈر میں اپلوڈ کر دیں۔

3. **ڈیٹا بیس کنکشن کنفیگر کریں:**
   - Hostinger پر `backend/config/` فولڈر میں جائیں۔
   - وہاں [`db_config.php.example`](file:///c:/xampp/htdocs/abid%20bahi%20project/acceserios%20website/backend/config/db_config.php.example) فائل کا نام بدل کر **`db_config.php`** رکھ دیں۔
   - اس فائل کو ایڈٹ کر کے اپنے Hostinger ڈیٹا بیس کی تفصیلات لکھ دیں:
     ```php
     <?php
     return [
         'host' => 'localhost',
         'db_name' => 'u123456789_aimobile', // آپ کا Hostinger DB Name
         'username' => 'u123456789_user',     // آپ کا Hostinger DB Username
         'password' => 'YourStrongPassword',   // آپ کا پاس ورڈ
     ];
     ```
   - سیو کر دیں۔

4. **ٹیسٹ کریں:**
   - براؤزر میں کھولیں: `https://yourdomain.com/backend/api/ping.php`
   - اسکرین پر یہ رسپانس آنا چاہیے: `{"ok":true,"message":"backend/api is reachable"}`
   - اور `https://yourdomain.com/backend/api/index.php?path=products` پر پروڈکٹس کا ڈیٹا نظر آئے گا۔

---

## 🌐 مرحلہ 3: فرنٹ اینڈ ڈیپلائمنٹ (Vercel)

1. **GitHub پر اپلوڈ کریں:**
   - اپنے پروجیکٹ کے `Frontend` فولڈر کو GitHub ڈپازٹری میں پش کریں (یا روٹ ڈپازٹری میں رکھیں)۔
2. **Vercel ڈیش بورڈ پر جائیں:**
   - **Add New...** > **Project** پر کلک کریں۔
   - ڈپازٹری سلیکٹ کریں اور Root Directory میں **`Frontend`** منتخب کریں۔
   - **Environment Variables** سیکشن کھولیں اور یہ متغیر شامل کریں:
     - **Key:** `VITE_API_BASE_URL`
     - **Value:** `https://yourdomain.com/backend/api` (اپنا اصلی Hostinger بیک اینڈ ایڈریس لکھیں، بغیر آخری سلیش کے)
3. **Deploy بٹن دبائیں:**
   - چند سیکنڈز میں فرنٹ اینڈ کامیابی سے بن جائے گا اور Vercel URL مل جائے گا۔
4. **کسٹم ڈومین جوڑیں:**
   - Vercel پروجیکٹ میں **Settings** > **Domains** میں جائیں۔
   - اپنا ڈومین لکھیں (مثلاً `aimobile.com` یا `www.aimobile.com`) اور Hostinger DNS میں Vercel کے دیے گئے CNAME / A Records شامل کر دیں۔

---

## 🛡️ مرحلہ 4: ایڈمن پینل ڈیپلائمنٹ (Vercel)

1. **Vercel پر نیا پراجیکٹ ایڈ کریں:**
   - Root Directory میں **`admin_side`** منتخب کریں۔
   - **Environment Variables** میں شامل کریں:
     - **Key:** `VITE_API_BASE_URL`
     - **Value:** `https://yourdomain.com/backend/api`
2. **Deploy بٹن دبائیں:**
   - بلڈ 100% مکمل ہو جائے گی۔
3. **کسٹم ڈومین جوڑیں:**
   - مثلاً سب ڈومین: `admin.yourdomain.com` شامل کریں۔
4. **ایڈمن لاگ ان کی تفصیلات (Default SuperAdmin):**
   - **ای میل:** `rims@gmail.com` (یا `admin@aimobileaccessories.com`)
   - **پاس ورڈ:** `55105510`

---

## 🔒 سیکیورٹی اور ہیک اٹیک پروٹیکشن سمری

ویب سائٹ میں مکمل ملٹی لیئر سیکیورٹی لاگو کی جا چکی ہے:

1. **SQL Injection پروٹیکشن:**
   - تمام کوئریز PDO Prepared Statements کے ساتھ چلتی ہیں۔
   - `PDO::ATTR_EMULATE_PREPARES => false` نافذ ہے جس سے SQL انجیکشن کا خطرہ صفر ہے۔
2. **CORS & Preflight کنٹرول:**
   - تمام کراس اوریجن ریکویسٹس، کسٹم ڈومینز اور Vercel ڈومینز باحفاظت سپورٹڈ ہیں۔
   - براؤزر پری فلائٹ (OPTIONS) 204 اسٹیٹس کے ساتھ فوری کلیئر ہوتی ہے۔
3. **ویب شیل اور فائل اپلوڈ پروٹیکشن:**
   - اپلوڈ ہینڈلر میں ایکسٹینشن اور اصل بائنری MIME-Type (`getimagesize`) دونوں چیک کیے جاتے ہیں۔
   - `uploads/.htaccess` میں تمام اسکرپٹ ایکزیکیوشن (`.php`, `.phar`, `.sh` وغیرہ) بلاک ہے۔
4. **کنفیگریشن فائر وال:**
   - `config/.htaccess` کے ذریعے ڈیٹا بیس کی فائلز براہِ راست براؤزر سے کھولنے کی کوشش پر 403 Forbidden ملتا ہے۔
5. **سیکیورٹی ہیڈرز:**
   - `X-Content-Type-Options: nosniff` (MIME sniffing بلاک)
   - `X-Frame-Options: SAMEORIGIN` (Clickjacking سے حفاظت)
   - `X-XSS-Protection: 1; mode=block` (کراس سائٹ اسکرپٹنگ بلاک)
   - `Referrer-Policy: strict-origin-when-cross-origin`

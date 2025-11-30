# 🚀 دليل الإعداد والتشغيل - منصة ثمور

## 📋 المتطلبات الأساسية

قبل البدء، تأكد من تثبيت:

- **PHP** >= 8.2
- **Composer** (مدير حزم PHP)
- **Node.js** >= 18.x و **npm** (لتشغيل Vue.js)
- **SQLite** (أو MySQL/PostgreSQL إذا أردت)

---

## 🔧 خطوات الإعداد

### 1. استنساخ المشروع
```bash
cd C:\Users\lenovo\farmer_project
```

### 2. تثبيت حزم PHP
```bash
composer install
```

### 3. تثبيت حزم JavaScript
```bash
npm install
```

### 4. إعداد ملف البيئة

انسخ ملف `.env.example` إلى `.env`:
```bash
copy .env.example .env
```

### 5. توليد مفتاح التطبيق
```bash
php artisan key:generate
```

### 6. إنشاء قاعدة البيانات

المشروع يستخدم SQLite بشكل افتراضي. تأكد من وجود ملف `database.sqlite`:
```bash
# الملف موجود بالفعل في: database/database.sqlite
```

إذا كنت تريد استخدام MySQL/PostgreSQL، قم بتحديث ملف `.env`:
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=farmer_project
DB_USERNAME=root
DB_PASSWORD=your_password
```

### 7. تشغيل Migrations
```bash
php artisan migrate
```

### 8. (اختياري) تشغيل Seeders لبيانات تجريبية
```bash
php artisan db:seed
```

---

## 🏃 تشغيل المشروع

### طريقة 1: تشغيل كل شيء معاً (مستحسن)

استخدم الأمر التالي لتشغيل الخادم و Vite معاً:
```bash
composer dev
```

هذا سيشغل:
- Laravel server على `http://localhost:8000`
- Vite dev server للـ Vue.js
- Queue worker
- Laravel Pail للـ logs

### طريقة 2: تشغيل كل جزء بشكل منفصل

#### تشغيل Laravel Server
في Terminal جديد:
```bash
php artisan serve
```
سيعمل على: `http://localhost:8000`

#### تشغيل Vite (Vue.js)
في Terminal ثانٍ:
```bash
npm run dev
```

#### (اختياري) تشغيل Queue Worker
في Terminal ثالث:
```bash
php artisan queue:work
```

---

## 🌐 الوصول إلى التطبيق

بعد تشغيل المشروع:

1. افتح المتصفح واذهب إلى: `http://localhost:8000`
2. سيتم تحميل تطبيق Vue.js SPA تلقائياً
3. ابدأ بتسجيل الدخول أو إنشاء حساب جديد

---

## 👤 حسابات تجريبية (إذا قمت بتشغيل Seeder)

### مدير النظام (Admin)
- **Email:** admin@example.com
- **Password:** password

### مزارع (Farmer)
- **Email:** farmer@example.com
- **Password:** password

### استشاري (Consultant)
- **Email:** consultant@example.com
- **Password:** password

---

## 🧪 اختبار API

### 1. تسجيل الدخول
```bash
curl -X POST http://localhost:8000/api/login \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{"email":"admin@example.com","password":"password"}'
```

### 2. جلب بيانات المستخدم
```bash
curl -X GET http://localhost:8000/api/user \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Accept: application/json"
```

### 3. جلب لوحة التحكم
```bash
curl -X GET http://localhost:8000/api/dashboard \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Accept: application/json"
```

---

## 🔧 أوامر مفيدة

### تنظيف Cache
```bash
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

### إنشاء مستخدم جديد يدوياً
```bash
php artisan tinker
```
ثم في tinker:
```php
use App\Models\User;
use Illuminate\Support\Facades\Hash;

User::create([
    'name' => 'محمد أحمد',
    'email' => 'test@example.com',
    'password' => Hash::make('password'),
    'phone' => '967771234567',
    'city' => 'صنعاء',
    'address' => 'حي السلام',
    'role' => 'admin',
    'is_active' => true
]);
```

### عرض جميع المسارات
```bash
php artisan route:list
```

### عرض المسارات الخاصة بـ API فقط
```bash
php artisan route:list --path=api
```

---

## 🐛 حل المشاكل الشائعة

### مشكلة: "Class 'Laravel\Sanctum\HasApiTokens' not found"
```bash
composer install
php artisan config:clear
```

### مشكلة: "SQLSTATE[HY000]: General error: 1 no such table: users"
```bash
php artisan migrate:fresh --seed
```

### مشكلة: "npm run dev" لا يعمل
```bash
rm -rf node_modules package-lock.json
npm install
npm run dev
```

### مشكلة: "419 Page Expired" عند تسجيل الدخول
تأكد من أن ملف `app.blade.php` يحتوي على CSRF token:
```html
<meta name="csrf-token" content="{{ csrf_token() }}">
```

### مشكلة: "Cross-Origin Request Blocked"
أضف في ملف `.env`:
```env
SANCTUM_STATEFUL_DOMAINS=localhost:8000,127.0.0.1:8000
SESSION_DOMAIN=localhost
```

---

## 📦 بناء المشروع للإنتاج

### 1. بناء ملفات Vue.js
```bash
npm run build
```

### 2. تحسين Laravel
```bash
php artisan config:cache
php artisan route:cache
php artisan view:cache
composer install --optimize-autoloader --no-dev
```

### 3. تعطيل Debug Mode
في ملف `.env`:
```env
APP_ENV=production
APP_DEBUG=false
```

---

## 🌍 نشر المشروع

### متطلبات الاستضافة

- **PHP** >= 8.2
- **Composer**
- **Node.js** (لبناء ملفات Vue)
- **Database** (MySQL/PostgreSQL/SQLite)
- **SSL Certificate** (مستحسن لـ HTTPS)

### خطوات النشر

1. ارفع الملفات إلى السيرفر
2. قم بتشغيل:
   ```bash
   composer install --optimize-autoloader --no-dev
   npm install
   npm run build
   php artisan migrate --force
   php artisan config:cache
   php artisan route:cache
   php artisan view:cache
   ```
3. تأكد من أن المجلدات التالية قابلة للكتابة:
   - `storage/`
   - `bootstrap/cache/`
4. وجّه document root إلى مجلد `public/`

---

## 📱 ربط تطبيق Flutter

### 1. تحديث Base URL في Flutter
```dart
class ApiService {
  static const String baseUrl = 'https://your-domain.com/api';
}
```

### 2. قراءة التوثيق الكامل
اطلع على ملف: `FLUTTER_API_COMPLETE_DOCUMENTATION.md`

### 3. اختبار API من Flutter
استخدم أمثلة الكود الموجودة في التوثيق

---

## 📚 ملفات مهمة للمراجعة

- `routes/api.php` - جميع مسارات API
- `app/Http/Controllers/` - Controllers
- `app/Models/` - Models
- `database/migrations/` - جداول قاعدة البيانات
- `resources/js/` - ملفات Vue.js
- `FLUTTER_API_COMPLETE_DOCUMENTATION.md` - توثيق API الكامل

---

## ✅ قائمة التحقق

- [ ] تثبيت PHP >= 8.2
- [ ] تثبيت Composer
- [ ] تثبيت Node.js
- [ ] تشغيل `composer install`
- [ ] تشغيل `npm install`
- [ ] نسخ `.env.example` إلى `.env`
- [ ] تشغيل `php artisan key:generate`
- [ ] تشغيل `php artisan migrate`
- [ ] تشغيل `npm run dev` أو `composer dev`
- [ ] الوصول إلى `http://localhost:8000`

---

## 🤝 الدعم

في حال وجود أي مشاكل:

1. راجع ملف logs: `storage/logs/laravel.log`
2. راجع console المتصفح (F12)
3. تأكد من أن جميع الخدمات تعمل (Laravel + Vite)

---

## 🎉 ملاحظات نهائية

- المشروع يستخدم **Vue 3** مع **Composition API**
- **Pinia** لإدارة الحالة (State Management)
- **Vue Router** للتوجيه (Routing)
- **Laravel Sanctum** للمصادقة (Authentication)
- **Tailwind CSS** للتنسيق

**نتمنى لك تجربة تطوير ممتعة! 🚀**

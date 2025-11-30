# 🌾 منصة ثمور - Thamor Platform

<p align="center">
  <img src="https://img.shields.io/badge/Laravel-12-FF2D20?style=for-the-badge&logo=laravel&logoColor=white" alt="Laravel">
  <img src="https://img.shields.io/badge/Vue.js-3-4FC08D?style=for-the-badge&logo=vue.js&logoColor=white" alt="Vue.js">
  <img src="https://img.shields.io/badge/API-Ready-00D8FF?style=for-the-badge" alt="API Ready">
  <img src="https://img.shields.io/badge/Flutter-Compatible-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter Compatible">
</p>

## 📋 نظرة عامة

**منصة ثمور** هي منصة زراعية متكاملة تربط المزارعين والمستشارين الزراعيين والمستخدمين من خلال نظام شامل لإدارة المزارع والمحاصيل والمزادات والخدمات اللوجستية.

### 🎯 الميزات الرئيسية

- ✅ **إدارة المزارعين والمزارع** - نظام شامل لإدارة بيانات المزارعين ومزارعهم
- ✅ **تتبع المحاصيل** - متابعة المحاصيل من الزراعة حتى الحصاد
- ✅ **طلبات التقييم** - طلب تقييمات استشارية للمزارع والمحاصيل
- ✅ **تقارير استشارية** - تقارير مفصلة من المستشارين الزراعيين
- ✅ **نظام المزادات** - مزادات إلكترونية للمنتجات الزراعية
- ✅ **خدمات لوجستية** - إدارة خدمات النقل والتخزين والتوزيع
- ✅ **لوحة تحكم شاملة** - إحصائيات وتحليلات تفصيلية
- ✅ **API RESTful كامل** - جاهز للربط مع تطبيقات الموبايل (Flutter)

---

## 🏗️ البنية التقنية

### Backend
- **Laravel 12** - PHP Framework
- **Laravel Sanctum** - API Authentication
- **SQLite/MySQL** - Database
- **RESTful API** - 50+ endpoints

### Frontend
- **Vue.js 3** - Progressive JavaScript Framework
- **Vue Router** - Client-side Routing
- **Pinia** - State Management
- **Tailwind CSS** - Utility-first CSS

### المزيد
- **Vite** - Build Tool
- **Axios** - HTTP Client
- **Chart.js** - Data Visualization

---

## 🚀 البدء السريع

### المتطلبات الأساسية

- PHP >= 8.2
- Composer
- Node.js >= 18.x
- npm

### التثبيت

```bash
# 1. استنساخ المشروع
cd C:\Users\lenovo\farmer_project

# 2. تثبيت حزم PHP
composer install

# 3. تثبيت حزم JavaScript
npm install

# 4. إعداد ملف البيئة
copy .env.example .env
php artisan key:generate

# 5. إنشاء قاعدة البيانات وتشغيل Migrations
php artisan migrate

# 6. (اختياري) إضافة بيانات تجريبية
php artisan db:seed

# 7. تشغيل المشروع
composer dev
# أو بشكل منفصل:
# php artisan serve    (Terminal 1)
# npm run dev         (Terminal 2)
```

### الوصول إلى التطبيق

افتح المتصفح وانتقل إلى: `http://localhost:8000`

---

## 👥 الحسابات التجريبية

بعد تشغيل `php artisan db:seed`:

| الدور | البريد الإلكتروني | كلمة المرور |
|-------|-------------------|--------------|
| مدير النظام | admin@thamor.com | admin123 |
| مزارع | farmer@thamor.com | farmer123 |
| استشاري | consultant@thamor.com | consultant123 |
| مستخدم | user@thamor.com | user123 |
| خدمات لوجستية | logistics@thamor.com | logistics123 |

---

## 📱 API Documentation

### نظرة سريعة

**Base URL:** `http://your-domain.com/api`

**Headers:**
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json",
  "Authorization": "Bearer {token}"
}
```

### أمثلة على الطلبات

#### تسجيل الدخول
```bash
curl -X POST http://localhost:8000/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@thamor.com","password":"admin123"}'
```

#### جلب بيانات المستخدم
```bash
curl -X GET http://localhost:8000/api/user \
  -H "Authorization: Bearer YOUR_TOKEN"
```

#### جلب Dashboard
```bash
curl -X GET http://localhost:8000/api/dashboard \
  -H "Authorization: Bearer YOUR_TOKEN"
```

### التوثيق الكامل

للحصول على توثيق API الشامل (100+ endpoint)، راجع:
📄 **[FLUTTER_API_COMPLETE_DOCUMENTATION.md](FLUTTER_API_COMPLETE_DOCUMENTATION.md)**

---

## 📂 هيكل المشروع

```
farmer_project/
├── app/
│   ├── Http/Controllers/     # API Controllers
│   └── Models/               # Eloquent Models
├── database/
│   ├── migrations/           # Database Migrations
│   └── seeders/              # Data Seeders
├── resources/
│   ├── js/                   # Vue.js Application
│   │   ├── components/       # Vue Components (33)
│   │   ├── stores/           # Pinia Stores
│   │   └── router/           # Vue Router
│   └── views/                # Blade Templates
├── routes/
│   ├── api.php              # API Routes
│   └── web.php              # Web Routes
└── public/                   # Public Assets
```

---

## 🔐 المصادقة (Authentication)

المشروع يستخدم **Laravel Sanctum** للمصادقة:

1. المستخدم يسجل الدخول ويحصل على Token
2. Token يُستخدم في جميع الطلبات المحمية
3. Token يُحفظ في localStorage (Web) أو Secure Storage (Mobile)

```javascript
// مثال: تسجيل الدخول في Vue.js
const login = async (email, password) => {
  const response = await axios.post('/api/login', { email, password });
  const token = response.data.token;
  localStorage.setItem('token', token);
  axios.defaults.headers.common['Authorization'] = `Bearer ${token}`;
};
```

---

## 🎨 واجهة المستخدم

المشروع يحتوي على **Vue.js SPA** كاملة مع:

- ✅ **33 Vue Component** جاهزة
- ✅ **Dashboard** مع إحصائيات تفاعلية
- ✅ **CRUD interfaces** لجميع الموارد
- ✅ **Responsive Design** متوافق مع الموبايل
- ✅ **RTL Support** دعم اللغة العربية

---

## 📱 الربط مع Flutter

### 1. إعداد API Client

```dart
class ApiService {
  static const String baseUrl = 'http://your-domain.com/api';
  
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );
    return json.decode(response.body);
  }
}
```

### 2. قراءة التوثيق الكامل

📄 **[FLUTTER_API_COMPLETE_DOCUMENTATION.md](FLUTTER_API_COMPLETE_DOCUMENTATION.md)** - يحتوي على:
- تفاصيل جميع endpoints (50+)
- أمثلة طلبات واستجابات
- أمثلة كود Flutter كاملة
- معالجة الأخطاء
- أفضل الممارسات

---

## 🛠️ التطوير

### الأوامر المفيدة

```bash
# تنظيف Cache
php artisan cache:clear
php artisan config:clear
php artisan route:clear

# عرض جميع المسارات
php artisan route:list

# عرض مسارات API فقط
php artisan route:list --path=api

# إنشاء Controller جديد
php artisan make:controller NewController

# إنشاء Model جديد
php artisan make:model NewModel -m

# بناء ملفات Vue للإنتاج
npm run build
```

### إضافة Endpoint جديد

1. أضف Route في `routes/api.php`:
   ```php
   Route::get('/new-endpoint', [Controller::class, 'method']);
   ```

2. أضف Method في Controller:
   ```php
   public function method() {
       return response()->json(['data' => 'value']);
   }
   ```

3. وثّق في `FLUTTER_API_COMPLETE_DOCUMENTATION.md`

---

## 📚 الملفات المهمة

### للبدء
- 📘 **[SETUP_AND_RUN_GUIDE.md](SETUP_AND_RUN_GUIDE.md)** - دليل الإعداد والتشغيل
- 📗 **[PROJECT_COMPLETE_SUMMARY.md](PROJECT_COMPLETE_SUMMARY.md)** - ملخص المشروع الكامل

### للتطوير
- 📄 **[FLUTTER_API_COMPLETE_DOCUMENTATION.md](FLUTTER_API_COMPLETE_DOCUMENTATION.md)** - توثيق API
- 📄 **routes/api.php** - مسارات API
- 📂 **app/Http/Controllers/** - Controllers

### للنشر
- 📄 **.env.example** - مثال على ملف البيئة
- 📄 **vite.config.js** - إعدادات البناء

---

## 🧪 الاختبار

### اختبار API

```bash
# باستخدام curl
curl -X GET http://localhost:8000/api/dashboard \
  -H "Authorization: Bearer YOUR_TOKEN"

# باستخدام Postman
# استورد Collection من التوثيق
```

### اختبار Vue.js

```bash
# تشغيل dev server
npm run dev

# فتح Vue DevTools في المتصفح
```

---

## 📊 الإحصائيات

- ✅ **50+ API Endpoints** جاهزة
- ✅ **18 Database Tables**
- ✅ **11 Controllers**
- ✅ **9 Models** مع علاقات كاملة
- ✅ **33 Vue Components**
- ✅ **4 User Roles** (Admin, Farmer, Consultant, User)
- ✅ **1500+ lines** من التوثيق

---

## 🔒 الأمان

- ✅ **Laravel Sanctum** - Token-based Authentication
- ✅ **CSRF Protection** - حماية من CSRF
- ✅ **Password Hashing** - تشفير كلمات المرور
- ✅ **Validation** - التحقق من البيانات المدخلة
- ✅ **Middleware Protection** - حماية المسارات

---

## 🌍 النشر للإنتاج

### 1. تحسين Laravel

```bash
composer install --optimize-autoloader --no-dev
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

### 2. بناء Vue.js

```bash
npm run build
```

### 3. إعدادات البيئة

```env
APP_ENV=production
APP_DEBUG=false
APP_URL=https://your-domain.com
```

### 4. متطلبات الاستضافة

- PHP >= 8.2
- Composer
- Node.js (لبناء الملفات)
- Database (MySQL/PostgreSQL/SQLite)
- SSL Certificate (مستحسن)

---

## 🤝 المساهمة

نرحب بالمساهمات! للمساهمة:

1. Fork المشروع
2. أنشئ branch جديد (`git checkout -b feature/amazing-feature`)
3. Commit التغييرات (`git commit -m 'Add amazing feature'`)
4. Push إلى Branch (`git push origin feature/amazing-feature`)
5. افتح Pull Request

---

## 📞 الدعم

إذا واجهت أي مشاكل:

1. راجع **[SETUP_AND_RUN_GUIDE.md](SETUP_AND_RUN_GUIDE.md)**
2. راجع logs في `storage/logs/laravel.log`
3. افتح Issue على GitHub

---

## 📄 الترخيص

هذا المشروع مرخص تحت [MIT License](https://opensource.org/licenses/MIT).

---

## 🌟 شكر خاص

- [Laravel](https://laravel.com) - Backend Framework
- [Vue.js](https://vuejs.org) - Frontend Framework
- [Tailwind CSS](https://tailwindcss.com) - CSS Framework

---

<p align="center">
  <strong>🌾 منصة ثمور - Connecting Farmers with Technology 🌾</strong>
</p>

<p align="center">
  Made with ❤️ by the Thamor Team
</p>

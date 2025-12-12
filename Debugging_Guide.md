# 🔍 دليل تشخيص وحل الأخطاء - منصة ثمور

## 📚 جدول المحتويات
1. [أنواع الأخطاء](#أنواع-الأخطاء)
2. [أدوات التشخيص](#أدوات-التشخيص)
3. [أخطاء Backend (Laravel)](#أخطاء-backend-laravel)
4. [أخطاء Frontend (Vue.js)](#أخطاء-frontend-vuejs)
5. [أخطاء قاعدة البيانات](#أخطاء-قاعدة-البيانات)
6. [الأخطاء الشائعة وحلولها](#الأخطاء-الشائعة-وحلولها)
7. [خطوات التشخيص المنهجية](#خطوات-التشخيص-المنهجية)

---

## 🎯 أنواع الأخطاء

### 1. أخطاء Backend (Laravel)
- **الموقع**: `storage/logs/laravel.log`
- **الأسباب**: مشاكل في Controllers, Models, Routes, Validation
- **الأعراض**: صفحة بيضاء، خطأ 500، API لا يستجيب

### 2. أخطاء Frontend (Vue.js)
- **الموقع**: Browser Console (F12)
- **الأسباب**: JavaScript errors, API calls failed, Component errors
- **الأعراض**: صفحة لا تحمل، أزرار لا تعمل، بيانات لا تظهر

### 3. أخطاء قاعدة البيانات
- **الموقع**: `storage/logs/laravel.log`
- **الأسباب**: SQL errors, Migration errors, Foreign key constraints
- **الأعراض**: خطأ عند الحفظ، بيانات لا تظهر

### 4. أخطاء الشبكة (Network)
- **الموقع**: Browser Network Tab (F12 → Network)
- **الأسباب**: API endpoint غير موجود، CORS, Authentication
- **الأعراض**: 404, 401, 403, 500 errors

---

## 🛠️ أدوات التشخيص

### 1. Browser Developer Tools (F12)

#### Console Tab
```
استخدامه: عرض أخطاء JavaScript
الموقع: F12 → Console
ما تبحث عنه:
  - رسائل حمراء (Errors)
  - رسائل صفراء (Warnings)
  - رسائل زرقاء (Info)
```

**مثال على خطأ:**
```javascript
Uncaught TypeError: Cannot read property 'name' of undefined
  at UserList.vue:347
```

**التشخيص:**
- الملف: `resources/js/components/Users/UserList.vue`
- السطر: 347
- المشكلة: محاولة الوصول لـ `name` من object غير موجود

**الحل:**
```javascript
// قبل:
console.log(user.name);

// بعد:
console.log(user?.name || 'N/A');
```

---

#### Network Tab
```
استخدامه: مراقبة طلبات API
الموقع: F12 → Network
ما تبحث عنه:
  - Status Code (200 = نجاح، 404 = غير موجود، 500 = خطأ في السيرفر)
  - Response (البيانات المرجعة)
  - Request Payload (البيانات المرسلة)
```

**مثال على تحليل خطأ:**
```
Request URL: http://localhost:8000/api/users/5
Request Method: PUT
Status Code: 422 Unprocessable Entity

Response:
{
  "message": "The email has already been taken.",
  "errors": {
    "email": ["The email has already been taken."]
  }
}
```

**التشخيص:**
- المشكلة: البريد الإلكتروني مستخدم مسبقاً
- الملف المتعلق: `app/Http/Controllers/UserController.php`
- الحل: تغيير البريد أو إزالة validation

---

### 2. Laravel Logs

**الموقع:**
```
storage/logs/laravel.log
```

**كيفية القراءة:**
```
[2025-12-12 07:00:00] local.ERROR: SQLSTATE[23000]: Integrity constraint violation: 1062 Duplicate entry 'test@example.com' for key 'users_email_unique' 
{"exception":"[object] (Illuminate\\Database\\QueryException(code: 23000): 
SQLSTATE[23000]: Integrity constraint violation: 1062 Duplicate entry 'test@example.com' for key 'users_email_unique' 
at C:\\Users\\lenovo\\farmer_project\\app\\Http\\Controllers\\UserController.php:62)
```

**التحليل:**
1. **التاريخ والوقت**: `[2025-12-12 07:00:00]`
2. **نوع الخطأ**: `local.ERROR`
3. **رسالة الخطأ**: `Duplicate entry 'test@example.com'`
4. **الملف**: `UserController.php`
5. **السطر**: `62`

---

### 3. Vue DevTools

**التثبيت:**
```
Chrome Extension: Vue.js devtools
```

**الاستخدام:**
- عرض Components
- فحص State (Pinia stores)
- مراقبة Events

---

## 🔴 أخطاء Backend (Laravel)

### خطأ 1: Route Not Found (404)

**الرسالة:**
```
404 | Not Found
```

**الأسباب:**
1. الـ route غير معرف في `routes/api.php` أو `routes/web.php`
2. الـ URL خاطئ
3. الـ method خاطئ (GET بدلاً من POST)

**التشخيص:**
```bash
# عرض جميع الـ routes
php artisan route:list

# البحث عن route معين
php artisan route:list | grep users
```

**الحل:**
```php
// في routes/api.php
Route::get('/users', [UserController::class, 'index']);
```

---

### خطأ 2: Method Not Allowed (405)

**الرسالة:**
```
405 | Method Not Allowed
```

**السبب:**
- استخدام method خاطئ (مثلاً GET بدلاً من POST)

**الحل:**
```javascript
// تأكد من استخدام الـ method الصحيح
// خطأ:
axios.get('/api/users', userData);

// صحيح:
axios.post('/api/users', userData);
```

---

### خطأ 3: Validation Error (422)

**الرسالة:**
```json
{
  "message": "The name field is required.",
  "errors": {
    "name": ["The name field is required."]
  }
}
```

**الملف المتعلق:**
```
app/Http/Controllers/[Controller].php
```

**التشخيص:**
1. افتح الـ Controller
2. ابحث عن `validate()` method
3. تحقق من الـ rules

**مثال:**
```php
// في UserController.php
$validated = $request->validate([
    'name' => 'required|string|max:255',  // ← هنا المشكلة
    'email' => 'required|email',
]);
```

**الحل:**
- تأكد من إرسال جميع الحقول المطلوبة
- أو غيّر الـ rule من `required` إلى `sometimes`

---

### خطأ 4: Unauthenticated (401)

**الرسالة:**
```json
{
  "message": "Unauthenticated."
}
```

**السبب:**
- لم يتم إرسال الـ token
- الـ token منتهي الصلاحية
- الـ token خاطئ

**التشخيص:**
```javascript
// في Browser Console
console.log(localStorage.getItem('token'));
```

**الحل:**
```javascript
// تأكد من إرسال الـ token
axios.defaults.headers.common['Authorization'] = `Bearer ${token}`;
```

---

### خطأ 5: Forbidden (403)

**الرسالة:**
```json
{
  "message": "This action is unauthorized."
}
```

**السبب:**
- المستخدم ليس لديه الصلاحية

**الملفات المتعلقة:**
```
app/Http/Middleware/EnsureAdminRole.php
app/Http/Middleware/EnsureFarmerRole.php
app/Http/Middleware/EnsureBuyerRole.php
```

**الحل:**
```php
// تحقق من الـ role في قاعدة البيانات
SELECT id, name, email, role FROM users WHERE email = 'user@example.com';
```

---

### خطأ 6: Internal Server Error (500)

**الرسالة:**
```
500 | Server Error
```

**التشخيص:**
1. افتح `storage/logs/laravel.log`
2. ابحث عن آخر خطأ
3. اقرأ الـ stack trace

**مثال:**
```
ErrorException: Undefined variable $user in file 
C:\Users\lenovo\farmer_project\app\Http\Controllers\UserController.php:85
```

**الحل:**
```php
// تأكد من تعريف المتغير
$user = User::find($id);
if (!$user) {
    return response()->json(['error' => 'User not found'], 404);
}
```

---

## 🔵 أخطاء Frontend (Vue.js)

### خطأ 1: Cannot read property of undefined

**الرسالة:**
```
Uncaught TypeError: Cannot read property 'name' of undefined
```

**السبب:**
- محاولة الوصول لخاصية من object غير موجود

**الملف:**
```
resources/js/components/[Component].vue
```

**الحل:**
```javascript
// قبل:
<div>{{ user.name }}</div>

// بعد:
<div>{{ user?.name || 'N/A' }}</div>
```

---

### خطأ 2: Component not found

**الرسالة:**
```
[Vue warn]: Failed to resolve component: UserList
```

**السبب:**
- الـ component غير مسجل
- مسار الـ import خاطئ

**الملف:**
```
resources/js/router/index.js
```

**الحل:**
```javascript
// تأكد من الـ import
import UserList from '../components/Users/UserList.vue';
```

---

### خطأ 3: Pinia Store Error

**الرسالة:**
```
Error: [🍍]: getActivePinia was called with no active Pinia
```

**السبب:**
- الـ Pinia store غير مهيأ

**الملف:**
```
resources/js/app.js
```

**الحل:**
```javascript
import { createPinia } from 'pinia';
const pinia = createPinia();
app.use(pinia);
```

---

### خطأ 4: Axios Network Error

**الرسالة:**
```
Error: Network Error
```

**الأسباب:**
1. الـ backend غير يعمل
2. الـ URL خاطئ
3. CORS issue

**التشخيص:**
```bash
# تحقق من أن Laravel يعمل
php artisan serve

# تحقق من الـ URL
console.log(axios.defaults.baseURL);
```

---

## 🗄️ أخطاء قاعدة البيانات

### خطأ 1: Table doesn't exist

**الرسالة:**
```
SQLSTATE[42S02]: Base table or view not found: 1146 Table 'database.users' doesn't exist
```

**الحل:**
```bash
php artisan migrate
```

---

### خطأ 2: Column not found

**الرسالة:**
```
SQLSTATE[42S22]: Column not found: 1054 Unknown column 'buyer_type'
```

**الحل:**
```bash
# تشغيل migration معينة
php artisan migrate --path=database/migrations/2025_12_11_000001_add_buyer_type_to_users_table.php
```

---

### خطأ 3: Duplicate entry

**الرسالة:**
```
SQLSTATE[23000]: Integrity constraint violation: 1062 Duplicate entry 'test@example.com'
```

**السبب:**
- محاولة إدخال بريد إلكتروني مكرر

**الحل:**
- تغيير البريد
- أو حذف السجل القديم

---

## 🔧 الأخطاء الشائعة وحلولها

### 1. صفحة بيضاء فارغة

**التشخيص:**
```
1. افتح Browser Console (F12)
2. ابحث عن أخطاء JavaScript
3. تحقق من Network tab
```

**الحلول المحتملة:**
```bash
# مسح الـ cache
npm run build
php artisan config:clear
php artisan cache:clear

# إعادة تشغيل الخوادم
Ctrl+C (لإيقاف npm run dev)
npm run dev
```

---

### 2. التعديل لا يعمل

**التشخيص:**
```
1. افتح Network tab
2. اضغط على زر الحفظ
3. انظر للـ request
4. تحقق من الـ response
```

**الملفات المتعلقة:**
```
resources/js/components/Users/UserList.vue  (Frontend)
resources/js/stores/users.js                (Store)
app/Http/Controllers/UserController.php     (Backend)
```

**الحل:**
```javascript
// تحقق من أن البيانات ترسل بشكل صحيح
console.log('Sending data:', userData);
```

---

### 3. الفلترة لا تعمل

**التشخيص:**
```
1. افتح Console
2. تحقق من الـ params المرسلة
```

**الملفات المتعلقة:**
```
resources/js/components/Users/UserList.vue  (Frontend)
app/Http/Controllers/UserController.php     (Backend - index method)
```

**الحل:**
```javascript
// تأكد من إرسال الـ params
const params = {
  search: searchQuery.value,
  role: roleFilter.value,
  is_active: statusFilter.value
};
console.log('Filter params:', params);
```

---

### 4. الصور لا تظهر

**الأسباب:**
1. المسار خاطئ
2. الملف غير موجود
3. صلاحيات المجلد

**الحل:**
```bash
# تأكد من وجود المجلد
mkdir public/storage
php artisan storage:link
```

---

## 📊 خطوات التشخيص المنهجية

### الخطوة 1: تحديد نوع الخطأ
```
□ هل الخطأ في الصفحة (Frontend)?
□ هل الخطأ في API (Backend)?
□ هل الخطأ في قاعدة البيانات?
```

### الخطوة 2: جمع المعلومات
```
□ افتح Browser Console (F12)
□ افتح Network Tab
□ افتح storage/logs/laravel.log
□ سجل رسالة الخطأ بالكامل
```

### الخطوة 3: تحديد الملف المتعلق
```
□ اقرأ الـ stack trace
□ ابحث عن اسم الملف
□ ابحث عن رقم السطر
```

### الخطوة 4: فحص الكود
```
□ افتح الملف
□ اذهب للسطر المحدد
□ اقرأ الكود المحيط
□ ابحث عن المتغيرات غير المعرفة
```

### الخطوة 5: التجربة والإصلاح
```
□ جرب الحل المقترح
□ أعد تحميل الصفحة
□ تحقق من النتيجة
□ إذا لم يعمل، جرب حل آخر
```

---

## 🎓 نصائح للتشخيص الفعال

### 1. استخدم console.log بكثرة
```javascript
console.log('User data:', user);
console.log('API response:', response.data);
console.log('Current state:', this.users);
```

### 2. تحقق من الـ Network Tab دائماً
```
- انظر للـ Status Code
- اقرأ الـ Response
- تحقق من الـ Request Payload
```

### 3. اقرأ رسائل الخطأ بعناية
```
- الرسالة تخبرك بالمشكلة بالضبط
- اسم الملف موجود في الرسالة
- رقم السطر موجود في الرسالة
```

### 4. ابحث في Google
```
- انسخ رسالة الخطأ
- ابحث في Google
- اقرأ الحلول المقترحة
```

### 5. استخدم Git للتراجع
```bash
# إذا كان كل شيء يعمل قبل التعديل
git status
git diff
git checkout -- filename.php
```

---

## 📁 هيكل الملفات المهمة

### Backend (Laravel)
```
app/
├── Http/
│   ├── Controllers/      ← منطق الـ API
│   └── Middleware/       ← التحقق من الصلاحيات
├── Models/               ← نماذج قاعدة البيانات
routes/
├── api.php              ← مسارات الـ API
└── web.php              ← مسارات الموقع
storage/logs/
└── laravel.log          ← سجل الأخطاء
```

### Frontend (Vue.js)
```
resources/js/
├── components/          ← مكونات Vue
├── stores/              ← Pinia stores
├── router/              ← Vue Router
└── app.js               ← نقطة البداية
```

---

## ✅ قائمة التحقق السريعة

عند حدوث خطأ، تحقق من:

```
□ Browser Console (F12 → Console)
□ Network Tab (F12 → Network)
□ Laravel Log (storage/logs/laravel.log)
□ الخوادم تعمل (php artisan serve & npm run dev)
□ قاعدة البيانات متصلة
□ الـ token موجود (localStorage.getItem('token'))
□ الـ URL صحيح
□ الـ method صحيح (GET/POST/PUT/DELETE)
□ البيانات المرسلة صحيحة
□ الصلاحيات صحيحة
```

---

## 🚀 الخلاصة

**تذكر دائماً:**
1. ✅ اقرأ رسالة الخطأ بعناية
2. ✅ استخدم Browser DevTools
3. ✅ تحقق من Laravel Logs
4. ✅ استخدم console.log
5. ✅ ابحث في Google
6. ✅ لا تخف من التجربة!

**الأخطاء طبيعية وجزء من التطوير. كل خطأ فرصة للتعلم!** 💪

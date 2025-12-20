# 🚨 دليل حل المشاكل السريع - Laravel API

> **للرجوع السريع عند مواجهة مشكلة**

---

## 📋 **جدول المشاكل الشائعة**

| # | المشكلة | الحل السريع |
|---|---------|-------------|
| 1 | Field doesn't have a default value | [👉 اذهب](#1-field-doesnt-have-a-default-value) |
| 2 | Unauthenticated | [👉 اذهب](#2-unauthenticated) |
| 3 | This action is unauthorized | [👉 اذهب](#3-this-action-is-unauthorized) |
| 4 | Column not found | [👉 اذهب](#4-column-not-found) |
| 5 | Too Many Attempts | [👉 اذهب](#5-too-many-attempts) |
| 6 | Class not found | [👉 اذهب](#6-class-not-found) |
| 7 | Route not found | [👉 اذهب](#7-route-not-found) |
| 8 | CSRF token mismatch | [👉 اذهب](#8-csrf-token-mismatch) |
| 9 | Call to undefined method | [👉 اذهب](#9-call-to-undefined-method) |
| 10 | Trying to get property of non-object | [👉 اذهب](#10-trying-to-get-property-of-non-object) |
| 11 | SQLSTATE Connection refused | [👉 اذهب](#11-sqlstate-connection-refused) |
| 12 | The given data was invalid | [👉 اذهب](#12-the-given-data-was-invalid) |
| 13 | Model not found | [👉 اذهب](#13-model-not-found) |
| 14 | Undefined variable | [👉 اذهب](#14-undefined-variable) |
| 15 | Maximum execution time exceeded | [👉 اذهب](#15-maximum-execution-time-exceeded) |

---

## 🔧 **الحلول التفصيلية**

### 1. Field doesn't have a default value

**الرسالة الكاملة:**
```
SQLSTATE[HY000]: General error: 1364 Field 'body' doesn't have a default value
```

**السبب:**
حقل في قاعدة البيانات مطلوب (`NOT NULL`) ولم يتم إرسال قيمة له

**الحل:**

```php
// ✅ الحل 1: أرسل القيمة
Notification::create([
    'title' => 'العنوان',
    'body' => 'المحتوى',  // أضف القيمة المفقودة
]);

// ✅ الحل 2: اجعل الحقل nullable
// أنشئ migration جديد
php artisan make:migration make_body_nullable_in_notifications_table

// في الـ migration
Schema::table('notifications', function (Blueprint $table) {
    $table->text('body')->nullable()->change();
});

php artisan migrate
```

---

### 2. Unauthenticated

**الرسالة:**
```json
{
    "message": "Unauthenticated."
}
```

**السبب:**
- لم يتم إرسال Token
- Token خاطئ أو منتهي

**الحل:**

```bash
# 1. تحقق من الـ Headers في Postman
Authorization: Bearer YOUR_TOKEN_HERE

# 2. احصل على token جديد
POST /api/login
Body:
{
    "email": "user@example.com",
    "password": "password"
}

# 3. تحقق من صلاحية الـ Token
php artisan tinker
>>> $user = User::find(1);
>>> $user->tokens;
```

---

### 3. This action is unauthorized

**الرسالة:**
```json
{
    "message": "This action is unauthorized."
}
```

**السبب:**
المستخدم ليس لديه الصلاحية المطلوبة

**الحل:**

```bash
# 1. تحقق من دور المستخدم
php artisan tinker
>>> $user = User::find(1);
>>> $user->role;

# 2. غير الدور إذا لزم الأمر
>>> $user->update(['role' => 'buyer']);

# 3. تحقق من الـ middleware في routes/api.php
Route::middleware(['role:buyer'])->group(function () {
    // تأكد أن المستخدم لديه role = 'buyer'
});
```

---

### 4. Column not found

**الرسالة:**
```
SQLSTATE[42S22]: Column not found: 1054 Unknown column 'image_url'
```

**السبب:**
العمود غير موجود في قاعدة البيانات

**الحل:**

```bash
# 1. أنشئ migration جديد
php artisan make:migration add_image_url_to_products_table

# 2. في الـ migration
public function up()
{
    Schema::table('products', function (Blueprint $table) {
        $table->string('image_url')->nullable();
    });
}

# 3. نفذ الـ migration
php artisan migrate

# 4. تحقق من الأعمدة
php artisan tinker
>>> Schema::getColumnListing('products');
```

---

### 5. Too Many Attempts

**الرسالة:**
```json
{
    "message": "Too Many Attempts."
}
```

**السبب:**
تجاوزت حد الطلبات (Rate Limiting)

**الحل:**

```php
// في routes/api.php
// عدل الـ throttle
Route::middleware(['throttle:1000,1'])->group(function () {
    // زد الرقم من 60 إلى 1000
});

// أو انتظر دقيقة وحاول مرة أخرى
```

---

### 6. Class not found

**الرسالة:**
```
Class 'App\Http\Controllers\ProductController' not found
```

**السبب:**
- الملف غير موجود
- خطأ في الـ namespace
- لم يتم تحديث autoload

**الحل:**

```bash
# 1. تحقق من وجود الملف
ls app/Http/Controllers/ProductController.php

# 2. تحقق من الـ namespace في الملف
namespace App\Http\Controllers;

# 3. حدث autoload
composer dump-autoload

# 4. امسح الـ cache
php artisan config:clear
php artisan cache:clear
```

---

### 7. Route not found

**الرسالة:**
```json
{
    "message": "The route api/products could not be found."
}
```

**السبب:**
الـ route غير معرف أو خطأ في الـ URL

**الحل:**

```bash
# 1. اعرض جميع الـ routes
php artisan route:list

# 2. ابحث عن الـ route المطلوب
php artisan route:list | grep products

# 3. تحقق من routes/api.php
Route::get('/products', [ProductController::class, 'index']);

# 4. امسح الـ cache
php artisan route:clear
```

---

### 8. CSRF token mismatch

**الرسالة:**
```
CSRF token mismatch
```

**السبب:**
تحاول استخدام API routes من المتصفح مباشرة

**الحل:**

```php
// ✅ استخدم API routes (routes/api.php)
// هذه لا تحتاج CSRF token

// ❌ لا تستخدم web routes (routes/web.php) للـ API
```

---

### 9. Call to undefined method

**الرسالة:**
```
Call to undefined method App\Models\Product::getImageUrl()
```

**السبب:**
الدالة غير موجودة أو خطأ في الاسم

**الحل:**

```php
// تحقق من اسم الدالة
// ✅ صحيح
$product->image_url;  // accessor

// ❌ خطأ
$product->getImageUrl();  // لا تستدعي accessor مباشرة

// تحقق من وجود الـ accessor في Model
public function getImageUrlAttribute()
{
    return $this->getFirstMedia('products')?->getUrl();
}
```

---

### 10. Trying to get property of non-object

**الرسالة:**
```
Trying to get property 'name' of non-object
```

**السبب:**
المتغير `null` وتحاول الوصول لخاصية فيه

**الحل:**

```php
// ❌ خطأ
$product = Product::find($id);
echo $product->name;  // إذا لم يوجد، سيكون null

// ✅ صحيح - الطريقة 1
$product = Product::findOrFail($id);  // يرمي exception إذا لم يوجد

// ✅ صحيح - الطريقة 2
$product = Product::find($id);
if ($product) {
    echo $product->name;
}

// ✅ صحيح - الطريقة 3 (PHP 8+)
echo $product?->name;  // null-safe operator
```

---

### 11. SQLSTATE Connection refused

**الرسالة:**
```
SQLSTATE[HY000] [2002] Connection refused
```

**السبب:**
لا يمكن الاتصال بقاعدة البيانات

**الحل:**

```bash
# 1. تحقق من أن MySQL يعمل
# في Windows
services.msc  # ابحث عن MySQL

# 2. تحقق من .env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=your_database
DB_USERNAME=root
DB_PASSWORD=your_password

# 3. امسح الـ config cache
php artisan config:clear

# 4. اختبر الاتصال
php artisan tinker
>>> DB::connection()->getPdo();
```

---

### 12. The given data was invalid

**الرسالة:**
```json
{
    "message": "The given data was invalid.",
    "errors": {
        "email": ["The email field is required."]
    }
}
```

**السبب:**
فشل الـ validation

**الحل:**

```php
// اقرأ الـ errors بعناية
// أرسل البيانات المطلوبة بالشكل الصحيح

// مثال
{
    "email": "user@example.com",  // مطلوب
    "password": "password123"      // مطلوب
}

// تحقق من الـ validation rules في Controller
$request->validate([
    'email' => 'required|email',
    'password' => 'required|min:8',
]);
```

---

### 13. Model not found

**الرسالة:**
```
No query results for model [App\Models\Product] 1
```

**السبب:**
السجل غير موجود في قاعدة البيانات

**الحل:**

```bash
# 1. تحقق من وجود السجل
php artisan tinker
>>> Product::find(1);

# 2. اعرض جميع السجلات
>>> Product::all();

# 3. أنشئ سجل تجريبي
>>> Product::create([
...     'name' => 'منتج تجريبي',
...     'price' => 100,
...     'seller_id' => 1,
... ]);
```

---

### 14. Undefined variable

**الرسالة:**
```
Undefined variable $product
```

**السبب:**
المتغير غير معرف

**الحل:**

```php
// تحقق من تعريف المتغير قبل استخدامه

// ❌ خطأ
public function show($id)
{
    return response()->json($product);  // $product غير معرف
}

// ✅ صحيح
public function show($id)
{
    $product = Product::findOrFail($id);
    return response()->json($product);
}
```

---

### 15. Maximum execution time exceeded

**الرسالة:**
```
Maximum execution time of 30 seconds exceeded
```

**السبب:**
الكود يأخذ وقت طويل جداً

**الحل:**

```php
// 1. زد الوقت المسموح
set_time_limit(300);  // 5 دقائق

// 2. استخدم Eager Loading
// ❌ بطيء
$products = Product::all();
foreach ($products as $product) {
    echo $product->seller->name;
}

// ✅ سريع
$products = Product::with('seller')->get();
foreach ($products as $product) {
    echo $product->seller->name;
}

// 3. استخدم pagination
Product::paginate(15);  // بدلاً من all()

// 4. استخدم chunk للبيانات الكبيرة
Product::chunk(100, function ($products) {
    foreach ($products as $product) {
        // معالجة
    }
});
```

---

## 🛠️ **أوامر Artisan المفيدة**

```bash
# عرض جميع الـ routes
php artisan route:list

# عرض الـ routes مع فلترة
php artisan route:list | grep products

# مسح الـ cache
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear

# إعادة تحميل autoload
composer dump-autoload

# عرض حالة الـ migrations
php artisan migrate:status

# التراجع عن آخر migration
php artisan migrate:rollback

# إعادة تشغيل جميع الـ migrations
php artisan migrate:fresh

# إنشاء controller
php artisan make:controller ProductController --resource

# إنشاء model مع migration
php artisan make:model Product -m

# إنشاء resource
php artisan make:resource ProductResource

# فتح tinker
php artisan tinker

# عرض قائمة الأوامر
php artisan list
```

---

## ✅ **Checklist عند حدوث مشكلة**

```
□ هل قرأت رسالة الخطأ بعناية؟
□ هل بحثت عن ملفاتك في الـ trace (app/)?
□ هل فتحت الملف وذهبت للسطر المحدد؟
□ هل تحققت من قاعدة البيانات؟
□ هل تحققت من الـ .env؟
□ هل مسحت الـ cache؟
□ هل جربت في Postman/Tinker؟
□ هل تحققت من الـ logs (storage/logs/)?
□ هل بحثت عن الخطأ في Google؟
□ هل قرأت التوثيق الرسمي؟
```

---

## 📊 **رسائل الأخطاء ومعانيها**

| الرسالة | المعنى | الحل المحتمل |
|---------|--------|--------------|
| `SQLSTATE[HY000]` | خطأ في قاعدة البيانات | تحقق من الـ query والـ migration |
| `SQLSTATE[42S22]` | عمود غير موجود | أنشئ migration للعمود |
| `SQLSTATE[23000]` | انتهاك قيد (Constraint) | تحقق من الـ foreign keys |
| `QueryException` | خطأ في استعلام SQL | تحقق من الـ query |
| `ModelNotFoundException` | سجل غير موجود | استخدم `findOrFail()` |
| `AuthenticationException` | فشل المصادقة | تحقق من الـ token |
| `AuthorizationException` | لا يوجد صلاحية | تحقق من الـ role/permissions |
| `ValidationException` | فشل التحقق | تحقق من البيانات المرسلة |
| `MethodNotAllowedHttpException` | Method خاطئ | تحقق من GET/POST/PUT/DELETE |
| `NotFoundHttpException` | Route غير موجود | تحقق من الـ URL |

---

## 🔍 **كيف تبحث عن حل؟**

### **1. في Google:**
```
laravel [نص الخطأ]

مثال:
laravel field doesn't have a default value
```

### **2. في Stack Overflow:**
```
[laravel] [نص الخطأ]

مثال:
[laravel] unauthenticated sanctum
```

### **3. في التوثيق الرسمي:**
```
https://laravel.com/docs/[الموضوع]

مثال:
https://laravel.com/docs/validation
```

---

## 💡 **نصائح ذهبية**

1. ✅ **اقرأ رسالة الخطأ بعناية** - معظم الأخطاء واضحة
2. ✅ **ابحث في ملفاتك فقط** - تجاهل `vendor/`
3. ✅ **استخدم Tinker للاختبار السريع**
4. ✅ **امسح الـ cache دائماً** بعد التعديلات
5. ✅ **استخدم Postman** لاختبار الـ API
6. ✅ **اقرأ الـ logs** في `storage/logs/laravel.log`
7. ✅ **استخدم `dd()`** للتحقق من القيم
8. ✅ **Google هو صديقك** - معظم المشاكل محلولة
9. ✅ **اقرأ التوثيق** - Laravel documentation ممتاز
10. ✅ **لا تخف من الأخطاء** - هي فرصة للتعلم!

---

**🎯 تذكر:** كل خطأ هو فرصة لتعلم شيء جديد!

---

*آخر تحديث: 2025-12-20*

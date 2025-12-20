# 📚 دليل Laravel API الشامل - للمبتدئين والمحترفين

> **الهدف:** فهم كيفية عمل Laravel API من الألف إلى الياء، وكيفية حل المشاكل بنفسك

---

## 📑 **جدول المحتويات**

1. [فهم بنية Laravel API](#1-فهم-بنية-laravel-api)
2. [التحكم في API Response](#2-التحكم-في-api-response)
3. [قراءة وفهم رسائل الأخطاء](#3-قراءة-وفهم-رسائل-الأخطاء)
4. [حل المشاكل الشائعة](#4-حل-المشاكل-الشائعة)
5. [أدوات التطوير والاختبار](#5-أدوات-التطوير-والاختبار)
6. [Best Practices](#6-best-practices)

---

## 1. فهم بنية Laravel API

### 🎯 **دورة حياة الـ Request (Request Lifecycle)**

```
المستخدم يرسل Request
    ↓
1. Routes (routes/api.php) - تحديد المسار
    ↓
2. Middleware - التحقق من الصلاحيات
    ↓
3. Controller - معالجة الطلب
    ↓
4. Model - التعامل مع قاعدة البيانات
    ↓
5. Response - إرجاع النتيجة
    ↓
المستخدم يستقبل Response
```

---

### 📁 **الملفات الأساسية وأدوارها**

#### **1. Routes (`routes/api.php`)**
**الدور:** تعريف الـ endpoints (المسارات)

```php
// مثال
Route::get('/products', [ProductController::class, 'index']);
Route::post('/orders', [OrderController::class, 'store']);
```

**متى تعدله:**
- عند إضافة endpoint جديد
- عند تغيير المسار
- عند إضافة middleware

---

#### **2. Controllers (`app/Http/Controllers/`)**
**الدور:** معالجة منطق الأعمال (Business Logic)

```php
class ProductController extends Controller
{
    public function index()
    {
        // 1. جلب البيانات
        $products = Product::all();
        
        // 2. إرجاع الاستجابة
        return response()->json($products);
    }
}
```

**متى تعدله:**
- عند تغيير منطق العمل
- عند تخصيص الـ response
- عند إضافة validation

---

#### **3. Models (`app/Models/`)**
**الدور:** التعامل مع قاعدة البيانات وتنسيق البيانات

```php
class Product extends Model
{
    // الحقول القابلة للتعبئة
    protected $fillable = ['name', 'price'];
    
    // الحقول المخفية
    protected $hidden = ['password'];
    
    // الحقول المضافة
    protected $appends = ['image_url'];
    
    // العلاقات
    public function seller()
    {
        return $this->belongsTo(User::class);
    }
}
```

**متى تعدله:**
- عند تغيير شكل البيانات في الـ response
- عند إضافة علاقات (relationships)
- عند إضافة حقول محسوبة (accessors)

---

#### **4. Migrations (`database/migrations/`)**
**الدور:** تعريف بنية قاعدة البيانات

```php
Schema::create('products', function (Blueprint $table) {
    $table->id();
    $table->string('name');
    $table->decimal('price', 8, 2);
    $table->timestamps();
});
```

**متى تعدله:**
- عند إضافة جدول جديد
- عند تعديل بنية الجدول
- **⚠️ لا تعدل migration قديم، أنشئ migration جديد**

---

#### **5. Middleware (`app/Http/Middleware/`)**
**الدور:** التحقق من الصلاحيات قبل الوصول للـ Controller

```php
// في routes/api.php
Route::middleware(['auth:sanctum', 'role:buyer'])->group(function () {
    Route::post('/orders', [OrderController::class, 'store']);
});
```

**أنواع Middleware الشائعة:**
- `auth:sanctum` - التحقق من تسجيل الدخول
- `role:buyer` - التحقق من الدور
- `throttle:60,1` - تحديد عدد الطلبات

---

## 2. التحكم في API Response

### 🎨 **الطرق المختلفة للتحكم في الـ Response**

#### **الطريقة 1: في Model - باستخدام `$hidden`**

```php
// app/Models/Product.php

class Product extends Model
{
    // إخفاء هذه الحقول من JSON
    protected $hidden = [
        'password',
        'remember_token',
        'created_at',
        'updated_at',
    ];
}
```

**النتيجة:**
```json
{
    "id": 1,
    "name": "موز"
    // لن تظهر created_at و updated_at
}
```

**متى تستخدمها:** عندما تريد إخفاء حقول من **جميع** الـ responses

---

#### **الطريقة 2: في Model - باستخدام `$visible`**

```php
class Product extends Model
{
    // عرض هذه الحقول فقط
    protected $visible = ['id', 'name', 'price'];
}
```

**النتيجة:**
```json
{
    "id": 1,
    "name": "موز",
    "price": 900
    // لن يظهر أي شيء آخر
}
```

**⚠️ تحذير:** لا تستخدم `$visible` و `$hidden` معاً!

---

#### **الطريقة 3: في Model - باستخدام `$appends`**

```php
class Product extends Model
{
    // إضافة حقول جديدة
    protected $appends = ['image_url', 'is_available'];
    
    // Accessor للصورة
    public function getImageUrlAttribute()
    {
        return $this->getFirstMedia('products')?->getUrl();
    }
    
    // Accessor للتوفر
    public function getIsAvailableAttribute()
    {
        return $this->quantity > 0;
    }
}
```

**النتيجة:**
```json
{
    "id": 1,
    "name": "موز",
    "image_url": "http://localhost/storage/1/image.jpg",
    "is_available": true
}
```

**متى تستخدمها:** عندما تريد إضافة حقول محسوبة أو مشتقة

---

#### **الطريقة 4: في Controller - تخصيص يدوي**

```php
public function show($id)
{
    $product = Product::findOrFail($id);
    
    return response()->json([
        'id' => $product->id,
        'name' => $product->name,
        'image_url' => $product->image_url,
    ]);
}
```

**متى تستخدمها:** عندما تريد تخصيص response لـ endpoint محدد فقط

---

#### **الطريقة 5: باستخدام `only()` و `except()`**

```php
public function show($id)
{
    $product = Product::findOrFail($id);
    
    // عرض حقول محددة فقط
    return response()->json(
        $product->only(['id', 'name', 'price'])
    );
    
    // أو: عرض كل شيء ماعدا
    return response()->json(
        $product->except(['created_at', 'updated_at'])
    );
}
```

---

#### **الطريقة 6: API Resources (للمشاريع الكبيرة)**

**1. إنشاء Resource:**
```bash
php artisan make:resource ProductResource
```

**2. تعريف الـ Resource:**
```php
// app/Http/Resources/ProductResource.php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class ProductResource extends JsonResource
{
    public function toArray($request)
    {
        return [
            'id' => $this->id,
            'name' => $this->name,
            'price' => $this->price,
            'image_url' => $this->image_url,
            'seller' => [
                'id' => $this->seller->id,
                'name' => $this->seller->name,
            ],
        ];
    }
}
```

**3. استخدامه في Controller:**
```php
use App\Http\Resources\ProductResource;

public function show($id)
{
    $product = Product::findOrFail($id);
    return new ProductResource($product);
}

// للمجموعات
public function index()
{
    $products = Product::all();
    return ProductResource::collection($products);
}
```

---

### 📊 **جدول مقارنة الطرق**

| الطريقة | المكان | التأثير | المرونة | الاستخدام |
|---------|--------|---------|---------|-----------|
| `$hidden` | Model | جميع الـ endpoints | قليلة | إخفاء دائم |
| `$visible` | Model | جميع الـ endpoints | قليلة | عرض محدد دائم |
| `$appends` | Model | جميع الـ endpoints | متوسطة | حقول محسوبة |
| تخصيص يدوي | Controller | endpoint واحد | عالية | تخصيص خاص |
| `only()/except()` | Controller | endpoint واحد | عالية | تخصيص سريع |
| API Resource | Resource Class | حسب الاستخدام | عالية جداً | مشاريع كبيرة |

---

## 3. قراءة وفهم رسائل الأخطاء

### 🔍 **كيف تقرأ Stack Trace**

عندما يحدث خطأ، Laravel يعطيك **Stack Trace** - وهو تتبع للخطوات التي أدت للخطأ

#### **مثال على خطأ:**

```json
{
    "message": "SQLSTATE[HY000]: General error: 1364 Field 'body' doesn't have a default value",
    "exception": "Illuminate\\Database\\QueryException",
    "file": "C:\\Users\\lenovo\\farmer_project\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php",
    "line": 824,
    "trace": [
        {
            "file": "C:\\Users\\lenovo\\farmer_project\\app\\Http\\Controllers\\OrderController.php",
            "line": 87,
            "function": "create",
            "class": "App\\Models\\Notification",
            "type": "::"
        }
    ]
}
```

---

### 📖 **كيف تقرأ الخطأ - خطوة بخطوة:**

#### **1. اقرأ الرسالة الرئيسية (`message`)**

```
"message": "SQLSTATE[HY000]: General error: 1364 Field 'body' doesn't have a default value"
```

**الترجمة:**
- `SQLSTATE[HY000]` - خطأ في قاعدة البيانات
- `Field 'body' doesn't have a default value` - الحقل `body` مطلوب ولم يتم إرساله

**الاستنتاج:** هناك حقل `body` في جدول ما لم يتم تعبئته

---

#### **2. اقرأ نوع الخطأ (`exception`)**

```
"exception": "Illuminate\\Database\\QueryException"
```

**أنواع الأخطاء الشائعة:**

| النوع | المعنى | السبب المحتمل |
|-------|--------|---------------|
| `QueryException` | خطأ في استعلام قاعدة البيانات | حقل مفقود، نوع بيانات خاطئ |
| `ModelNotFoundException` | لم يتم العثور على السجل | ID غير موجود |
| `AuthenticationException` | فشل المصادقة | Token خاطئ أو منتهي |
| `ValidationException` | فشل التحقق من البيانات | بيانات غير صحيحة |
| `AuthorizationException` | لا يوجد صلاحية | المستخدم ليس لديه إذن |

---

#### **3. ابحث عن الملف الخاص بك في الـ Trace**

```json
"trace": [
    {
        "file": "C:\\Users\\lenovo\\farmer_project\\app\\Http\\Controllers\\OrderController.php",
        "line": 87,
        "function": "create",
        "class": "App\\Models\\Notification"
    }
]
```

**كيف تقرأها:**
- `file` - الملف الذي حدث فيه الخطأ
- `line` - رقم السطر
- `function` - الدالة التي تم استدعاؤها
- `class` - الكلاس المستخدم

**⚠️ تجاهل الملفات في `vendor/`** - هذه ملفات Laravel الداخلية

**✅ ركز على الملفات في `app/`** - هذا هو الكود الخاص بك

---

#### **4. افتح الملف واذهب للسطر المحدد**

```php
// OrderController.php - السطر 87
Notification::create([
    'user_id' => $product->seller_id,
    'type' => 'new_order',
    'title' => 'طلب جديد',
    'message' => "لديك طلب جديد...",  // ❌ الخطأ هنا!
    'data' => json_encode([...])
]);
```

**المشكلة:** استخدام `'message'` بدلاً من `'body'`

---

### 🛠️ **خطوات حل الخطأ:**

```
1. اقرأ رسالة الخطأ بعناية
    ↓
2. حدد نوع الخطأ (Database, Auth, Validation, etc.)
    ↓
3. ابحث في الـ trace عن ملفاتك (في app/)
    ↓
4. افتح الملف واذهب للسطر المحدد
    ↓
5. افحص الكود وقارنه بقاعدة البيانات/التوقعات
    ↓
6. صحح الخطأ
    ↓
7. اختبر مرة أخرى
```

---

## 4. حل المشاكل الشائعة

### ❌ **المشكلة 1: Field doesn't have a default value**

**الرسالة:**
```
Field 'body' doesn't have a default value
```

**السبب:**
- الحقل مطلوب في قاعدة البيانات (`NOT NULL`)
- لم يتم إرسال قيمة له

**الحل:**

**خيار 1: أرسل القيمة**
```php
Notification::create([
    'title' => 'عنوان',
    'body' => 'المحتوى',  // ✅ إضافة القيمة
]);
```

**خيار 2: اجعل الحقل nullable في قاعدة البيانات**
```php
// في migration جديد
Schema::table('notifications', function (Blueprint $table) {
    $table->text('body')->nullable()->change();
});
```

---

### ❌ **المشكلة 2: Unauthenticated**

**الرسالة:**
```
{
    "message": "Unauthenticated."
}
```

**السبب:**
- لم يتم إرسال Token
- Token خاطئ أو منتهي

**الحل:**

**1. تحقق من الـ Headers:**
```
Authorization: Bearer YOUR_TOKEN_HERE
```

**2. تحقق من صلاحية الـ Token:**
```php
// في Postman أو أي API client
GET /api/user
Headers:
    Authorization: Bearer 1|abcd1234...
```

**3. احصل على token جديد:**
```php
POST /api/login
Body:
{
    "email": "user@example.com",
    "password": "password"
}
```

---

### ❌ **المشكلة 3: This action is unauthorized**

**الرسالة:**
```
{
    "message": "This action is unauthorized."
}
```

**السبب:**
- المستخدم ليس لديه الصلاحية المطلوبة
- Middleware `role:buyer` يمنع الوصول

**الحل:**

**1. تحقق من دور المستخدم:**
```php
// في tinker
php artisan tinker
>>> $user = User::find(1);
>>> $user->role;
=> "farmer"  // يجب أن يكون "buyer"
```

**2. غير الدور إذا لزم الأمر:**
```php
>>> $user->update(['role' => 'buyer']);
```

**3. تحقق من الـ route:**
```php
// في routes/api.php
Route::middleware(['role:buyer'])->group(function () {
    Route::post('/orders', [OrderController::class, 'store']);
});
```

---

### ❌ **المشكلة 4: Column not found**

**الرسالة:**
```
SQLSTATE[42S22]: Column not found: 1054 Unknown column 'image_url'
```

**السبب:**
- العمود غير موجود في قاعدة البيانات
- اسم العمود خاطئ

**الحل:**

**1. تحقق من الـ migration:**
```bash
php artisan migrate:status
```

**2. أنشئ migration جديد:**
```bash
php artisan make:migration add_image_url_to_products_table
```

```php
public function up()
{
    Schema::table('products', function (Blueprint $table) {
        $table->string('image_url')->nullable();
    });
}
```

**3. نفذ الـ migration:**
```bash
php artisan migrate
```

---

### ❌ **المشكلة 5: Too Many Attempts**

**الرسالة:**
```
{
    "message": "Too Many Attempts."
}
```

**السبب:**
- تجاوزت حد الطلبات (Rate Limiting)

**الحل:**

**1. انتظر دقيقة وحاول مرة أخرى**

**2. أو عدل الـ throttle في routes:**
```php
// من
Route::middleware(['throttle:60,1'])->group(function () {

// إلى
Route::middleware(['throttle:1000,1'])->group(function () {
```

---

## 5. أدوات التطوير والاختبار

### 🔧 **Postman / Insomnia**

**استخدامها لاختبار الـ API:**

**1. إنشاء Request:**
```
Method: POST
URL: http://localhost:8000/api/orders
Headers:
    Authorization: Bearer YOUR_TOKEN
    Content-Type: application/json
Body (JSON):
{
    "product_id": 29,
    "quantity": 10
}
```

**2. حفظ الـ Requests في Collections**

**3. استخدام Environment Variables:**
```
{{base_url}} = http://localhost:8000
{{token}} = 1|abcd1234...
```

---

### 🔧 **Laravel Tinker**

**استخدامه للاختبار السريع:**

```bash
php artisan tinker
```

**أمثلة:**

```php
// جلب منتج
>>> $product = Product::find(29);

// عرض الصورة
>>> $product->image_url;
=> "http://localhost:8000/storage/4/image.png"

// إنشاء طلب
>>> Order::create([
...     'buyer_id' => 7,
...     'product_id' => 29,
...     'quantity' => 10,
...     'total_price' => 9000,
...     'status' => 'pending'
... ]);

// عرض آخر 5 طلبات
>>> Order::latest()->take(5)->get();
```

---

### 🔧 **Laravel Telescope (للمشاريع الكبيرة)**

**تثبيته:**
```bash
composer require laravel/telescope --dev
php artisan telescope:install
php artisan migrate
```

**استخدامه:**
```
http://localhost:8000/telescope
```

**الفوائد:**
- رؤية جميع الـ Requests
- رؤية الـ Queries
- رؤية الأخطاء
- رؤية الـ Jobs والـ Events

---

### 🔧 **Laravel Debugbar**

**تثبيته:**
```bash
composer require barryvdh/laravel-debugbar --dev
```

**الفوائد:**
- عرض الـ Queries المنفذة
- عرض الوقت المستغرق
- عرض الـ Variables

---

## 6. Best Practices

### ✅ **1. استخدم Validation دائماً**

```php
public function store(Request $request)
{
    $validated = $request->validate([
        'product_id' => 'required|exists:products,id',
        'quantity' => 'required|numeric|min:1',
    ]);
    
    // استخدم $validated بدلاً من $request->all()
    Order::create($validated);
}
```

---

### ✅ **2. استخدم Transactions للعمليات المعقدة**

```php
use DB;

DB::transaction(function () use ($validated, $product) {
    // إنشاء الطلب
    $order = Order::create([...]);
    
    // تقليل الكمية
    $product->decrement('quantity', $validated['quantity']);
    
    // إرسال إشعار
    Notification::create([...]);
});
```

**الفائدة:** إذا فشلت أي عملية، يتم إلغاء كل شيء (Rollback)

---

### ✅ **3. استخدم Try-Catch للأخطاء المتوقعة**

```php
public function store(Request $request)
{
    try {
        $order = Order::create([...]);
        return response()->json(['message' => 'Success'], 201);
    } catch (\Exception $e) {
        return response()->json([
            'message' => 'حدث خطأ',
            'error' => $e->getMessage()
        ], 500);
    }
}
```

---

### ✅ **4. استخدم Resource Controllers**

```bash
php artisan make:controller ProductController --resource
```

**الفائدة:** يعطيك جميع الدوال الأساسية:
- `index()` - عرض القائمة
- `store()` - إنشاء جديد
- `show($id)` - عرض واحد
- `update($id)` - تحديث
- `destroy($id)` - حذف

---

### ✅ **5. استخدم Eager Loading لتجنب N+1 Problem**

```php
// ❌ سيء - N+1 Problem
$products = Product::all();
foreach ($products as $product) {
    echo $product->seller->name;  // استعلام لكل منتج!
}

// ✅ جيد - استعلام واحد فقط
$products = Product::with('seller')->get();
foreach ($products as $product) {
    echo $product->seller->name;
}
```

---

### ✅ **6. استخدم Policies للصلاحيات**

```bash
php artisan make:policy ProductPolicy --model=Product
```

```php
// في ProductPolicy
public function update(User $user, Product $product)
{
    return $user->id === $product->seller_id;
}

// في Controller
public function update(Request $request, $id)
{
    $product = Product::findOrFail($id);
    $this->authorize('update', $product);
    
    // ...
}
```

---

## 📚 **مراجع مفيدة**

### **التوثيق الرسمي:**
- [Laravel Documentation](https://laravel.com/docs)
- [Laravel API Resources](https://laravel.com/docs/eloquent-resources)
- [Laravel Validation](https://laravel.com/docs/validation)

### **أدوات:**
- [Postman](https://www.postman.com/)
- [Laravel Telescope](https://laravel.com/docs/telescope)
- [Laravel Debugbar](https://github.com/barryvdh/laravel-debugbar)

### **مجتمعات:**
- [Laracasts](https://laracasts.com/)
- [Laravel News](https://laravel-news.com/)
- [Stack Overflow - Laravel Tag](https://stackoverflow.com/questions/tagged/laravel)

---

## 🎯 **ملخص سريع للمراجعة**

### **عند حدوث خطأ:**
1. ✅ اقرأ رسالة الخطأ بعناية
2. ✅ ابحث عن ملفاتك في الـ trace (في `app/`)
3. ✅ افتح الملف واذهب للسطر المحدد
4. ✅ قارن الكود بقاعدة البيانات
5. ✅ صحح الخطأ واختبر

### **عند تخصيص Response:**
1. ✅ للتحكم العام → استخدم `$hidden`, `$visible`, `$appends` في Model
2. ✅ للتحكم الخاص → استخدم تخصيص يدوي في Controller
3. ✅ للمشاريع الكبيرة → استخدم API Resources

### **Best Practices:**
1. ✅ استخدم Validation دائماً
2. ✅ استخدم Transactions للعمليات المعقدة
3. ✅ استخدم Eager Loading
4. ✅ استخدم Try-Catch
5. ✅ استخدم Policies للصلاحيات

---

**🎓 تذكر:** الممارسة تصنع الإتقان! لا تخف من الأخطاء، بل تعلم منها.

**💪 نصيحة أخيرة:** احتفظ بهذا الدليل واستخدمه كمرجع عند الحاجة.

---

*آخر تحديث: 2025-12-20*

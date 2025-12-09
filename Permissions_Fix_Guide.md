# 🔐 دليل حل مشكلة الصلاحيات - منصة ثمور

## ❌ المشكلة:
```json
{
  "message": "User does not have the right roles."
}
```

## ✅ الحل:

### 1. تم إصلاح AuthController
الآن عند التسجيل، يتم تعيين الدور تلقائياً:
```php
$user->assignRole($validated['role']);
```

### 2. تم إنشاء مستخدم Admin جاهز

**بيانات الدخول:**
```
Email: admin@test.com
Password: admin123
```

---

## 🚀 كيفية الاستخدام:

### الخطوة 1: تسجيل دخول كـ Admin
```bash
POST http://localhost:8000/api/login

Headers:
Content-Type: application/json
Accept: application/json

Body:
{
  "email": "admin@test.com",
  "password": "admin123"
}
```

**ستحصل على:**
```json
{
  "success": true,
  "message": "تم تسجيل الدخول بنجاح",
  "token": "14|xxxxxxxxxxxxx",
  "user": {
    "id": 1,
    "name": "المدير العام",
    "email": "admin@test.com",
    "role": "admin"
  }
}
```

### الخطوة 2: استخدم الـ Token
```bash
GET http://localhost:8000/api/users

Headers:
Accept: application/json
Authorization: Bearer {token_من_الخطوة_السابقة}
```

**الآن سيعمل! ✅**

---

## 📝 بيانات دخول جاهزة للاختبار:

### Admin (مدير):
```
Email: admin@test.com
Password: admin123
الصلاحيات: كل شيء
```

### إنشاء مستخدمين آخرين:

#### Farmer (مزارع):
```bash
POST http://localhost:8000/api/register

Body:
{
  "name": "محمد المزارع",
  "email": "farmer@test.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "777111111",
  "city": "صنعاء",
  "address": "شارع الزبيري",
  "role": "farmer"
}
```

#### Consultant (استشاري):
```bash
POST http://localhost:8000/api/register

Body:
{
  "name": "أحمد الاستشاري",
  "email": "consultant@test.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "777222222",
  "city": "تعز",
  "address": "شارع جمال",
  "role": "consultant"
}
```

#### User (مستخدم عادي):
```bash
POST http://localhost:8000/api/register

Body:
{
  "name": "علي المشتري",
  "email": "user@test.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "777333333",
  "city": "عدن",
  "address": "شارع المعلا",
  "role": "user"
}
```

---

## 🎯 اختبار الصلاحيات:

### ✅ Admin يستطيع:
- عرض جميع المستخدمين: `GET /api/users`
- إنشاء مستخدمين: `POST /api/users`
- تعديل مستخدمين: `PUT /api/users/{id}`
- حذف مستخدمين: `DELETE /api/users/{id}`
- قبول/رفض المنتجات: `POST /api/products/{id}/approve`
- قبول/رفض الاستشارات: `POST /api/consultations/{id}/approve`

### ✅ Farmer يستطيع:
- إضافة منتجات: `POST /api/products`
- عرض منتجاته: `GET /api/products/my-products`
- عرض مبيعاته: `GET /api/orders/my-sales`
- طلب استشارات: `POST /api/consultation-requests`

### ✅ Consultant يستطيع:
- عرض الاستشارات المكلف بها: `GET /api/consultation-requests/assigned-to-me`
- تقديم تقارير: `POST /api/consultation-requests/{id}/submit-report`

### ✅ User يستطيع:
- عرض المنتجات: `GET /api/products`
- إنشاء طلبات: `POST /api/orders`
- المزايدة: `POST /api/bids`

---

## 🔍 التحقق من الدور:

### طريقة 1: من API
```bash
GET http://localhost:8000/api/user
Authorization: Bearer {token}
```

**الرد:**
```json
{
  "id": 1,
  "name": "المدير العام",
  "email": "admin@test.com",
  "roles": [
    {
      "name": "admin"
    }
  ]
}
```

### طريقة 2: من قاعدة البيانات
```sql
SELECT users.name, users.email, roles.name as role
FROM users
JOIN model_has_roles ON users.id = model_has_roles.model_id
JOIN roles ON model_has_roles.role_id = roles.id
WHERE users.email = 'admin@test.com';
```

---

## ⚠️ ملاحظات مهمة:

1. **الدور يُعين عند التسجيل فقط**
   - لا يمكن تغيير الدور من API عادي
   - فقط Admin يستطيع تغيير الأدوار

2. **التوكن لا يحتوي على الدور**
   - الدور يُفحص من قاعدة البيانات
   - يجب أن يكون المستخدم مسجل دخول

3. **الأدوار المتاحة:**
   - `admin` - مدير النظام
   - `farmer` - مزارع
   - `consultant` - استشاري
   - `user` - مستخدم عادي

---

## 🐛 استكشاف الأخطاء:

### خطأ: "User does not have the right roles"
**الحل:**
1. تأكد من تسجيل الدخول بحساب صحيح
2. تأكد من أن الدور معين للمستخدم
3. استخدم حساب Admin للعمليات الإدارية

### خطأ: "Unauthenticated"
**الحل:**
1. تأكد من وجود `Authorization: Bearer {token}` في Headers
2. تأكد من صحة الـ Token
3. سجل دخول مرة أخرى للحصول على token جديد

### خطأ: "This action is unauthorized"
**الحل:**
1. تحقق من صلاحيات المستخدم
2. استخدم الحساب المناسب للعملية

---

## ✅ الخلاصة:

**الآن يمكنك:**
1. ✅ تسجيل دخول كـ Admin
2. ✅ الوصول لجميع endpoints الإدارية
3. ✅ إنشاء مستخدمين بأدوار مختلفة
4. ✅ اختبار جميع الصلاحيات

**بيانات Admin:**
- Email: `admin@test.com`
- Password: `admin123`

**جرب الآن! 🚀**

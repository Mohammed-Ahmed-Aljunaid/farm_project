# 📚 دليل API الكامل - منصة ثمور الزراعية

## 🔑 معلومات أساسية

**Base URL**: `http://localhost:8000/api`

---

## 📋 Headers المطلوبة

### للطلبات بدون مصادقة (Public):
```
Content-Type: application/json
Accept: application/json
```

### للطلبات التي تحتاج مصادقة (Protected):
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {your_token_here}
```

---

## 👥 1. المصادقة (Authentication)

### 1.1 تسجيل الدخول
```
POST /api/login
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
```

**Body:**
```json
{
  "email": "mohammed.ahmed@gmail.com",
  "password": "09371234"
}
```

**Response:**
```json
{
  "token": "1|abc123...",
  "user": {
    "id": 1,
    "name": "Mohammed Ahmed",
    "email": "mohammed.ahmed@gmail.com",
    "role": "admin"
  }
}
```

---

### 1.2 تسجيل مستخدم جديد
```
POST /api/register
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
```

**Body (مزارع):**
```json
{
  "name": "أحمد المزارع",
  "email": "farmer@example.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "0501234567",
  "city": "Riyadh",
  "address": "شارع الملك فهد",
  "role": "farmer",
  "user_type": "individual",
  "experience_years": 5,
  "farming_type": "vegetables"
}
```

**Body (مشتري):**
```json
{
  "name": "محمد المشتري",
  "email": "buyer@example.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "0507654321",
  "city": "Jeddah",
  "address": "شارع التحلية",
  "role": "buyer",
  "buyer_type": "individual"
}
```

---

### 1.3 الحصول على بيانات المستخدم الحالي
```
GET /api/user
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

### 1.4 تسجيل الخروج
```
POST /api/logout
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

## 🌾 2. المنتجات (Products)

### 2.1 عرض جميع المنتجات
```
GET /api/products
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
```

**Query Parameters (اختياري):**
```
?status=approved
?type=vegetables
?sales_method=store
?page=1
```

---

### 2.2 إضافة منتج جديد (Farmer فقط)
```
POST /api/products
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {farmer_token}
```

**Body (بيع مباشر):**
```json
{
  "name": "طماطم طازجة",
  "description": "طماطم عضوية من مزرعتي",
  "type": "vegetables",
  "quantity": 100,
  "unit": "kg",
  "location": "Riyadh",
  "sales_method": "store",
  "price": 500
}
```

**Body (مزاد):**
```json
{
  "name": "تمور فاخرة",
  "description": "تمور سكري درجة أولى",
  "type": "dates",
  "quantity": 50,
  "unit": "kg",
  "location": "Madinah",
  "sales_method": "auction",
  "min_bid": 1000,
  "auction_start": "2025-12-15 10:00:00",
  "auction_end": "2025-12-20 18:00:00"
}
```

---

### 2.3 عرض منتج معين
```
GET /api/products/{id}
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
```

**مثال:**
```
GET /api/products/1
```

---

### 2.4 تحديث منتج (Farmer - صاحب المنتج فقط)
```
PUT /api/products/{id}
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {farmer_token}
```

**Body:**
```json
{
  "name": "طماطم طازجة محدثة",
  "price": 550,
  "quantity": 80
}
```

---

### 2.5 حذف منتج (Farmer - صاحب المنتج فقط)
```
DELETE /api/products/{id}
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {farmer_token}
```

---

### 2.6 منتجاتي (Farmer)
```
GET /api/products/my-products
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {farmer_token}
```

---

### 2.7 قبول منتج (Admin فقط)
```
POST /api/products/{id}/approve
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

---

### 2.8 رفض منتج (Admin فقط)
```
POST /api/products/{id}/reject
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

**Body:**
```json
{
  "rejection_reason": "الصور غير واضحة"
}
```

---

## 🛒 3. الطلبات (Orders)

### 3.1 عرض جميع الطلبات
```
GET /api/orders
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

### 3.2 إنشاء طلب جديد (Buyer فقط)
```
POST /api/orders
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {buyer_token}
```

**Body:**
```json
{
  "product_id": 1,
  "quantity": 10
}
```

---

### 3.3 عرض طلب معين
```
GET /api/orders/{id}
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

### 3.4 تحديث حالة الطلب
```
PUT /api/orders/{id}
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

**Body:**
```json
{
  "status": "completed"
}
```

**الحالات المتاحة:**
- `pending` - قيد الانتظار
- `confirmed` - مؤكد
- `shipped` - تم الشحن
- `delivered` - تم التسليم
- `completed` - مكتمل
- `cancelled` - ملغي

---

## 🎯 4. المزادات والمزايدات (Auctions & Bids)

### 4.1 عرض جميع المزادات النشطة
```
GET /api/auctions
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
```

---

### 4.2 إضافة مزايدة (Buyer فقط)
```
POST /api/bids
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {buyer_token}
```

**Body:**
```json
{
  "product_id": 3,
  "amount": 1500
}
```

---

### 4.3 عرض مزايداتي
```
GET /api/bids/my-bids
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {buyer_token}
```

---

### 4.4 عرض مزايدات منتج معين
```
GET /api/products/{id}/bids
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

## 👨‍🌾 5. طلبات الاستشارة (Consultation Requests)

### 5.1 عرض جميع طلبات الاستشارة
```
GET /api/consultation-requests
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

### 5.2 إنشاء طلب استشارة (Farmer فقط)
```
POST /api/consultation-requests
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {farmer_token}
```

**Body:**
```json
{
  "title": "مشكلة في محصول الطماطم",
  "description": "أوراق الطماطم تتحول للون الأصفر",
  "crop_type": "vegetables",
  "farm_location": "Riyadh",
  "preferred_visit_date": "2025-12-20"
}
```

---

### 5.3 تعيين استشاري لطلب (Admin فقط)
```
POST /api/consultation-requests/{id}/assign
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

**Body:**
```json
{
  "consultant_id": 5
}
```

---

### 5.4 إضافة تقرير استشاري (Consultant فقط)
```
POST /api/consultation-requests/{id}/report
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {consultant_token}
```

**Body:**
```json
{
  "report": "تم فحص المحصول. المشكلة نقص في النيتروجين. أوصي باستخدام سماد NPK.",
  "recommendations": "استخدام سماد NPK بنسبة 20-10-10",
  "visit_date": "2025-12-18"
}
```

---

## 🚚 6. طلبات النقل (Logistics Requests)

### 6.1 عرض جميع طلبات النقل
```
GET /api/logistics-requests
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

### 6.2 إنشاء طلب نقل (Farmer أو Buyer)
```
POST /api/logistics-requests
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

**Body:**
```json
{
  "type": "delivery",
  "origin": "Riyadh",
  "destination": "Jeddah",
  "product_type": "vegetables",
  "quantity": 100,
  "unit": "kg",
  "preferred_date": "2025-12-25",
  "notes": "يرجى التعامل بحذر - منتجات قابلة للتلف"
}
```

**الأنواع المتاحة:**
- `delivery` - توصيل
- `pickup` - استلام
- `transport` - نقل

---

### 6.3 تحديث حالة طلب النقل (Admin فقط)
```
PUT /api/logistics-requests/{id}
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

**Body:**
```json
{
  "status": "in_progress",
  "admin_response": "تم تعيين سائق. سيتم التوصيل خلال 3 أيام"
}
```

**الحالات المتاحة:**
- `pending` - قيد الانتظار
- `approved` - موافق عليه
- `in_progress` - قيد التنفيذ
- `completed` - مكتمل
- `rejected` - مرفوض

---

## 👤 7. إدارة المستخدمين (Admin فقط)

### 7.1 عرض جميع المستخدمين
```
GET /api/users
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

**Query Parameters:**
```
?search=محمد
?role=buyer
?is_active=1
```

---

### 7.2 إضافة مستخدم جديد
```
POST /api/users
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

**Body:**
```json
{
  "name": "مستخدم جديد",
  "email": "newuser@example.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "0509876543",
  "city": "Dammam",
  "address": "شارع الخليج",
  "role": "buyer",
  "is_active": true
}
```

---

### 7.3 تحديث مستخدم
```
PUT /api/users/{id}
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

**Body:**
```json
{
  "name": "اسم محدث",
  "role": "admin",
  "is_active": true
}
```

---

### 7.4 حذف مستخدم
```
DELETE /api/users/{id}
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

---

### 7.5 تفعيل/تعطيل مستخدم
```
POST /api/users/{id}/toggle-status
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}
```

---

## 🔔 8. الإشعارات (Notifications)

### 8.1 عرض إشعاراتي
```
GET /api/notifications
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

### 8.2 تحديد إشعار كمقروء
```
POST /api/notifications/{id}/read
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

### 8.3 تحديد جميع الإشعارات كمقروءة
```
POST /api/notifications/mark-all-read
```

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

---

## 📊 ملخص الأدوار والصلاحيات

| الدور | الصلاحيات |
|-------|-----------|
| **Admin** | جميع الصلاحيات + إدارة المستخدمين + قبول/رفض المنتجات |
| **Farmer** | إضافة منتجات، طلبات استشارة، طلبات نقل |
| **Buyer** | شراء منتجات، مزايدة، طلبات نقل |
| **Consultant** | عرض طلبات الاستشارة المعينة له، إضافة تقارير |

---

## 🔐 ملاحظات الأمان

1. **احفظ الـ Token**: بعد تسجيل الدخول، احفظ الـ token واستخدمه في جميع الطلبات المحمية
2. **لا تشارك الـ Token**: الـ token شخصي ولا يجب مشاركته
3. **انتهاء الصلاحية**: إذا انتهت صلاحية الـ token، سجل دخول مرة أخرى
4. **HTTPS في الإنتاج**: استخدم HTTPS في بيئة الإنتاج

---

## 📝 أمثلة Postman

### مثال كامل لإضافة منتج:

**1. سجل دخول:**
```
POST http://localhost:8000/api/login
Headers:
  Content-Type: application/json
  Accept: application/json
Body:
{
  "email": "farmer@example.com",
  "password": "password123"
}
```

**2. احفظ الـ token من الـ response**

**3. أضف منتج:**
```
POST http://localhost:8000/api/products
Headers:
  Content-Type: application/json
  Accept: application/json
  Authorization: Bearer 1|abc123xyz...
Body:
{
  "name": "طماطم",
  "type": "vegetables",
  "quantity": 100,
  "unit": "kg",
  "location": "Riyadh",
  "sales_method": "store",
  "price": 500
}
```

---

## ✅ جاهز للاستخدام!

هذا الدليل يغطي جميع endpoints المتاحة في النظام. استخدم Postman أو أي HTTP client لاختبار الـ API.

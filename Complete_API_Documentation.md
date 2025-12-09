# 📚 دليل API الشامل - منصة ثمور الزراعية

**Base URL:** `http://localhost:8000/api`

---

## 🔐 1. المصادقة (Authentication)

### 1.1 تسجيل مستخدم جديد
```
POST /api/register

Headers:
Content-Type: application/json
Accept: application/json

Body:
{
  "name": "محمد أحمد",
  "email": "mohammed@test.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "777123456",
  "city": "صنعاء",
  "address": "شارع الزبيري",
  "role": "farmer"
}

Response (201):
{
  "success": true,
  "message": "تم التسجيل بنجاح",
  "user": {...},
  "token": "15|xxxxx"
}
```

### 1.2 تسجيل دخول
```
POST /api/login

Headers:
Content-Type: application/json
Accept: application/json

Body:
{
  "email": "admin@test.com",
  "password": "admin123"
}

Response (200):
{
  "success": true,
  "message": "تم تسجيل الدخول بنجاح",
  "token": "16|xxxxx",
  "user": {...}
}
```

### 1.3 الحصول على بيانات المستخدم الحالي
```
GET /api/user

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "id": 1,
  "name": "المدير العام",
  "email": "admin@test.com",
  ...
}
```

### 1.4 تسجيل خروج
```
POST /api/logout

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "message": "تم تسجيل الخروج بنجاح"
}
```

---

## 👥 2. المستخدمون (Admin فقط)

### 2.1 قائمة المستخدمين
```
GET /api/users?page=1&per_page=15

Headers:
Accept: application/json
Authorization: Bearer {admin_token}

Response (200):
{
  "data": [...],
  "current_page": 1,
  "total": 50
}
```

### 2.2 إنشاء مستخدم
```
POST /api/users

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}

Body:
{
  "name": "أحمد علي",
  "email": "ahmed@test.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "777654321",
  "city": "تعز",
  "address": "شارع جمال",
  "role": "consultant",
  "is_active": true
}

Response (201):
{
  "message": "User created successfully",
  "user": {...}
}
```

### 2.3 عرض مستخدم
```
GET /api/users/{id}

Headers:
Accept: application/json
Authorization: Bearer {admin_token}

Response (200):
{
  "id": 1,
  "name": "...",
  ...
}
```

### 2.4 تحديث مستخدم
```
PUT /api/users/{id}

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}

Body:
{
  "name": "أحمد علي المحدث",
  "phone": "777999888",
  "city": "عدن",
  "role": "farmer"
}

Response (200):
{
  "message": "User updated successfully",
  "user": {...}
}
```

### 2.5 تبديل حالة مستخدم
```
POST /api/users/{id}/toggle-status

Headers:
Accept: application/json
Authorization: Bearer {admin_token}

Response (200):
{
  "message": "User status toggled",
  "user": {...}
}
```

### 2.6 حذف مستخدم
```
DELETE /api/users/{id}

Headers:
Accept: application/json
Authorization: Bearer {admin_token}

Response (200):
{
  "message": "User deleted successfully"
}
```

---

## 🌾 3. المنتجات (Products)

### 3.1 قائمة جميع المنتجات
```
GET /api/products?page=1&status=approved&type=vegetables

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...],
  "current_page": 1,
  "total": 100
}
```

### 3.2 منتجاتي (Farmer)
```
GET /api/products/my-products

Headers:
Accept: application/json
Authorization: Bearer {farmer_token}

Response (200):
{
  "data": [...],
  "current_page": 1
}
```

### 3.3 المنتجات الموافق عليها
```
GET /api/products/approved

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 3.4 المزادات النشطة
```
GET /api/products/active-auctions

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 3.5 إحصائيات المنتجات
```
GET /api/products/statistics

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "total": 89,
  "pending": 15,
  "sold": 30
}
```

### 3.6 عرض منتج
```
GET /api/products/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "id": 1,
  "name": "طماطم طازجة",
  ...
}
```

### 3.7 إضافة منتج جديد
```
POST /api/products

Headers:
Accept: application/json
Authorization: Bearer {farmer_token}
Content-Type: multipart/form-data

Body (Form Data):
name: طماطم طازجة
type: vegetables
quantity: 500
unit: كجم
location: صنعاء
sales_method: store
price: 250
land_area: 100
image_file: [ملف صورة]

Response (201):
{
  "message": "Product created successfully",
  "product": {...}
}
```

### 3.8 تحديث منتج
```
POST /api/products/{id}

Headers:
Accept: application/json
Authorization: Bearer {farmer_token}
Content-Type: multipart/form-data

Body (Form Data):
_method: PUT
name: طماطم طازجة محدثة
price: 300
quantity: 600

Response (200):
{
  "message": "Product updated successfully",
  "product": {...}
}
```

### 3.9 قبول منتج (Admin)
```
POST /api/products/{id}/approve

Headers:
Accept: application/json
Authorization: Bearer {admin_token}

Response (200):
{
  "message": "Product approved successfully",
  "product": {...}
}
```

### 3.10 رفض منتج (Admin)
```
POST /api/products/{id}/reject

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}

Body:
{
  "reason": "الصور غير واضحة"
}

Response (200):
{
  "message": "Product rejected successfully",
  "product": {...}
}
```

### 3.11 حذف منتج
```
DELETE /api/products/{id}

Headers:
Accept: application/json
Authorization: Bearer {farmer_token}

Response (200):
{
  "message": "Product deleted successfully"
}
```

---

## 🎯 4. المزادات (Auctions)

### 4.1 قائمة المزادات
```
GET /api/auctions?status=active

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 4.2 عرض مزاد
```
GET /api/auctions/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "id": 1,
  "name": "تفاح أحمر",
  ...
}
```

### 4.3 إنشاء مزاد
```
POST /api/auctions

Headers:
Content-Type: multipart/form-data
Accept: application/json
Authorization: Bearer {farmer_token}

Body (Form Data):
name: تفاح أحمر
type: fruits
quantity: 1000
unit: كجم
location: تعز
min_bid: 500
auction_start: 2025-12-10 00:00:00
auction_end: 2025-12-15 23:59:59
image_file: [ملف صورة]

Response (201):
{
  "message": "Auction created successfully",
  "auction": {...}
}
```

### 4.4 تحديث مزاد
```
POST /api/auctions/{id}

Headers:
Content-Type: multipart/form-data
Accept: application/json
Authorization: Bearer {farmer_token}

Body (Form Data):
_method: PUT
name: تفاح أحمر محدث
min_bid: 600

Response (200):
{
  "message": "Auction updated successfully",
  "auction": {...}
}
```

### 4.5 حذف مزاد
```
DELETE /api/auctions/{id}

Headers:
Accept: application/json
Authorization: Bearer {farmer_token}

Response (200):
{
  "message": "Auction deleted successfully"
}
```

---

## 💰 5. المزايدات (Bids)

### 5.1 قائمة المزايدات
```
GET /api/bids?product_id=1

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 5.2 مزايداتي
```
GET /api/bids/my-bids

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 5.3 المزادات التي ربحتها
```
GET /api/bids/won-auctions

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 5.4 المزادات التي خسرتها
```
GET /api/bids/lost-auctions

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 5.5 عرض مزايدة
```
GET /api/bids/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "id": 1,
  "amount": 800,
  ...
}
```

### 5.6 إضافة مزايدة
```
POST /api/bids

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}

Body:
{
  "product_id": 16,
  "amount": 800
}

Response (201):
{
  "message": "Bid placed successfully",
  "bid": {...}
}
```

### 5.7 تحديث مزايدة
```
PUT /api/bids/{id}

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}

Body:
{
  "amount": 900
}

Response (200):
{
  "message": "Bid updated successfully",
  "bid": {...}
}
```

### 5.8 حذف مزايدة
```
DELETE /api/bids/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "message": "Bid deleted successfully"
}
```

---

## 🛒 6. الطلبات (Orders)

### 6.1 قائمة الطلبات
```
GET /api/orders?page=1

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 6.2 مشترياتي
```
GET /api/orders/my-purchases

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 6.3 مبيعاتي (Farmer)
```
GET /api/orders/my-sales

Headers:
Accept: application/json
Authorization: Bearer {farmer_token}

Response (200):
{
  "data": [...]
}
```

### 6.4 عرض طلب
```
GET /api/orders/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "id": 1,
  "product": {...},
  ...
}
```

### 6.5 إنشاء طلب
```
POST /api/orders

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}

Body:
{
  "product_id": 1,
  "quantity": 50,
  "delivery_address": "صنعاء - شارع الزبيري",
  "delivery_phone": "777123456",
  "notes": "التوصيل صباحاً"
}

Response (201):
{
  "message": "Order created successfully",
  "order": {...}
}
```

### 6.6 تأكيد طلب (Seller)
```
POST /api/orders/{id}/confirm

Headers:
Accept: application/json
Authorization: Bearer {seller_token}

Response (200):
{
  "message": "Order confirmed successfully",
  "order": {...}
}
```

### 6.7 إلغاء طلب
```
POST /api/orders/{id}/cancel

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}

Body:
{
  "reason": "تغيير في الخطة"
}

Response (200):
{
  "message": "Order cancelled successfully",
  "order": {...}
}
```

### 6.8 تحديث طلب
```
PUT /api/orders/{id}

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}

Body:
{
  "status": "completed"
}

Response (200):
{
  "message": "Order updated successfully",
  "order": {...}
}
```

### 6.9 حذف طلب
```
DELETE /api/orders/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "message": "Order deleted successfully"
}
```

---

## 🩺 7. الاستشارات (Consultations)

### 7.1 قائمة الاستشارات
```
GET /api/consultation-requests?page=1

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 7.2 استشاراتي (Farmer)
```
GET /api/consultation-requests/my-consultations

Headers:
Accept: application/json
Authorization: Bearer {farmer_token}

Response (200):
{
  "data": [...]
}
```

### 7.3 الاستشارات المكلف بها (Consultant)
```
GET /api/consultation-requests/assigned-to-me

Headers:
Accept: application/json
Authorization: Bearer {consultant_token}

Response (200):
{
  "data": [...]
}
```

### 7.4 عرض استشارة
```
GET /api/consultation-requests/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "id": 1,
  "title": "...",
  ...
}
```

### 7.5 طلب استشارة
```
POST /api/consultation-requests

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {farmer_token}

Body:
{
  "title": "مشكلة في محصول الطماطم",
  "description": "أوراق النبات تتحول للون الأصفر",
  "consultation_type": "crop_disease",
  "priority": "high",
  "preferred_date": "2025-12-12",
  "contact_phone": "777123456"
}

Response (201):
{
  "message": "Consultation request created",
  "consultation": {...}
}
```

### 7.6 تقديم تقرير استشارة (Consultant)
```
POST /api/consultation-requests/{id}/submit-report

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {consultant_token}

Body:
{
  "diagnosis": "نقص في النيتروجين",
  "recommendations": "إضافة سماد نيتروجيني",
  "estimated_cost": 5000,
  "follow_up_required": true,
  "follow_up_date": "2025-12-20"
}

Response (200):
{
  "message": "Report submitted successfully",
  "consultation": {...}
}
```

### 7.7 قبول استشارة (Admin)
```
POST /api/consultations/{id}/approve

Headers:
Accept: application/json
Authorization: Bearer {admin_token}

Response (200):
{
  "message": "Consultation approved",
  "consultation": {...}
}
```

### 7.8 رفض استشارة (Admin)
```
POST /api/consultations/{id}/reject

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {admin_token}

Body:
{
  "reason": "معلومات غير كافية"
}

Response (200):
{
  "message": "Consultation rejected",
  "consultation": {...}
}
```

### 7.9 تحديث استشارة
```
PUT /api/consultation-requests/{id}

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {farmer_token}

Body:
{
  "title": "مشكلة محدثة",
  "priority": "medium"
}

Response (200):
{
  "message": "Consultation updated",
  "consultation": {...}
}
```

### 7.10 حذف استشارة
```
DELETE /api/consultation-requests/{id}

Headers:
Accept: application/json
Authorization: Bearer {farmer_token}

Response (200):
{
  "message": "Consultation deleted"
}
```

---

## 🚚 8. النقل (Logistics)

### 8.1 قائمة طلبات النقل
```
GET /api/logistics-requests?page=1

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 8.2 إحصائيات النقل
```
GET /api/logistics-requests/statistics

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "total": 50,
  "pending": 10,
  "completed": 35
}
```

### 8.3 عرض طلب نقل
```
GET /api/logistics-requests/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "id": 1,
  ...
}
```

### 8.4 طلب نقل جديد
```
POST /api/logistics-requests

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}

Body:
{
  "order_id": 1,
  "pickup_address": "صنعاء - شارع الزبيري",
  "delivery_address": "عدن - شارع المعلا",
  "pickup_date": "2025-12-10",
  "cargo_type": "vegetables",
  "weight": 500,
  "special_requirements": "يحتاج تبريد"
}

Response (201):
{
  "message": "Logistics request created",
  "logistics": {...}
}
```

### 8.5 تحديث طلب نقل
```
PUT /api/logistics-requests/{id}

Headers:
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}

Body:
{
  "status": "in_transit",
  "driver_name": "خالد أحمد",
  "vehicle_number": "ص ن ع 1234"
}

Response (200):
{
  "message": "Logistics request updated",
  "logistics": {...}
}
```

### 8.6 حذف طلب نقل
```
DELETE /api/logistics-requests/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "message": "Logistics request deleted"
}
```

---

## 🔔 9. الإشعارات (Notifications)

### 9.1 قائمة الإشعارات
```
GET /api/notifications?page=1&per_page=20

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "data": [...]
}
```

### 9.2 عرض إشعار
```
GET /api/notifications/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "id": 1,
  "message": "...",
  ...
}
```

### 9.3 تحديد إشعار كمقروء
```
PUT /api/notifications/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "message": "Notification marked as read"
}
```

### 9.4 تحديد جميع الإشعارات كمقروءة
```
POST /api/notifications/mark-all-read

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "message": "All notifications marked as read"
}
```

### 9.5 حذف إشعار
```
DELETE /api/notifications/{id}

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "message": "Notification deleted"
}
```

---

## 📊 10. Dashboard

### 10.1 إحصائيات Dashboard
```
GET /api/dashboard/stats

Headers:
Accept: application/json
Authorization: Bearer {token}

Response (200):
{
  "total_users": 156,
  "active_users": 142,
  "farmers": 45,
  "consultants": 12,
  "products": 89,
  "pending_products": 15,
  "approved_products": 68,
  "active_auctions": 23,
  "orders": 234,
  "pending_orders": 45,
  "completed_orders": 180,
  "pending_logistics": 8,
  "total_consultations": 67,
  "pending_consultations": 12
}
```

---

## 🔑 بيانات الدخول الجاهزة

```
Admin:
Email: admin@test.com
Password: admin123
```

---

## ⚠️ ملاحظات مهمة

### Headers الأساسية:

**للطلبات العادية:**
```
Accept: application/json
Authorization: Bearer {token}
```

**للطلبات مع JSON:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}
```

**لرفع الملفات:**
```
Content-Type: multipart/form-data
Accept: application/json
Authorization: Bearer {token}
```

### الحقول الصحيحة:

| ❌ خطأ | ✅ صحيح |
|--------|---------|
| title | name |
| product_type | type |
| auction_id | product_id |
| images[] | image_file |

### التحديث (Update):
```
Method: POST (ليس PUT!)
Body: _method = PUT
```

---

**المجموع: 65 API Endpoint**

**جاهز للاستخدام! 🚀**

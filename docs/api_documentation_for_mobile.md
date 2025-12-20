# 📱 API Documentation - تطبيق الهاتف

> **للمطور:** وثيقة شاملة لجميع الـ Endpoints المطلوبة لتطبيق الهاتف

**Base URL:** `http://your-domain.com/api`

---

## 🔐 **المصادقة (Authentication)**

جميع الـ endpoints تحتاج إلى Token ما عدا Login و Register

**Headers المطلوبة:**
```
Authorization: Bearer YOUR_TOKEN_HERE
Content-Type: application/json
Accept: application/json
```

---

## 👤 **1. تسجيل الدخول والحساب**

### **1.1 تسجيل الدخول**
```
POST /api/login
```

**Body:**
```json
{
    "email": "farmer@test.com",
    "password": "password123"
}
```

**Response (200):**
```json
{
    "user": {
        "id": 2,
        "name": "المزارع أحمد",
        "email": "farmer@test.com",
        "role": "farmer"
    },
    "token": "1|abcd1234567890..."
}
```

---

### **1.2 الحصول على بيانات المستخدم الحالي**
```
GET /api/user
Headers: Authorization: Bearer TOKEN
```

**Response (200):**
```json
{
    "id": 2,
    "name": "المزارع أحمد",
    "email": "farmer@test.com",
    "role": "farmer",
    "phone": "777123456",
    "city": "صنعاء"
}
```

---

## 📦 **2. المنتجات - للبائع (Farmer)**

### **2.1 عرض منتجات البائع الخاصة**
```
GET /api/products/my-products
Headers: Authorization: Bearer TOKEN
Role: farmer
```

**Query Parameters (اختيارية):**
- `page` - رقم الصفحة (default: 1)

**Response (200):**
```json
{
    "current_page": 1,
    "data": [
        {
            "id": 29,
            "name": "موز",
            "description": "موز طازج",
            "type": "فواكة",
            "quantity": "50.00",
            "unit": "طن",
            "price": "900.00",
            "location": "بني خولان",
            "sales_method": "store",
            "status": "approved",
            "rejection_reason": null,
            "image_url": "http://localhost:8000/storage/4/image.png",
            "images": [
                {
                    "id": 4,
                    "url": "http://localhost:8000/storage/4/image.png",
                    "name": "image.png",
                    "size": 717082,
                    "mime_type": "image/png"
                }
            ],
            "created_at": "2025-12-18T01:10:41.000000Z"
        }
    ],
    "per_page": 10,
    "total": 25
}
```

**⭐ حالات المنتج (status):**
- `pending` - ⏳ قيد المراجعة (لم يتم الموافقة بعد)
- `approved` - ✅ مقبول (يظهر في المتجر)
- `rejected` - ❌ مرفوض (انظر `rejection_reason` لمعرفة السبب)

---

### **2.2 إضافة منتج جديد**
```
POST /api/products
Headers: Authorization: Bearer TOKEN
Role: farmer
Content-Type: multipart/form-data
```

**Body (Form Data):**
```
name: "موز طازج"
description: "موز عضوي من مزرعتنا"
type: "فواكة"
quantity: 100
unit: "كيلو"
location: "صنعاء"
sales_method: "store"
price: 50
image_file: [FILE]
```

**Response (201):**
```json
{
    "message": "Product created successfully",
    "product": {
        "id": 30,
        "name": "موز طازج",
        "status": "pending",
        "image_url": "..."
    }
}
```

**⚠️ ملاحظة:** المنتج يُنشأ بحالة `pending` وينتظر موافقة الـ Admin

---

## 🛍️ **3. المنتجات - للمشتري (Buyer)**

### **3.1 عرض جميع المنتجات المعتمدة**
```
GET /api/products/approved
Headers: Authorization: Bearer TOKEN
```

### **3.2 شراء منتج**
```
POST /api/orders
Headers: Authorization: Bearer TOKEN
Role: buyer
```

**Body:**
```json
{
    "product_id": 29,
    "quantity": 10
}
```

**Response (201):**
```json
{
    "message": "تم إنشاء الطلب بنجاح",
    "order": {
        "id": 4,
        "quantity": 10,
        "total_price": 9000,
        "status": "pending",
        "product": {
            "name": "موز",
            "image_url": "..."
        }
    }
}
```

---

## 👨‍💼 **4. للمسؤول (Admin) - موافقة/رفض المنتجات**

### **4.1 عرض المنتجات المعلقة**
```
GET /api/products?status=pending
Headers: Authorization: Bearer TOKEN
Role: admin
```

### **4.2 الموافقة على منتج**
```
POST /api/products/{id}/approve
Headers: Authorization: Bearer TOKEN
Role: admin
```

**Response (200):**
```json
{
    "message": "Product approved successfully",
    "product": {
        "id": 30,
        "status": "approved"
    }
}
```

### **4.3 رفض منتج**
```
POST /api/products/{id}/reject
Headers: Authorization: Bearer TOKEN
Role: admin
```

**Body:**
```json
{
    "reason": "الصور غير واضحة"
}
```

**Response (200):**
```json
{
    "message": "Product rejected successfully",
    "product": {
        "id": 30,
        "status": "rejected",
        "rejection_reason": "الصور غير واضحة"
    }
}
```

---

## 📋 **ملخص للبائع: كيف يعرف حالة منتجه؟**

### **الطريقة الأساسية:**
```
GET /api/products/my-products
```

**انظر إلى حقل `status` لكل منتج:**
- `pending` = ⏳ قيد المراجعة
- `approved` = ✅ مقبول
- `rejected` = ❌ مرفوض (انظر `rejection_reason`)

---

## 🔄 **Flow حالات المنتج:**

```
1. البائع يضيف منتج → status = "pending"
2. Admin يراجع
3a. موافقة → status = "approved"
3b. رفض → status = "rejected" + rejection_reason
```

---

*آخر تحديث: 2025-12-20*

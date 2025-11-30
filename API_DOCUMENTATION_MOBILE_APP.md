# 📱 API Documentation للتطبيق الهاتف (Flutter)

## 📋 جدول المحتويات

1. [نظرة عامة](#نظرة-عامة)
2. [المصادقة (Authentication)](#المصادقة-authentication)
3. [المستخدمون (Users)](#المستخدمون-users)
4. [المزارعون (Farmers)](#المزارعون-farmers)
5. [المزارع (Farms)](#المزارع-farms)
6. [المحاصيل (Harvests)](#المحاصيل-harvests)
7. [طلبات التقييم (Evaluation Requests)](#طلبات-التقييم-evaluation-requests)
8. [تقارير الاستشاريين (Consultant Reports)](#تقارير-الاستشاريين-consultant-reports)
9. [المزادات (Auctions)](#المزادات-auctions)
10. [الخدمات اللوجستية (Logistics)](#الخدمات-اللوجستية-logistics)
11. [لوحة التحكم (Dashboard)](#لوحة-التحكم-dashboard)
12. [معالجة الأخطاء](#معالجة-الأخطاء)
13. [أمثلة Flutter](#أمثلة-flutter)

---

## 🌐 نظرة عامة

### Base URL
```
http://your-domain.com/api
```

### Headers المطلوبة
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json",
  "Authorization": "Bearer {token}"
}
```

### Response Format
جميع الـ responses تكون بصيغة JSON:

**Success Response:**
```json
{
  "success": true,
  "message": "رسالة النجاح",
  "data": { ... }
}
```

**Error Response:**
```json
{
  "success": false,
  "message": "رسالة الخطأ",
  "errors": {
    "field_name": ["رسالة الخطأ"]
  }
}
```

---

## 🔐 المصادقة (Authentication)

### 1. تسجيل الدخول (Login)

**Endpoint:** `POST /api/login`

**Headers:**
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json"
}
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تسجيل الدخول بنجاح",
  "token": "1|abcdefghijklmnopqrstuvwxyz",
  "user": {
    "id": 1,
    "name": "أحمد محمد",
    "email": "user@example.com",
    "phone": "967771234567",
    "role": "farmer",
    "city": "الرياض",
    "address": "شارع الملك فهد",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00.000000Z"
  }
}
```

**Error Response (401):**
```json
{
  "success": false,
  "message": "بيانات الاعتماد غير صحيحة"
}
```

**Error Response (403):**
```json
{
  "success": false,
  "message": "حسابك غير مفعل. يرجى الاتصال بالإدارة."
}
```

---

### 2. تسجيل حساب جديد (Register)

**Endpoint:** `POST /api/register`

**Headers:**
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json"
}
```

**Request Body:**
```json
{
  "name": "أحمد محمد",
  "email": "ahmed@example.com",
  "phone": "0501234567",
  "password": "password123",
  "password_confirmation": "password123",
  "city": "الرياض",
  "address": "شارع الملك فهد",
  "national_id": "1234567890",
  "role": "farmer"
}
```

**Parameters:**
- `name` (required): الاسم الكامل
- `email` (required): البريد الإلكتروني (يجب أن يكون فريد)
- `phone` (required): رقم الهاتف (يجب أن يكون فريد)
- `password` (required): كلمة المرور (8 أحرف على الأقل)
- `password_confirmation` (required): تأكيد كلمة المرور
- `city` (required): المدينة
- `address` (required): العنوان
- `national_id` (optional): الرقم الوطني
- `role` (required): نوع المستخدم (admin, farmer, consultant, user)

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم التسجيل بنجاح. يرجى انتظار موافقة المسؤول.",
  "token": "2|zyxwvutsrqponmlkjihgfedcba",
  "user": {
    "id": 2,
    "name": "أحمد محمد",
    "email": "ahmed@example.com",
    "phone": "0501234567",
    "role": "farmer",
    "city": "الرياض",
    "address": "شارع الملك فهد",
    "national_id": "1234567890",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00.000000Z"
  }
}
```

**Error Response (422):**
```json
{
  "success": false,
  "message": "خطأ في البيانات المدخلة",
  "errors": {
    "email": ["البريد الإلكتروني مستخدم بالفعل"],
    "phone": ["رقم الهاتف مستخدم بالفعل"]
  }
}
```

---

### 3. جلب بيانات المستخدم الحالي

**Endpoint:** `GET /api/user`

**Headers:**
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json",
  "Authorization": "Bearer {token}"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "user": {
    "id": 1,
    "name": "أحمد محمد",
    "email": "user@example.com",
    "phone": "0501234567",
    "role": "farmer",
    "city": "الرياض",
    "address": "شارع الملك فهد",
    "is_active": true
  }
}
```

---

### 4. تسجيل الخروج (Logout)

**Endpoint:** `POST /api/logout`

**Headers:**
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json",
  "Authorization": "Bearer {token}"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تسجيل الخروج بنجاح"
}
```

---

### 5. نسيان كلمة المرور

**Endpoint:** `POST /api/forgot-password`

**Headers:**
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json"
}
```

**Request Body:**
```json
{
  "email": "user@example.com"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني"
}
```

---

### 6. إعادة تعيين كلمة المرور

**Endpoint:** `POST /api/reset-password`

**Request Body:**
```json
{
  "token": "reset_token_here",
  "email": "user@example.com",
  "password": "newpassword123",
  "password_confirmation": "newpassword123"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم إعادة تعيين كلمة المرور بنجاح"
}
```

---

## 👥 المستخدمون (Users)

### 1. جلب قائمة المستخدمين

**Endpoint:** `GET /api/users`

**Headers:**
```json
{
  "Authorization": "Bearer {token}"
}
```

**Query Parameters:**
- `page` (optional): رقم الصفحة (default: 1)
- `per_page` (optional): عدد العناصر لكل صفحة (default: 10)
- `search` (optional): البحث في الاسم، البريد، الهاتف
- `role` (optional): فلترة حسب الدور (admin, farmer, consultant, user)
- `is_active` (optional): فلترة حسب الحالة (1 = نشط, 0 = غير نشط)

**Example:**
```
GET /api/users?page=1&per_page=10&search=أحمد&role=farmer&is_active=1
```

**Success Response (200):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "name": "أحمد محمد",
      "email": "ahmed@example.com",
      "phone": "0501234567",
      "role": "farmer",
      "city": "الرياض",
      "address": "شارع الملك فهد",
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000000Z"
    }
  ],
  "first_page_url": "http://domain.com/api/users?page=1",
  "from": 1,
  "last_page": 5,
  "last_page_url": "http://domain.com/api/users?page=5",
  "next_page_url": "http://domain.com/api/users?page=2",
  "path": "http://domain.com/api/users",
  "per_page": 10,
  "prev_page_url": null,
  "to": 10,
  "total": 50
}
```

---

### 2. جلب مستخدم محدد

**Endpoint:** `GET /api/users/{id}`

**Success Response (200):**
```json
{
  "id": 1,
  "name": "أحمد محمد",
  "email": "ahmed@example.com",
  "phone": "0501234567",
  "role": "farmer",
  "city": "الرياض",
  "address": "شارع الملك فهد",
  "national_id": "1234567890",
  "is_active": true,
  "created_at": "2024-01-01T00:00:00.000000Z",
  "updated_at": "2024-01-01T00:00:00.000000Z"
}
```

---

### 3. إنشاء مستخدم جديد (Admin Only)

**Endpoint:** `POST /api/users`

**Request Body:**
```json
{
  "name": "محمد علي",
  "email": "mohammed@example.com",
  "phone": "0509876543",
  "password": "password123",
  "password_confirmation": "password123",
  "role": "user",
  "city": "جدة",
  "address": "شارع التحلية",
  "is_active": true
}
```

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المستخدم بنجاح",
  "user": {
    "id": 3,
    "name": "محمد علي",
    "email": "mohammed@example.com",
    "phone": "0509876543",
    "role": "user",
    "is_active": true
  }
}
```

---

### 4. تحديث مستخدم (Admin Only)

**Endpoint:** `PUT /api/users/{id}`

**Request Body:**
```json
{
  "name": "محمد علي المحدث",
  "email": "mohammed_updated@example.com",
  "phone": "0509876544",
  "city": "جدة",
  "address": "شارع التحلية الجديد",
  "is_active": true
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث المستخدم بنجاح",
  "user": {
    "id": 3,
    "name": "محمد علي المحدث",
    "email": "mohammed_updated@example.com"
  }
}
```

---

### 5. حذف مستخدم (Admin Only)

**Endpoint:** `DELETE /api/users/{id}`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المستخدم بنجاح"
}
```

---

### 6. تفعيل/إلغاء تفعيل مستخدم (Admin Only)

**Endpoint:** `POST /api/users/{id}/toggle-status`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث حالة المستخدم بنجاح",
  "is_active": true
}
```

---

## 🌾 المزارعون (Farmers)

### 1. جلب قائمة المزارعين

**Endpoint:** `GET /api/farmers`

**Query Parameters:**
- `page` (optional): رقم الصفحة
- `per_page` (optional): عدد العناصر لكل صفحة
- `search` (optional): البحث في الاسم، البريد، الهاتف

**Success Response (200):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "user_id": 2,
      "experience_years": 10,
      "farming_type": "عضوي",
      "latitude": 24.7136,
      "longitude": 46.6753,
      "is_active": true,
      "created_at": "2024-01-01T00:00:00.000000Z",
      "user": {
        "id": 2,
        "name": "أحمد المزارع",
        "email": "farmer@example.com",
        "phone": "0501234567",
        "city": "الرياض",
        "address": "حي النخيل"
      },
      "farms_count": 3,
      "harvests_count": 15
    }
  ],
  "total": 20,
  "per_page": 10,
  "current_page": 1,
  "last_page": 2
}
```

---

### 2. جلب مزارع محدد

**Endpoint:** `GET /api/farmers/{id}`

**Success Response (200):**
```json
{
  "id": 1,
  "user_id": 2,
  "experience_years": 10,
  "farming_type": "عضوي",
  "latitude": 24.7136,
  "longitude": 46.6753,
  "is_active": true,
  "notes": "مزارع متميز بالزراعة العضوية",
  "user": {
    "id": 2,
    "name": "أحمد المزارع",
    "email": "farmer@example.com",
    "phone": "0501234567",
    "city": "الرياض",
    "address": "حي النخيل"
  },
  "farms": [
    {
      "id": 1,
      "name": "مزرعة النخيل",
      "area": 5000,
      "location": "الرياض - حي النخيل"
    }
  ]
}
```

---

### 3. إنشاء مزارع جديد

**Endpoint:** `POST /api/farmers`

**Request Body (مع بيانات مستخدم جديد):**
```json
{
  "name": "سعيد المزارع",
  "email": "saeed@example.com",
  "phone": "0507777777",
  "password": "password123",
  "city": "الدمام",
  "address": "حي الفيصلية",
  "national_id": "9876543210",
  "experience_years": 5,
  "farming_type": "تقليدي",
  "latitude": 26.4207,
  "longitude": 50.0888,
  "notes": "مزارع جديد"
}
```

**Request Body (ربط بمستخدم موجود):**
```json
{
  "user_id": 5,
  "experience_years": 5,
  "farming_type": "تقليدي",
  "latitude": 26.4207,
  "longitude": 50.0888
}
```

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المزارع بنجاح",
  "farmer": {
    "id": 5,
    "user_id": 5,
    "experience_years": 5,
    "farming_type": "تقليدي",
    "user": {
      "id": 5,
      "name": "سعيد المزارع",
      "email": "saeed@example.com"
    }
  }
}
```

---

### 4. تحديث مزارع

**Endpoint:** `PUT /api/farmers/{id}`

**Request Body:**
```json
{
  "experience_years": 15,
  "farming_type": "عضوي",
  "latitude": 24.7136,
  "longitude": 46.6753,
  "notes": "تحديث البيانات"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث المزارع بنجاح",
  "farmer": {
    "id": 1,
    "experience_years": 15,
    "farming_type": "عضوي"
  }
}
```

---

### 5. حذف مزارع

**Endpoint:** `DELETE /api/farmers/{id}`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المزارع بنجاح"
}
```

---

### 6. جلب مزارع مزارع محدد

**Endpoint:** `GET /api/farmers/{id}/farms`

**Success Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "name": "مزرعة النخيل",
      "location": "الرياض - حي النخيل",
      "area": 5000,
      "crop": "نخيل",
      "status": "active",
      "harvests_count": 5
    }
  ],
  "total": 3
}
```

---

## 🏞️ المزارع (Farms)

### 1. جلب قائمة المزارع

**Endpoint:** `GET /api/farms`

**Query Parameters:**
- `page` (optional)
- `per_page` (optional)
- `search` (optional): البحث في الاسم، الموقع
- `farmer_id` (optional): فلترة حسب المزارع
- `crop` (optional): فلترة حسب المحصول
- `status` (optional): فلترة حسب الحالة

**Success Response (200):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "name": "مزرعة النخيل",
      "farmer_id": 1,
      "location": "الرياض - حي النخيل",
      "area": 5000,
      "crop": "نخيل",
      "soil_type": "رملية",
      "water_source": "آبار جوفية",
      "crops_grown": "تمور، حمضيات",
      "status": "active",
      "created_by": 1,
      "farmer": {
        "id": 1,
        "user": {
          "name": "أحمد المزارع"
        }
      }
    }
  ],
  "total": 15
}
```

---

### 2. جلب مزرعة محددة

**Endpoint:** `GET /api/farms/{id}`

**Success Response (200):**
```json
{
  "id": 1,
  "name": "مزرعة النخيل",
  "farmer_id": 1,
  "location": "الرياض - حي النخيل",
  "area": 5000,
  "crop": "نخيل",
  "soil_type": "رملية",
  "water_source": "آبار جوفية",
  "crops_grown": "تمور، حمضيات",
  "status": "active",
  "created_at": "2024-01-01T00:00:00.000000Z",
  "farmer": {
    "id": 1,
    "user": {
      "id": 2,
      "name": "أحمد المزارع",
      "phone": "0501234567"
    }
  },
  "harvests": [
    {
      "id": 1,
      "product_name": "تمور خلاص",
      "quantity": 500,
      "unit": "kg"
    }
  ]
}
```

---

### 3. إنشاء مزرعة جديدة

**Endpoint:** `POST /api/farms`

**Request Body:**
```json
{
  "name": "مزرعة الورد",
  "farmer_id": 1,
  "location": "جدة - حي الفيصلية",
  "area": 3000,
  "crop": "ورد",
  "soil_type": "طينية",
  "water_source": "مياه معالجة",
  "crops_grown": "ورود، نباتات زينة",
  "status": "active"
}
```

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المزرعة بنجاح",
  "farm": {
    "id": 10,
    "name": "مزرعة الورد",
    "farmer_id": 1,
    "location": "جدة - حي الفيصلية",
    "area": 3000
  }
}
```

---

### 4. تحديث مزرعة

**Endpoint:** `PUT /api/farms/{id}`

**Request Body:**
```json
{
  "name": "مزرعة الورد المحدثة",
  "area": 3500,
  "water_source": "آبار جوفية",
  "status": "active"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث المزرعة بنجاح",
  "farm": {
    "id": 10,
    "name": "مزرعة الورد المحدثة",
    "area": 3500
  }
}
```

---

### 5. حذف مزرعة

**Endpoint:** `DELETE /api/farms/{id}`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المزرعة بنجاح"
}
```

---

### 6. تفعيل/إلغاء تفعيل مزرعة

**Endpoint:** `POST /api/farms/{id}/toggle-status`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث حالة المزرعة بنجاح",
  "status": "active"
}
```

---

### 7. جلب محاصيل مزرعة محددة

**Endpoint:** `GET /api/farms/{id}/harvests`

**Success Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "farm_id": 1,
      "product_name": "تمور خلاص",
      "quantity": 500,
      "unit": "kg",
      "harvest_date": "2024-06-15",
      "quality_grade": "ممتاز",
      "price_per_unit": 50
    }
  ]
}
```

---

### 8. جلب طلبات تقييم مزرعة محددة

**Endpoint:** `GET /api/farms/{id}/eval-requests`

**Success Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "farm_id": 1,
      "farmer_id": 1,
      "request_type": "تقييم جودة التربة",
      "status": "pending",
      "request_date": "2024-01-15",
      "priority": "high"
    }
  ]
}
```

---

## 🌾 المحاصيل (Harvests)

### 1. جلب قائمة المحاصيل

**Endpoint:** `GET /api/harvests`

**Query Parameters:**
- `page` (optional)
- `per_page` (optional)
- `search` (optional): البحث في اسم المنتج
- `farm_id` (optional): فلترة حسب المزرعة
- `type` (optional): فلترة حسب النوع
- `is_active` (optional): فلترة حسب الحالة

**Success Response (200):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "farm_id": 1,
      "product_name": "تمور خلاص",
      "type": "تمور",
      "quantity": 500,
      "unit": "kg",
      "harvest_date": "2024-06-15",
      "quality_grade": "ممتاز",
      "price_per_unit": 50,
      "status": "available",
      "storage_location": "المستودع الرئيسي",
      "farm": {
        "id": 1,
        "name": "مزرعة النخيل",
        "farmer": {
          "user": {
            "name": "أحمد المزارع"
          }
        }
      }
    }
  ],
  "total": 25
}
```

---

### 2. جلب محصول محدد

**Endpoint:** `GET /api/harvests/{id}`

**Success Response (200):**
```json
{
  "id": 1,
  "farm_id": 1,
  "product_name": "تمور خلاص",
  "type": "تمور",
  "quantity": 500,
  "unit": "kg",
  "harvest_date": "2024-06-15",
  "quality_grade": "ممتاز",
  "price_per_unit": 50,
  "status": "available",
  "storage_location": "المستودع الرئيسي",
  "notes": "محصول ممتاز من الدرجة الأولى",
  "created_at": "2024-01-01T00:00:00.000000Z",
  "farm": {
    "id": 1,
    "name": "مزرعة النخيل",
    "location": "الرياض",
    "farmer": {
      "id": 1,
      "user": {
        "id": 2,
        "name": "أحمد المزارع",
        "phone": "0501234567"
      }
    }
  }
}
```

---

### 3. إنشاء محصول جديد

**Endpoint:** `POST /api/harvests`

**Request Body:**
```json
{
  "farm_id": 1,
  "product_name": "تمور سكري",
  "type": "تمور",
  "quantity": 300,
  "unit": "kg",
  "harvest_date": "2024-07-01",
  "quality_grade": "جيد جداً",
  "price_per_unit": 45,
  "status": "available",
  "storage_location": "المستودع 2",
  "notes": "محصول جيد"
}
```

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المحصول بنجاح",
  "harvest": {
    "id": 15,
    "farm_id": 1,
    "product_name": "تمور سكري",
    "quantity": 300,
    "unit": "kg"
  }
}
```

---

### 4. تحديث محصول

**Endpoint:** `PUT /api/harvests/{id}`

**Request Body:**
```json
{
  "quantity": 250,
  "price_per_unit": 48,
  "status": "sold",
  "notes": "تم البيع بالكامل"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث المحصول بنجاح",
  "harvest": {
    "id": 15,
    "quantity": 250,
    "status": "sold"
  }
}
```

---

### 5. حذف محصول

**Endpoint:** `DELETE /api/harvests/{id}`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المحصول بنجاح"
}
```

---

## 📋 طلبات التقييم (Evaluation Requests)

### 1. جلب قائمة طلبات التقييم

**Endpoint:** `GET /api/eval-requests`

**Query Parameters:**
- `page` (optional)
- `per_page` (optional)
- `farmer_id` (optional): فلترة حسب المزارع
- `farm_id` (optional): فلترة حسب المزرعة
- `status` (optional): فلترة حسب الحالة (pending, approved, rejected, in_progress, completed)
- `priority` (optional): فلترة حسب الأولوية (low, normal, high, urgent)

**Success Response (200):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "farmer_id": 1,
      "farm_id": 1,
      "request_type": "تقييم جودة التربة",
      "request_date": "2024-01-15",
      "description": "نحتاج لتقييم جودة التربة",
      "status": "pending",
      "priority": "high",
      "notes": "عاجل",
      "farmer": {
        "id": 1,
        "user": {
          "name": "أحمد المزارع",
          "phone": "0501234567"
        }
      },
      "farm": {
        "id": 1,
        "name": "مزرعة النخيل"
      }
    }
  ],
  "total": 10
}
```

---

### 2. جلب طلب تقييم محدد

**Endpoint:** `GET /api/eval-requests/{id}`

**Success Response (200):**
```json
{
  "id": 1,
  "farmer_id": 1,
  "farm_id": 1,
  "request_type": "تقييم جودة التربة",
  "request_date": "2024-01-15",
  "description": "نحتاج لتقييم جودة التربة قبل الموسم الجديد",
  "status": "approved",
  "priority": "high",
  "notes": "تم الموافقة على الطلب",
  "created_at": "2024-01-15T10:00:00.000000Z",
  "farmer": {
    "id": 1,
    "user": {
      "id": 2,
      "name": "أحمد المزارع",
      "phone": "0501234567",
      "email": "ahmed@example.com"
    }
  },
  "farm": {
    "id": 1,
    "name": "مزرعة النخيل",
    "location": "الرياض - حي النخيل",
    "area": 5000
  },
  "report": {
    "id": 1,
    "evaluation_date": "2024-01-20",
    "report": "تقرير مفصل...",
    "recommendations": "توصيات..."
  }
}
```

---

### 3. إنشاء طلب تقييم جديد

**Endpoint:** `POST /api/eval-requests`

**Request Body:**
```json
{
  "farmer_id": 1,
  "farm_id": 1,
  "request_type": "تقييم مكافحة الآفات",
  "request_date": "2024-02-01",
  "description": "نعاني من آفات في المحصول",
  "priority": "urgent",
  "notes": "نحتاج تدخل عاجل"
}
```

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء طلب التقييم بنجاح",
  "eval_request": {
    "id": 5,
    "farmer_id": 1,
    "farm_id": 1,
    "request_type": "تقييم مكافحة الآفات",
    "status": "pending",
    "priority": "urgent"
  }
}
```

---

### 4. تحديث طلب تقييم

**Endpoint:** `PUT /api/eval-requests/{id}`

**Request Body:**
```json
{
  "description": "تحديث الوصف",
  "priority": "high",
  "notes": "ملاحظات إضافية"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث طلب التقييم بنجاح",
  "eval_request": {
    "id": 5,
    "description": "تحديث الوصف",
    "priority": "high"
  }
}
```

---

### 5. حذف طلب تقييم

**Endpoint:** `DELETE /api/eval-requests/{id}`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم حذف طلب التقييم بنجاح"
}
```

---

### 6. تحديث حالة طلب تقييم

**Endpoint:** `POST /api/eval-requests/{id}/update-status`

**Request Body:**
```json
{
  "status": "approved",
  "notes": "تم الموافقة على الطلب"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث حالة الطلب بنجاح",
  "eval_request": {
    "id": 5,
    "status": "approved"
  }
}
```

---

## 📄 تقارير الاستشاريين (Consultant Reports)

### 1. جلب قائمة التقارير

**Endpoint:** `GET /api/consultant-reports`

**Query Parameters:**
- `page` (optional)
- `per_page` (optional)
- `eval_request_id` (optional): فلترة حسب طلب التقييم
- `consultant_id` (optional): فلترة حسب الاستشاري

**Success Response (200):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "eval_request_id": 1,
      "consultant_id": 3,
      "evaluation_date": "2024-01-20",
      "report": "تقرير مفصل عن حالة المزرعة...",
      "recommendations": "التوصيات: 1- تحسين نظام الري...",
      "is_accepted": true,
      "quality_score": 8.5,
      "notes": "تقرير شامل",
      "created_at": "2024-01-20T00:00:00.000000Z",
      "consultant": {
        "id": 3,
        "user": {
          "name": "د. سارة الاستشارية",
          "phone": "0509999999"
        }
      },
      "eval_request": {
        "id": 1,
        "request_type": "تقييم جودة التربة",
        "farm": {
          "name": "مزرعة النخيل"
        }
      }
    }
  ],
  "total": 8
}
```

---

### 2. جلب تقرير محدد

**Endpoint:** `GET /api/consultant-reports/{id}`

**Success Response (200):**
```json
{
  "id": 1,
  "eval_request_id": 1,
  "consultant_id": 3,
  "evaluation_date": "2024-01-20",
  "report": "تقرير مفصل عن حالة المزرعة والتربة...",
  "recommendations": "التوصيات المقترحة:\n1- تحسين نظام الري\n2- استخدام أسمدة عضوية",
  "is_accepted": true,
  "quality_score": 8.5,
  "notes": "تقرير شامل ومفصل",
  "created_at": "2024-01-20T10:00:00.000000Z",
  "consultant": {
    "id": 3,
    "user": {
      "id": 4,
      "name": "د. سارة الاستشارية",
      "phone": "0509999999",
      "email": "sara@example.com"
    }
  },
  "eval_request": {
    "id": 1,
    "request_type": "تقييم جودة التربة",
    "farm": {
      "id": 1,
      "name": "مزرعة النخيل",
      "location": "الرياض"
    },
    "farmer": {
      "user": {
        "name": "أحمد المزارع"
      }
    }
  }
}
```

---

### 3. إنشاء تقرير جديد (Consultant Only)

**Endpoint:** `POST /api/consultant-reports`

**Request Body:**
```json
{
  "eval_request_id": 2,
  "evaluation_date": "2024-02-05",
  "report": "تقرير تقييم الآفات:\nتم فحص المزرعة ووجدنا...",
  "recommendations": "التوصيات:\n1- استخدام مبيدات عضوية\n2- تحسين التهوية",
  "quality_score": 7.5,
  "notes": "تقرير أولي"
}
```

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء التقرير بنجاح",
  "report": {
    "id": 5,
    "eval_request_id": 2,
    "consultant_id": 3,
    "evaluation_date": "2024-02-05"
  }
}
```

---

### 4. تحديث تقرير (Consultant Only)

**Endpoint:** `PUT /api/consultant-reports/{id}`

**Request Body:**
```json
{
  "report": "تقرير محدث مع مزيد من التفاصيل...",
  "recommendations": "توصيات محدثة...",
  "quality_score": 8.0,
  "notes": "تحديث بعد المراجعة"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث التقرير بنجاح",
  "report": {
    "id": 5,
    "quality_score": 8.0
  }
}
```

---

### 5. حذف تقرير (Consultant Only)

**Endpoint:** `DELETE /api/consultant-reports/{id}`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم حذف التقرير بنجاح"
}
```

---

## 🏷️ المزادات (Auctions)

### 1. جلب قائمة المزادات

**Endpoint:** `GET /api/auctions`

**Query Parameters:**
- `page` (optional)
- `per_page` (optional)
- `search` (optional): البحث في اسم المنتج
- `product_type` (optional): فلترة حسب نوع المنتج
- `status` (optional): فلترة حسب الحالة (pending, active, closed, cancelled)
- `sort_by` (optional): الترتيب (created_at, start_date, current_price)
- `sort_order` (optional): اتجاه الترتيب (asc, desc)

**Success Response (200):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "harvest_id": 1,
      "product_name": "تمور خلاص ممتازة",
      "product_type": "تمور",
      "quantity": 500,
      "unit": "kg",
      "starting_price": 45,
      "current_price": 52,
      "min_bid_increment": 2,
      "start_date": "2024-02-01T00:00:00.000000Z",
      "end_date": "2024-02-10T23:59:59.000000Z",
      "status": "active",
      "description": "تمور من الدرجة الأولى",
      "bids_count": 5,
      "highest_bidder": {
        "id": 10,
        "name": "محمد المشتري"
      },
      "harvest": {
        "id": 1,
        "farm": {
          "name": "مزرعة النخيل",
          "farmer": {
            "user": {
              "name": "أحمد المزارع"
            }
          }
        }
      }
    }
  ],
  "total": 12
}
```

---

### 2. جلب مزاد محدد

**Endpoint:** `GET /api/auctions/{id}`

**Success Response (200):**
```json
{
  "id": 1,
  "harvest_id": 1,
  "product_name": "تمور خلاص ممتازة",
  "product_type": "تمور",
  "quantity": 500,
  "unit": "kg",
  "starting_price": 45,
  "current_price": 52,
  "min_bid_increment": 2,
  "start_date": "2024-02-01T00:00:00.000000Z",
  "end_date": "2024-02-10T23:59:59.000000Z",
  "status": "active",
  "description": "تمور خلاص من الدرجة الأولى، محصول 2024",
  "terms_conditions": "الدفع خلال 3 أيام من انتهاء المزاد",
  "notes": "التوصيل متاح",
  "created_at": "2024-01-25T00:00:00.000000Z",
  "bids_count": 5,
  "highest_bidder": {
    "id": 10,
    "name": "محمد المشتري",
    "phone": "0508888888"
  },
  "harvest": {
    "id": 1,
    "quality_grade": "ممتاز",
    "farm": {
      "id": 1,
      "name": "مزرعة النخيل",
      "location": "الرياض",
      "farmer": {
        "id": 1,
        "user": {
          "id": 2,
          "name": "أحمد المزارع",
          "phone": "0501234567"
        }
      }
    }
  },
  "bids": [
    {
      "id": 1,
      "user_id": 10,
      "bid_amount": 52,
      "bid_time": "2024-02-05T14:30:00.000000Z",
      "user": {
        "name": "محمد المشتري"
      }
    }
  ]
}
```

---

### 3. إنشاء مزاد جديد

**Endpoint:** `POST /api/auctions`

**Request Body:**
```json
{
  "harvest_id": 2,
  "product_name": "تمور سكري فاخرة",
  "product_type": "تمور",
  "quantity": 300,
  "unit": "kg",
  "starting_price": 40,
  "min_bid_increment": 2,
  "start_date": "2024-03-01",
  "end_date": "2024-03-10",
  "description": "تمور سكري من أجود الأنواع",
  "terms_conditions": "الدفع نقداً أو تحويل بنكي",
  "notes": "التوصيل متاح لجميع مناطق المملكة"
}
```

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المزاد بنجاح",
  "auction": {
    "id": 10,
    "product_name": "تمور سكري فاخرة",
    "starting_price": 40,
    "status": "pending"
  }
}
```

---

### 4. تحديث مزاد

**Endpoint:** `PUT /api/auctions/{id}`

**Request Body:**
```json
{
  "description": "تمور سكري من أجود الأنواع - تحديث",
  "end_date": "2024-03-15",
  "notes": "تم تمديد المزاد"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث المزاد بنجاح",
  "auction": {
    "id": 10,
    "end_date": "2024-03-15"
  }
}
```

---

### 5. حذف مزاد

**Endpoint:** `DELETE /api/auctions/{id}`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المزاد بنجاح"
}
```

---

### 6. جلب إحصائيات المزادات

**Endpoint:** `GET /api/auctions-statistics`

**Success Response (200):**
```json
{
  "total_auctions": 50,
  "active_auctions": 12,
  "completed_auctions": 35,
  "cancelled_auctions": 3,
  "total_bids": 256,
  "average_bid_price": 48.5,
  "highest_auction_price": 120,
  "most_popular_product": "تمور خلاص"
}
```

---

### 7. تفعيل المزادات المجدولة

**Endpoint:** `POST /api/auctions/activate-scheduled`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تفعيل 3 مزادات مجدولة",
  "activated_count": 3
}
```

---

## 🚚 الخدمات اللوجستية (Logistics)

### 1. جلب قائمة الخدمات اللوجستية

**Endpoint:** `GET /api/logistics`

**Query Parameters:**
- `page` (optional)
- `per_page` (optional)
- `search` (optional): البحث في اسم الشركة، نوع الخدمة
- `service_type` (optional): فلترة حسب نوع الخدمة
- `status` (optional): فلترة حسب الحالة
- `sort_by` (optional)
- `sort_order` (optional)

**Success Response (200):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "company_name": "شركة النقل السريع",
      "service_type": "نقل محاصيل",
      "contact_person": "خالد النقل",
      "phone": "0506666666",
      "email": "khalid@transport.com",
      "vehicle_type": "شاحنة مبردة",
      "capacity": "5 أطنان",
      "price_per_km": 5,
      "coverage_area": "جميع مناطق المملكة",
      "status": "active",
      "rating": 4.5,
      "availability": "متاح",
      "created_at": "2024-01-01T00:00:00.000000Z"
    }
  ],
  "total": 15
}
```

---

### 2. جلب خدمة لوجستية محددة

**Endpoint:** `GET /api/logistics/{id}`

**Success Response (200):**
```json
{
  "id": 1,
  "company_name": "شركة النقل السريع",
  "service_type": "نقل محاصيل",
  "contact_person": "خالد النقل",
  "phone": "0506666666",
  "email": "khalid@transport.com",
  "address": "الرياض - حي العليا",
  "vehicle_type": "شاحنة مبردة",
  "capacity": "5 أطنان",
  "price_per_km": 5,
  "price_per_service": 500,
  "coverage_area": "جميع مناطق المملكة",
  "status": "active",
  "rating": 4.5,
  "availability": "متاح",
  "notes": "خدمة سريعة وموثوقة",
  "created_at": "2024-01-01T00:00:00.000000Z"
}
```

---

### 3. إنشاء خدمة لوجستية جديدة

**Endpoint:** `POST /api/logistics`

**Request Body:**
```json
{
  "company_name": "شركة التوصيل الممتاز",
  "service_type": "نقل محاصيل",
  "contact_person": "سعيد التوصيل",
  "phone": "0507777777",
  "email": "saeed@delivery.com",
  "address": "جدة - حي الحمراء",
  "vehicle_type": "شاحنة مبردة",
  "capacity": "3 أطنان",
  "price_per_km": 4,
  "price_per_service": 400,
  "coverage_area": "المنطقة الغربية",
  "status": "active",
  "availability": "متاح",
  "notes": "خدمة مميزة"
}
```

**Success Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء الخدمة اللوجستية بنجاح",
  "logistics": {
    "id": 10,
    "company_name": "شركة التوصيل الممتاز",
    "service_type": "نقل محاصيل"
  }
}
```

---

### 4. تحديث خدمة لوجستية

**Endpoint:** `PUT /api/logistics/{id}`

**Request Body:**
```json
{
  "price_per_km": 4.5,
  "availability": "غير متاح مؤقتاً",
  "notes": "تحت الصيانة"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث الخدمة اللوجستية بنجاح",
  "logistics": {
    "id": 10,
    "availability": "غير متاح مؤقتاً"
  }
}
```

---

### 5. حذف خدمة لوجستية

**Endpoint:** `DELETE /api/logistics/{id}`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم حذف الخدمة اللوجستية بنجاح"
}
```

---

### 6. الموافقة على خدمة لوجستية

**Endpoint:** `POST /api/logistics/{id}/approve`

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم الموافقة على الخدمة اللوجستية",
  "logistics": {
    "id": 10,
    "status": "approved"
  }
}
```

---

### 7. رفض خدمة لوجستية

**Endpoint:** `POST /api/logistics/{id}/reject`

**Request Body:**
```json
{
  "rejection_reason": "بيانات غير مكتملة"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "message": "تم رفض الخدمة اللوجستية",
  "logistics": {
    "id": 10,
    "status": "rejected"
  }
}
```

---

### 8. جلب إحصائيات الخدمات اللوجستية

**Endpoint:** `GET /api/logistics-statistics`

**Success Response (200):**
```json
{
  "total_services": 25,
  "active_services": 18,
  "pending_services": 5,
  "rejected_services": 2,
  "average_rating": 4.3,
  "total_deliveries": 150,
  "by_service_type": {
    "نقل محاصيل": 12,
    "تخزين": 8,
    "تغليف": 5
  }
}
```

---

## 📊 لوحة التحكم (Dashboard)

### 1. جلب إحصائيات لوحة التحكم

**Endpoint:** `GET /api/dashboard`

**Headers:**
```json
{
  "Authorization": "Bearer {token}"
}
```

**Success Response (200):**
```json
{
  "success": true,
  "data": {
    "users": {
      "total": 150,
      "active": 120,
      "inactive": 30,
      "by_role": {
        "admin": 5,
        "farmer": 80,
        "consultant": 15,
        "user": 50
      }
    },
    "farmers": {
      "total": 80,
      "active": 70,
      "with_farms": 65
    },
    "farms": {
      "total": 120,
      "active": 100,
      "inactive": 20,
      "total_area": 500000,
      "by_crop": {
        "نخيل": 50,
        "خضروات": 30,
        "فواكه": 25,
        "حبوب": 15
      }
    },
    "harvests": {
      "total": 250,
      "available": 150,
      "sold": 90,
      "reserved": 10,
      "total_quantity": 125000,
      "by_type": {
        "تمور": 100,
        "خضروات": 80,
        "فواكه": 70
      }
    },
    "eval_requests": {
      "total": 45,
      "pending": 12,
      "approved": 15,
      "in_progress": 10,
      "completed": 8,
      "by_priority": {
        "urgent": 5,
        "high": 15,
        "normal": 20,
        "low": 5
      }
    },
    "consultant_reports": {
      "total": 30,
      "accepted": 25,
      "pending_review": 5,
      "average_quality_score": 8.2
    },
    "auctions": {
      "total": 50,
      "active": 12,
      "pending": 5,
      "closed": 30,
      "cancelled": 3,
      "total_bids": 256,
      "average_price": 48.5
    },
    "logistics": {
      "total": 25,
      "active": 18,
      "pending": 5,
      "average_rating": 4.3,
      "total_deliveries": 150
    },
    "recent_activities": [
      {
        "type": "new_user",
        "message": "مستخدم جديد: أحمد محمد",
        "timestamp": "2024-02-10T10:30:00.000000Z"
      },
      {
        "type": "new_harvest",
        "message": "محصول جديد: تمور خلاص - 500 كجم",
        "timestamp": "2024-02-10T09:15:00.000000Z"
      }
    ]
  }
}
```

---

## ❌ معالجة الأخطاء

### HTTP Status Codes

| Code | المعنى | الوصف |
|------|--------|-------|
| 200 | OK | الطلب نجح |
| 201 | Created | تم إنشاء المورد بنجاح |
| 400 | Bad Request | طلب خاطئ |
| 401 | Unauthorized | غير مصرح |
| 403 | Forbidden | ممنوع |
| 404 | Not Found | غير موجود |
| 422 | Unprocessable Entity | خطأ في التحقق من البيانات |
| 500 | Internal Server Error | خطأ في الخادم |

### Error Response Examples

**401 Unauthorized:**
```json
{
  "success": false,
  "message": "Unauthenticated."
}
```

**403 Forbidden:**
```json
{
  "success": false,
  "message": "ليس لديك صلاحية للقيام بهذا الإجراء"
}
```

**404 Not Found:**
```json
{
  "success": false,
  "message": "المورد المطلوب غير موجود"
}
```

**422 Validation Error:**
```json
{
  "success": false,
  "message": "خطأ في البيانات المدخلة",
  "errors": {
    "email": [
      "البريد الإلكتروني مطلوب",
      "البريد الإلكتروني يجب أن يكون صالحاً"
    ],
    "password": [
      "كلمة المرور يجب أن تكون 8 أحرف على الأقل"
    ]
  }
}
```

**500 Internal Server Error:**
```json
{
  "success": false,
  "message": "حدث خطأ في الخادم. يرجى المحاولة مرة أخرى لاحقاً"
}
```

---

## 📱 أمثلة Flutter

### 1. إعداد HTTP Client

```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = 'http://your-domain.com/api';
  static String? authToken;

  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (authToken != null) 'Authorization': 'Bearer $authToken',
  };

  static Future<Map<String, dynamic>> get(String endpoint) async {
    final response = await http.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> put(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> delete(String endpoint) async {
    final response = await http.delete(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
    );
    return _handleResponse(response);
  }

  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('غير مصرح. يرجى تسجيل الدخول مرة أخرى');
    } else if (response.statusCode == 403) {
      throw Exception('ليس لديك صلاحية للقيام بهذا الإجراء');
    } else if (response.statusCode == 404) {
      throw Exception('المورد المطلوب غير موجود');
    } else if (response.statusCode == 422) {
      final data = json.decode(response.body);
      throw ValidationException(data['errors']);
    } else {
      throw Exception('حدث خطأ في الخادم');
    }
  }
}

class ValidationException implements Exception {
  final Map<String, dynamic> errors;
  ValidationException(this.errors);
}
```

### 2. تسجيل الدخول

```dart
class AuthService {
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final response = await ApiService.post('/login', {
      'email': email,
      'password': password,
    });

    if (response['success'] == true) {
      ApiService.authToken = response['token'];
      // حفظ التوكن محلياً
      await _saveToken(response['token']);
      return response;
    } else {
      throw Exception(response['message']);
    }
  }

  static Future<void> logout() async {
    await ApiService.post('/logout', {});
    ApiService.authToken = null;
    await _removeToken();
  }

  static Future<void> _saveToken(String token) async {
    // استخدم SharedPreferences أو Hive
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // await prefs.setString('auth_token', token);
  }

  static Future<void> _removeToken() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // await prefs.remove('auth_token');
  }
}
```

### 3. جلب قائمة المزارع

```dart
class FarmService {
  static Future<List<Farm>> getFarms({
    int page = 1,
    int perPage = 10,
    String? search,
  }) async {
    String endpoint = '/farms?page=$page&per_page=$perPage';
    if (search != null && search.isNotEmpty) {
      endpoint += '&search=$search';
    }

    final response = await ApiService.get(endpoint);
    
    final List<dynamic> data = response['data'];
    return data.map((json) => Farm.fromJson(json)).toList();
  }

  static Future<Farm> getFarm(int id) async {
    final response = await ApiService.get('/farms/$id');
    return Farm.fromJson(response);
  }

  static Future<Farm> createFarm(Map<String, dynamic> data) async {
    final response = await ApiService.post('/farms', data);
    return Farm.fromJson(response['farm']);
  }

  static Future<Farm> updateFarm(int id, Map<String, dynamic> data) async {
    final response = await ApiService.put('/farms/$id', data);
    return Farm.fromJson(response['farm']);
  }

  static Future<void> deleteFarm(int id) async {
    await ApiService.delete('/farms/$id');
  }
}
```

### 4. Model Example

```dart
class Farm {
  final int id;
  final String name;
  final int farmerId;
  final String location;
  final double area;
  final String crop;
  final String status;
  final Farmer? farmer;

  Farm({
    required this.id,
    required this.name,
    required this.farmerId,
    required this.location,
    required this.area,
    required this.crop,
    required this.status,
    this.farmer,
  });

  factory Farm.fromJson(Map<String, dynamic> json) {
    return Farm(
      id: json['id'],
      name: json['name'],
      farmerId: json['farmer_id'],
      location: json['location'],
      area: json['area'].toDouble(),
      crop: json['crop'],
      status: json['status'],
      farmer: json['farmer'] != null ? Farmer.fromJson(json['farmer']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'farmer_id': farmerId,
      'location': location,
      'area': area,
      'crop': crop,
      'status': status,
    };
  }
}
```

### 5. Widget Example - Login Screen

```dart
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _login() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await AuthService.login(
        _emailController.text,
        _passwordController.text,
      );

      // الانتقال إلى الصفحة الرئيسية
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تسجيل الدخول')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'البريد الإلكتروني'),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: 'كلمة المرور'),
              obscureText: true,
            ),
            SizedBox(height: 24),
            if (_errorMessage != null)
              Text(_errorMessage!, style: TextStyle(color: Colors.red)),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _login,
              child: _isLoading
                  ? CircularProgressIndicator()
                  : Text('تسجيل الدخول'),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 🎉 الخاتمة

هذه الوثيقة تحتوي على جميع الـ API endpoints التي تحتاجها لتطوير تطبيق Flutter.

**ملاحظات مهمة:**
- جميع الـ endpoints تتطلب Header `Authorization: Bearer {token}` باستثناء endpoints المصادقة
- استخدم HTTPS في بيئة الإنتاج
- احفظ التوكن بشكل آمن في التطبيق
- تعامل مع الأخطاء بشكل صحيح
- استخدم Pagination للقوائم الطويلة

**للدعم:**
- البريد الإلكتروني: support@example.com
- الهاتف: 0500000000

---

**آخر تحديث:** February 2024  
**الإصدار:** 1.0

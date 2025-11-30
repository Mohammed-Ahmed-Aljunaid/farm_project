# 📱 توثيق API الكامل لتطبيق Flutter - منصة ثمور

## 📋 جدول المحتويات
- [نظرة عامة](#نظرة-عامة)
- [المصادقة](#المصادقة)
- [المستخدمون](#المستخدمون)
- [المزارعون](#المزارعون)
- [المزارع](#المزارع)
- [المحاصيل](#المحاصيل)
- [طلبات التقييم](#طلبات-التقييم)
- [تقارير الاستشاريين](#تقارير-الاستشاريين)
- [المزادات](#المزادات)
- [الخدمات اللوجستية](#الخدمات-اللوجستية)
- [لوحة التحكم](#لوحة-التحكم)
- [معالجة الأخطاء](#معالجة-الأخطاء)

---

## 🌐 نظرة عامة

### Base URL
```
http://your-domain.com/api
```

### Headers المطلوبة
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {token}  // للمسارات المحمية فقط
```

### استجابات API القياسية

#### نجاح
```json
{
  "success": true,
  "message": "رسالة النجاح",
  "data": {}
}
```

#### خطأ
```json
{
  "success": false,
  "message": "رسالة الخطأ",
  "errors": {}
}
```

---

## 🔐 المصادقة

### 1. تسجيل الدخول
**POST** `/login`

```json
// Request
{
  "email": "user@example.com",
  "password": "password123"
}

// Response (200)
{
  "success": true,
  "message": "تم تسجيل الدخول بنجاح",
  "token": "1|abcdef123456...",
  "user": {
    "id": 1,
    "name": "محمد أحمد",
    "email": "user@example.com",
    "role": "admin",
    "is_active": true,
    "phone": "967771234567",
    "city": "صنعاء",
    "address": "حي السلام"
  }
}
```

### 2. التسجيل
**POST** `/register`

```json
// Request
{
  "name": "محمد أحمد",
  "email": "user@example.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "0501234567",
  "city": "الرياض",
  "address": "حي السلام",
  "national_id": "1234567890",
  "role": "farmer"
}

// Response (201)
{
  "success": true,
  "message": "تم التسجيل بنجاح. يرجى انتظار موافقة المسؤول.",
  "token": "2|xyz789...",
  "user": {...}
}
```

### 3. جلب بيانات المستخدم الحالي
**GET** `/user` 🔒

```json
// Response (200)
{
  "success": true,
  "user": {
    "id": 1,
    "name": "محمد أحمد",
    "email": "user@example.com",
    "role": "admin",
    "is_active": true
  }
}
```

### 4. نسيت كلمة المرور
**POST** `/forgot-password`

```json
// Request
{
  "email": "user@example.com"
}

// Response (200)
{
  "success": true,
  "message": "تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني"
}
```

### 5. إعادة تعيين كلمة المرور
**POST** `/reset-password`

```json
// Request
{
  "token": "reset-token-here",
  "email": "user@example.com",
  "password": "newpassword123",
  "password_confirmation": "newpassword123"
}

// Response (200)
{
  "success": true,
  "message": "تم إعادة تعيين كلمة المرور بنجاح"
}
```

### 6. تسجيل الخروج
**POST** `/logout` 🔒

```json
// Response (200)
{
  "success": true,
  "message": "تم تسجيل الخروج بنجاح"
}
```

---

## 👥 المستخدمون

### 1. قائمة المستخدمين
**GET** `/users` 🔒 (Admin فقط)

**Query Parameters:**
- `role` - تصفية حسب الدور (admin, farmer, consultant, user)
- `is_active` - تصفية حسب الحالة (0, 1)
- `search` - البحث في الاسم، البريد، الهاتف
- `page` - رقم الصفحة (افتراضي: 1)
- `per_page` - عدد العناصر في الصفحة (افتراضي: 10)

```json
// Response (200)
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "name": "محمد أحمد",
      "email": "user@example.com",
      "role": "admin",
      "is_active": true,
      "phone": "0501234567",
      "city": "الرياض"
    }
  ],
  "total": 50,
  "per_page": 10,
  "last_page": 5
}
```

### 2. إنشاء مستخدم جديد
**POST** `/users` 🔒 (Admin فقط)

```json
// Request
{
  "name": "أحمد محمد",
  "email": "ahmed@example.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "0509876543",
  "city": "جدة",
  "address": "حي الفيصلية",
  "national_id": "9876543210",
  "role": "farmer",
  "is_active": true
}

// Response (201)
{
  "id": 2,
  "name": "أحمد محمد",
  "email": "ahmed@example.com",
  "role": "farmer",
  "is_active": true
}
```

### 3. عرض مستخدم محدد
**GET** `/users/{id}` 🔒

```json
// Response (200)
{
  "id": 1,
  "name": "محمد أحمد",
  "email": "user@example.com",
  "phone": "0501234567",
  "city": "الرياض",
  "address": "حي السلام",
  "national_id": "1234567890",
  "role": "admin",
  "is_active": true,
  "created_at": "2024-01-01T00:00:00.000000Z"
}
```

### 4. تحديث مستخدم
**PUT** `/users/{id}` 🔒 (Admin فقط)

```json
// Request (جميع الحقول اختيارية)
{
  "name": "محمد أحمد المحدث",
  "email": "newemail@example.com",
  "phone": "0501111111",
  "city": "الدمام",
  "role": "consultant",
  "is_active": false
}

// Response (200)
{
  "id": 1,
  "name": "محمد أحمد المحدث",
  "email": "newemail@example.com",
  "role": "consultant"
}
```

### 5. حذف مستخدم
**DELETE** `/users/{id}` 🔒 (Admin فقط)

```json
// Response (204)
// No content
```

### 6. تبديل حالة المستخدم
**POST** `/users/{id}/toggle-status` 🔒 (Admin فقط)

```json
// Response (200)
{
  "message": "تم تفعيل المستخدم بنجاح",
  "is_active": true
}
```

---

## 🌾 المزارعون

### 1. قائمة المزارعين
**GET** `/farmers` 🔒

**Query Parameters:**
- `search` - البحث في اسم المزارع
- `page` - رقم الصفحة

```json
// Response (200)
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "user_id": 5,
      "user": {
        "id": 5,
        "name": "مزارع أحمد",
        "email": "farmer@example.com",
        "phone": "0501234567"
      },
      "created_by": 1,
      "created_at": "2024-01-01T00:00:00.000000Z"
    }
  ],
  "total": 25
}
```

### 2. إنشاء مزارع جديد
**POST** `/farmers` 🔒 (Admin فقط)

```json
// Request
{
  "user_id": 5
}

// Response (201)
{
  "id": 1,
  "user_id": 5,
  "created_by": 1,
  "user": {
    "id": 5,
    "name": "مزارع أحمد",
    "email": "farmer@example.com"
  }
}
```

### 3. عرض مزارع محدد
**GET** `/farmers/{id}` 🔒

```json
// Response (200)
{
  "id": 1,
  "user_id": 5,
  "user": {
    "id": 5,
    "name": "مزارع أحمد",
    "email": "farmer@example.com",
    "phone": "0501234567",
    "city": "الأحساء"
  },
  "farms": [
    {
      "id": 1,
      "name": "مزرعة الخير",
      "location": "الأحساء",
      "area": 5000.00
    }
  ],
  "created_by": 1,
  "created_at": "2024-01-01T00:00:00.000000Z"
}
```

### 4. تحديث مزارع
**PUT** `/farmers/{id}` 🔒 (Admin فقط)

```json
// Request
{
  "user_id": 6
}

// Response (200)
{
  "id": 1,
  "user_id": 6
}
```

### 5. حذف مزارع
**DELETE** `/farmers/{id}` 🔒 (Admin فقط)

```json
// Response (204)
// No content
```

---

## 🏡 المزارع

### 1. قائمة المزارع
**GET** `/farms` 🔒

**Query Parameters:**
- `search` - البحث في اسم المزرعة أو الموقع
- `status` - تصفية حسب الحالة (active, inactive)
- `farmer_id` - تصفية حسب المزارع
- `page` - رقم الصفحة

```json
// Response (200)
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "farmer_id": 1,
      "name": "مزرعة الخير",
      "location": "الأحساء",
      "area": 5000.00,
      "status": "active",
      "soil_type": "طينية",
      "water_source": "بئر جوفي",
      "crops_grown": "نخيل، خضروات",
      "farmer": {
        "id": 1,
        "user": {
          "name": "مزارع أحمد"
        }
      }
    }
  ],
  "total": 30
}
```

### 2. إنشاء مزرعة جديدة
**POST** `/farms` 🔒

```json
// Request
{
  "farmer_id": 1,
  "name": "مزرعة النخيل",
  "location": "القصيم",
  "area": 10000.00,
  "soil_type": "رملية",
  "water_source": "قناة ري",
  "crops_grown": "نخيل تمر",
  "status": "active"
}

// Response (201)
{
  "id": 2,
  "farmer_id": 1,
  "name": "مزرعة النخيل",
  "location": "القصيم",
  "area": 10000.00,
  "status": "active"
}
```

### 3. عرض مزرعة محددة
**GET** `/farms/{id}` 🔒

```json
// Response (200)
{
  "id": 1,
  "farmer_id": 1,
  "name": "مزرعة الخير",
  "location": "الأحساء",
  "area": 5000.00,
  "soil_type": "طينية",
  "water_source": "بئر جوفي",
  "crops_grown": "نخيل، خضروات",
  "status": "active",
  "farmer": {
    "id": 1,
    "user": {
      "id": 5,
      "name": "مزارع أحمد",
      "phone": "0501234567"
    }
  },
  "harvests": [
    {
      "id": 1,
      "product_name": "تمر سكري",
      "quantity": 1000
    }
  ],
  "eval_requests": [],
  "created_at": "2024-01-01T00:00:00.000000Z"
}
```

### 4. تحديث مزرعة
**PUT** `/farms/{id}` 🔒

```json
// Request (جميع الحقول اختيارية)
{
  "name": "مزرعة الخير المحدثة",
  "area": 5500.00,
  "status": "active"
}

// Response (200)
{
  "id": 1,
  "name": "مزرعة الخير المحدثة",
  "area": 5500.00,
  "status": "active"
}
```

### 5. حذف مزرعة
**DELETE** `/farms/{id}` 🔒

```json
// Response (204)
// No content
```

### 6. تبديل حالة المزرعة
**POST** `/farms/{id}/toggle-status` 🔒

```json
// Response (200)
{
  "message": "تم تفعيل المزرعة بنجاح",
  "status": "active"
}
```

### 7. مزارع مزارع معين
**GET** `/farmers/{id}/farms` 🔒

```json
// Response (200)
[
  {
    "id": 1,
    "name": "مزرعة الخير",
    "location": "الأحساء",
    "area": 5000.00,
    "status": "active"
  },
  {
    "id": 2,
    "name": "مزرعة النخيل",
    "location": "القصيم",
    "area": 10000.00,
    "status": "active"
  }
]
```

---

## 🌱 المحاصيل

### 1. قائمة المحاصيل
**GET** `/harvests` 🔒

**Query Parameters:**
- `search` - البحث في اسم المنتج
- `farm_id` - تصفية حسب المزرعة
- `status` - تصفية حسب الحالة (available, sold, reserved)
- `page` - رقم الصفحة

```json
// Response (200)
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "farm_id": 1,
      "product_name": "تمر سكري",
      "quantity": 1000.00,
      "unit": "كيلو",
      "harvest_date": "2024-08-01",
      "quality_grade": "ممتاز",
      "price_per_unit": 50.00,
      "status": "available",
      "storage_location": "مخزن المزرعة",
      "farm": {
        "id": 1,
        "name": "مزرعة الخير",
        "location": "الأحساء"
      }
    }
  ],
  "total": 40
}
```

### 2. إنشاء محصول جديد
**POST** `/harvests` 🔒

```json
// Request
{
  "farm_id": 1,
  "product_name": "تمر خلاص",
  "quantity": 800.00,
  "unit": "كيلو",
  "harvest_date": "2024-08-15",
  "quality_grade": "جيد جداً",
  "price_per_unit": 45.00,
  "status": "available",
  "storage_location": "مخزن بارد"
}

// Response (201)
{
  "id": 2,
  "farm_id": 1,
  "product_name": "تمر خلاص",
  "quantity": 800.00,
  "unit": "كيلو",
  "price_per_unit": 45.00,
  "status": "available"
}
```

### 3. عرض محصول محدد
**GET** `/harvests/{id}` 🔒

```json
// Response (200)
{
  "id": 1,
  "farm_id": 1,
  "product_name": "تمر سكري",
  "quantity": 1000.00,
  "unit": "كيلو",
  "harvest_date": "2024-08-01",
  "quality_grade": "ممتاز",
  "price_per_unit": 50.00,
  "status": "available",
  "storage_location": "مخزن المزرعة",
  "notes": null,
  "farm": {
    "id": 1,
    "name": "مزرعة الخير",
    "location": "الأحساء",
    "farmer": {
      "id": 1,
      "user": {
        "name": "مزارع أحمد",
        "phone": "0501234567"
      }
    }
  },
  "created_at": "2024-01-01T00:00:00.000000Z"
}
```

### 4. تحديث محصول
**PUT** `/harvests/{id}` 🔒

```json
// Request (جميع الحقول اختيارية)
{
  "quantity": 950.00,
  "price_per_unit": 55.00,
  "status": "reserved"
}

// Response (200)
{
  "id": 1,
  "quantity": 950.00,
  "price_per_unit": 55.00,
  "status": "reserved"
}
```

### 5. حذف محصول
**DELETE** `/harvests/{id}` 🔒

```json
// Response (204)
// No content
```

### 6. محاصيل مزرعة معينة
**GET** `/farms/{id}/harvests` 🔒

```json
// Response (200)
[
  {
    "id": 1,
    "product_name": "تمر سكري",
    "quantity": 1000.00,
    "unit": "كيلو",
    "price_per_unit": 50.00,
    "status": "available"
  },
  {
    "id": 2,
    "product_name": "تمر خلاص",
    "quantity": 800.00,
    "unit": "كيلو",
    "price_per_unit": 45.00,
    "status": "available"
  }
]
```

---

## 📝 طلبات التقييم

### 1. قائمة طلبات التقييم
**GET** `/eval-requests` 🔒

**Query Parameters:**
- `status` - تصفية حسب الحالة (pending, in_progress, completed, cancelled)
- `farm_id` - تصفية حسب المزرعة
- `farmer_id` - تصفية حسب المزارع
- `page` - رقم الصفحة

```json
// Response (200)
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "farm_id": 1,
      "farmer_id": 1,
      "request_type": "soil_analysis",
      "status": "pending",
      "request_date": "2024-01-15",
      "description": "تحليل التربة قبل الزراعة",
      "farm": {
        "id": 1,
        "name": "مزرعة الخير",
        "location": "الأحساء"
      },
      "farmer": {
        "id": 1,
        "user": {
          "name": "مزارع أحمد"
        }
      }
    }
  ],
  "total": 20
}
```

### 2. إنشاء طلب تقييم جديد
**POST** `/eval-requests` 🔒

```json
// Request
{
  "farm_id": 1,
  "farmer_id": 1,
  "request_type": "crop_health",
  "description": "فحص صحة المحاصيل",
  "request_date": "2024-02-01",
  "status": "pending"
}

// Response (201)
{
  "id": 2,
  "farm_id": 1,
  "farmer_id": 1,
  "request_type": "crop_health",
  "status": "pending",
  "request_date": "2024-02-01"
}
```

### 3. عرض طلب تقييم محدد
**GET** `/eval-requests/{id}` 🔒

```json
// Response (200)
{
  "id": 1,
  "farm_id": 1,
  "farmer_id": 1,
  "request_type": "soil_analysis",
  "status": "completed",
  "request_date": "2024-01-15",
  "description": "تحليل التربة قبل الزراعة",
  "farm": {
    "id": 1,
    "name": "مزرعة الخير",
    "location": "الأحساء"
  },
  "farmer": {
    "id": 1,
    "user": {
      "name": "مزارع أحمد",
      "phone": "0501234567"
    }
  },
  "consultant_report": {
    "id": 1,
    "consultant_id": 3,
    "is_accepted": true,
    "recommendations": "التربة مناسبة للزراعة",
    "consultant": {
      "name": "د. أحمد الاستشاري"
    }
  }
}
```

### 4. تحديث طلب تقييم
**PUT** `/eval-requests/{id}` 🔒

```json
// Request
{
  "status": "in_progress",
  "description": "تحليل التربة والمياه"
}

// Response (200)
{
  "id": 1,
  "status": "in_progress",
  "description": "تحليل التربة والمياه"
}
```

### 5. تحديث حالة الطلب
**POST** `/eval-requests/{id}/update-status` 🔒

```json
// Request
{
  "status": "completed"
}

// Response (200)
{
  "message": "تم تحديث حالة الطلب بنجاح",
  "status": "completed"
}
```

### 6. حذف طلب تقييم
**DELETE** `/eval-requests/{id}` 🔒

```json
// Response (204)
// No content
```

### 7. طلبات تقييم مزرعة معينة
**GET** `/farms/{id}/eval-requests` 🔒

```json
// Response (200)
[
  {
    "id": 1,
    "request_type": "soil_analysis",
    "status": "completed",
    "request_date": "2024-01-15"
  },
  {
    "id": 2,
    "request_type": "crop_health",
    "status": "pending",
    "request_date": "2024-02-01"
  }
]
```

---

## 📊 تقارير الاستشاريين

### 1. قائمة التقارير
**GET** `/consultant-reports` 🔒

**Query Parameters:**
- `consultant_id` - تصفية حسب الاستشاري
- `eval_request_id` - تصفية حسب طلب التقييم
- `is_accepted` - تصفية حسب القبول (0, 1)
- `page` - رقم الصفحة

```json
// Response (200)
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "eval_request_id": 1,
      "consultant_id": 3,
      "is_accepted": true,
      "recommendations": "التربة مناسبة للزراعة",
      "consultant": {
        "id": 3,
        "name": "د. أحمد الاستشاري",
        "email": "consultant@example.com"
      },
      "eval_request": {
        "id": 1,
        "farm": {
          "name": "مزرعة الخير"
        }
      }
    }
  ],
  "total": 15
}
```

### 2. إنشاء تقرير جديد
**POST** `/consultant-reports` 🔒 (Consultant فقط)

```json
// Request
{
  "eval_request_id": 2,
  "is_accepted": true,
  "recommendations": "ينصح بزراعة النخيل في هذه المنطقة"
}

// Response (201)
{
  "id": 2,
  "eval_request_id": 2,
  "consultant_id": 3,
  "is_accepted": true,
  "recommendations": "ينصح بزراعة النخيل في هذه المنطقة"
}
```

### 3. عرض تقرير محدد
**GET** `/consultant-reports/{id}` 🔒

```json
// Response (200)
{
  "id": 1,
  "eval_request_id": 1,
  "consultant_id": 3,
  "is_accepted": true,
  "recommendations": "التربة مناسبة للزراعة",
  "consultant": {
    "id": 3,
    "name": "د. أحمد الاستشاري",
    "email": "consultant@example.com",
    "phone": "0509876543"
  },
  "eval_request": {
    "id": 1,
    "farm_id": 1,
    "request_type": "soil_analysis",
    "description": "تحليل التربة قبل الزراعة",
    "farm": {
      "id": 1,
      "name": "مزرعة الخير",
      "location": "الأحساء"
    }
  },
  "created_at": "2024-01-20T00:00:00.000000Z"
}
```

### 4. تحديث تقرير
**PUT** `/consultant-reports/{id}` 🔒 (Consultant فقط)

```json
// Request
{
  "is_accepted": false,
  "recommendations": "يجب إجراء فحوصات إضافية"
}

// Response (200)
{
  "id": 1,
  "is_accepted": false,
  "recommendations": "يجب إجراء فحوصات إضافية"
}
```

### 5. حذف تقرير
**DELETE** `/consultant-reports/{id}` 🔒 (Consultant أو Admin)

```json
// Response (204)
// No content
```

---

## 🎯 المزادات

### 1. قائمة المزادات
**GET** `/auctions` 🔒

**Query Parameters:**
- `status` - تصفية حسب الحالة (pending, active, closed, cancelled)
- `product_type` - تصفية حسب نوع المنتج
- `search` - البحث في اسم المنتج أو الوصف
- `sort_by` - الترتيب حسب (current_price, end_date, created_at)
- `sort_order` - اتجاه الترتيب (asc, desc)
- `page` - رقم الصفحة

```json
// Response (200)
{
  "success": true,
  "data": {
    "current_page": 1,
    "data": [
      {
        "id": 1,
        "product_name": "تمر سكري فاخر",
        "product_type": "dates",
        "description": "تمر سكري من مزرعة الخير",
        "quantity": 1000.00,
        "unit": "كيلو",
        "starting_price": 40.00,
        "current_price": 52.00,
        "reserve_price": 45.00,
        "status": "active",
        "start_date": "2024-01-01",
        "end_date": "2024-01-10",
        "seller_id": 5,
        "total_bids": 8,
        "seller": {
          "name": "مزارع أحمد"
        }
      }
    ],
    "total": 12,
    "per_page": 15
  },
  "message": "تم جلب المزادات بنجاح"
}
```

### 2. إنشاء مزاد جديد
**POST** `/auctions` 🔒

```json
// Request
{
  "product_name": "تمر خلاص ممتاز",
  "product_type": "dates",
  "description": "تمر خلاص من القصيم",
  "quantity": 800.00,
  "unit": "كيلو",
  "starting_price": 35.00,
  "reserve_price": 40.00,
  "start_date": "2024-02-01",
  "end_date": "2024-02-10",
  "quality_grade": "ممتاز",
  "harvest_date": "2024-01-15",
  "storage_conditions": "مخزن بارد"
}

// Response (201)
{
  "success": true,
  "data": {
    "id": 2,
    "product_name": "تمر خلاص ممتاز",
    "starting_price": 35.00,
    "current_price": 35.00,
    "status": "pending",
    "seller_id": 5
  },
  "message": "تم إنشاء المزاد بنجاح"
}
```

### 3. عرض مزاد محدد
**GET** `/auctions/{id}` 🔒

```json
// Response (200)
{
  "success": true,
  "data": {
    "id": 1,
    "product_name": "تمر سكري فاخر",
    "product_type": "dates",
    "description": "تمر سكري من مزرعة الخير",
    "quantity": 1000.00,
    "unit": "كيلو",
    "starting_price": 40.00,
    "current_price": 52.00,
    "reserve_price": 45.00,
    "status": "active",
    "start_date": "2024-01-01",
    "end_date": "2024-01-10",
    "quality_grade": "ممتاز",
    "harvest_date": "2023-12-15",
    "storage_conditions": "مخزن بارد",
    "seller_id": 5,
    "seller": {
      "id": 5,
      "name": "مزارع أحمد",
      "email": "farmer@example.com",
      "phone": "0501234567"
    },
    "bids": [
      {
        "id": 1,
        "amount": 52.00,
        "bidder": {
          "name": "محمد التاجر"
        },
        "created_at": "2024-01-05T10:30:00.000000Z"
      }
    ],
    "total_bids": 8
  },
  "message": "تم جلب بيانات المزاد بنجاح"
}
```

### 4. تحديث مزاد
**PUT** `/auctions/{id}` 🔒

```json
// Request
{
  "description": "تمر سكري فاخر من الأحساء - عرض خاص",
  "status": "active"
}

// Response (200)
{
  "success": true,
  "data": {
    "id": 1,
    "description": "تمر سكري فاخر من الأحساء - عرض خاص",
    "status": "active"
  },
  "message": "تم تحديث المزاد بنجاح"
}
```

### 5. حذف مزاد
**DELETE** `/auctions/{id}` 🔒 (Admin فقط)

```json
// Response (200)
{
  "success": true,
  "message": "تم حذف المزاد بنجاح"
}
```

### 6. إحصائيات المزادات
**GET** `/auctions-statistics` 🔒

```json
// Response (200)
{
  "success": true,
  "data": {
    "total": 25,
    "active": 8,
    "closed": 12,
    "pending": 3,
    "cancelled": 2,
    "by_product_type": {
      "dates": 15,
      "vegetables": 7,
      "fruits": 3
    },
    "total_bids": 156,
    "average_price": 47.50
  },
  "message": "تم جلب الإحصائيات بنجاح"
}
```

### 7. تفعيل المزادات المجدولة
**POST** `/auctions/activate-scheduled` 🔒 (Admin فقط)

```json
// Response (200)
{
  "success": true,
  "data": {
    "activated_count": 3
  },
  "message": "تم تفعيل 3 مزاد(ات) مجدول"
}
```

---

## 🚚 الخدمات اللوجستية

### 1. قائمة الخدمات اللوجستية
**GET** `/logistics` 🔒

**Query Parameters:**
- `service_type` - نوع الخدمة (transport, storage, packaging, delivery, cold_chain, other)
- `status` - الحالة (active, inactive, pending_approval)
- `location` - المنطقة المغطاة
- `temperature_controlled` - تبريد (0, 1)
- `available_24_7` - متاح 24/7 (0, 1)
- `search` - البحث في الاسم أو الوصف
- `sort_by` - الترتيب (rating, base_price, name)
- `sort_order` - اتجاه الترتيب (asc, desc)
- `per_page` - عدد العناصر (افتراضي: 15)

```json
// Response (200)
{
  "success": true,
  "data": {
    "current_page": 1,
    "data": [
      {
        "id": 1,
        "name": "شركة النقل السريع",
        "description": "خدمات نقل زراعية",
        "service_type": "transport",
        "provider_name": "محمد النقل",
        "provider_phone": "0501234567",
        "provider_email": "transport@example.com",
        "coverage_areas": "الرياض، جدة، الدمام",
        "base_price": 500.00,
        "pricing_type": "per_km",
        "vehicle_types": ["شاحنة صغيرة", "شاحنة كبيرة"],
        "temperature_controlled": true,
        "available_24_7": false,
        "status": "active",
        "rating": 4.5,
        "total_ratings": 28,
        "working_hours": {
          "saturday": "08:00-18:00",
          "sunday": "08:00-18:00"
        }
      }
    ],
    "total": 18,
    "per_page": 15
  },
  "message": "تم جلب الخدمات اللوجستية بنجاح"
}
```

### 2. إنشاء خدمة لوجستية جديدة
**POST** `/logistics` 🔒

```json
// Request
{
  "name": "شركة التخزين البارد",
  "description": "خدمات تخزين بارد للمنتجات الزراعية",
  "service_type": "storage",
  "provider_name": "أحمد التخزين",
  "provider_phone": "0509876543",
  "provider_email": "storage@example.com",
  "coverage_areas": "الرياض، القصيم",
  "base_price": 1000.00,
  "pricing_type": "per_month",
  "vehicle_types": null,
  "temperature_controlled": true,
  "available_24_7": true,
  "terms_conditions": "الدفع مقدماً",
  "working_hours": {
    "saturday": "00:00-23:59",
    "sunday": "00:00-23:59"
  },
  "special_requirements": "يجب التعبئة المناسبة"
}

// Response (201)
{
  "success": true,
  "data": {
    "id": 2,
    "name": "شركة التخزين البارد",
    "service_type": "storage",
    "status": "pending_approval"
  },
  "message": "تم إنشاء الخدمة اللوجستية بنجاح"
}
```

### 3. عرض خدمة لوجستية محددة
**GET** `/logistics/{id}` 🔒

```json
// Response (200)
{
  "success": true,
  "data": {
    "id": 1,
    "name": "شركة النقل السريع",
    "description": "خدمات نقل زراعية متخصصة",
    "service_type": "transport",
    "provider_name": "محمد النقل",
    "provider_phone": "0501234567",
    "provider_email": "transport@example.com",
    "coverage_areas": "الرياض، جدة، الدمام",
    "base_price": 500.00,
    "pricing_type": "per_km",
    "vehicle_types": ["شاحنة صغيرة", "شاحنة كبيرة"],
    "temperature_controlled": true,
    "available_24_7": false,
    "terms_conditions": "الدفع عند الاستلام",
    "status": "active",
    "rating": 4.5,
    "total_ratings": 28,
    "working_hours": {
      "saturday": "08:00-18:00",
      "sunday": "08:00-18:00",
      "monday": "08:00-18:00"
    },
    "special_requirements": "يجب التعبئة الجيدة",
    "created_at": "2024-01-01T00:00:00.000000Z"
  },
  "message": "تم جلب بيانات الخدمة اللوجستية بنجاح"
}
```

### 4. تحديث خدمة لوجستية
**PUT** `/logistics/{id}` 🔒

```json
// Request
{
  "name": "شركة النقل السريع المحدثة",
  "base_price": 550.00,
  "coverage_areas": "الرياض، جدة، الدمام، الأحساء"
}

// Response (200)
{
  "success": true,
  "data": {
    "id": 1,
    "name": "شركة النقل السريع المحدثة",
    "base_price": 550.00,
    "coverage_areas": "الرياض، جدة، الدمام، الأحساء"
  },
  "message": "تم تحديث الخدمة اللوجستية بنجاح"
}
```

### 5. حذف خدمة لوجستية
**DELETE** `/logistics/{id}` 🔒 (Admin فقط)

```json
// Response (200)
{
  "success": true,
  "message": "تم حذف الخدمة اللوجستية بنجاح"
}
```

### 6. الموافقة على خدمة لوجستية
**POST** `/logistics/{id}/approve` 🔒 (Admin فقط)

```json
// Response (200)
{
  "success": true,
  "data": {
    "id": 2,
    "status": "active"
  },
  "message": "تم الموافقة على الخدمة اللوجستية بنجاح"
}
```

### 7. رفض خدمة لوجستية
**POST** `/logistics/{id}/reject` 🔒 (Admin فقط)

```json
// Response (200)
{
  "success": true,
  "data": {
    "id": 2,
    "status": "inactive"
  },
  "message": "تم رفض الخدمة اللوجستية"
}
```

### 8. إحصائيات الخدمات اللوجستية
**GET** `/logistics-statistics` 🔒

```json
// Response (200)
{
  "success": true,
  "data": {
    "total": 25,
    "active": 18,
    "inactive": 4,
    "pending_approval": 3,
    "by_type": {
      "transport": 10,
      "storage": 7,
      "packaging": 4,
      "delivery": 3,
      "cold_chain": 1
    },
    "average_rating": 4.3,
    "temperature_controlled": 12,
    "available_24_7": 8
  },
  "message": "تم جلب الإحصائيات بنجاح"
}
```

---

## 📊 لوحة التحكم

### إحصائيات لوحة التحكم
**GET** `/dashboard` 🔒

```json
// Response (200)
{
  "success": true,
  "data": {
    "stats": {
      "users": {
        "total": 150,
        "active": 120
      },
      "farmers": 45,
      "farms": {
        "total": 89,
        "active": 75
      },
      "harvests": 234,
      "auctions": {
        "total": 25,
        "active": 8
      },
      "logistics": {
        "total": 18,
        "active": 15
      },
      "reports": {
        "total": 56,
        "accepted": 48
      }
    },
    "evalRequestsByStatus": {
      "pending": 12,
      "in_progress": 8,
      "completed": 35,
      "cancelled": 3
    },
    "latestEvalRequests": [
      {
        "id": 15,
        "farm": {
          "name": "مزرعة الخير"
        },
        "request_type": "soil_analysis",
        "status": "pending",
        "created_at": "2024-01-20T10:00:00.000000Z"
      }
    ],
    "latestHarvests": [
      {
        "id": 45,
        "farm": {
          "name": "مزرعة النخيل"
        },
        "product_name": "تمر سكري",
        "quantity": 1000.00,
        "created_at": "2024-01-19T15:30:00.000000Z"
      }
    ]
  },
  "message": "تم جلب بيانات لوحة التحكم بنجاح"
}
```

---

## ⚠️ معالجة الأخطاء

### أكواد الحالة (Status Codes)

| الكود | الوصف |
|------|-------|
| 200  | نجاح |
| 201  | تم الإنشاء بنجاح |
| 204  | نجاح بدون محتوى |
| 400  | طلب خاطئ |
| 401  | غير مصرح به |
| 403  | محظور |
| 404  | غير موجود |
| 409  | تعارض |
| 422  | بيانات غير صالحة |
| 500  | خطأ في الخادم |

### أمثلة على الأخطاء

#### خطأ المصادقة (401)
```json
{
  "success": false,
  "message": "غير مصرح به"
}
```

#### خطأ في البيانات المدخلة (422)
```json
{
  "success": false,
  "message": "بيانات غير صحيحة",
  "errors": {
    "email": ["حقل البريد الإلكتروني مطلوب"],
    "password": ["كلمة المرور يجب أن تكون 8 أحرف على الأقل"]
  }
}
```

#### خطأ عدم العثور (404)
```json
{
  "success": false,
  "message": "المورد غير موجود"
}
```

#### خطأ الخادم (500)
```json
{
  "success": false,
  "message": "حدث خطأ في الخادم"
}
```

---

## 📝 ملاحظات مهمة

### 🔒 المسارات المحمية
- جميع المسارات التي تحمل علامة 🔒 تتطلب توكن مصادقة في الهيدر:
  ```
  Authorization: Bearer {token}
  ```

### 📄 Pagination
- معظم القوائم تدعم pagination
- استخدم `page` و `per_page` في query parameters
- الاستجابة تحتوي على: `current_page`, `total`, `per_page`, `last_page`

### 🔍 البحث والتصفية
- معظم endpoints تدعم `search` parameter
- التصفية متاحة حسب الحقول الخاصة بكل نوع
- استخدم `sort_by` و `sort_order` للترتيب

### 🎭 الأدوار (Roles)
- `admin` - مدير النظام (صلاحيات كاملة)
- `farmer` - مزارع (إدارة مزارعه ومحاصيله)
- `consultant` - استشاري (إنشاء التقارير)
- `user` - مستخدم عادي (قراءة فقط)

### 📱 تطوير تطبيق Flutter
1. ابدأ بتنفيذ المصادقة (Login/Register)
2. احفظ التوكن محلياً (SharedPreferences/Secure Storage)
3. أضف التوكن في كل طلب API
4. نفذ الصفحات حسب الأدوار
5. استخدم state management (Provider/Bloc/Riverpod)

---

## 💡 أمثلة كود Flutter

### مثال: تسجيل الدخول
```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<Map<String, dynamic>> login(String email, String password) async {
  final url = Uri.parse('http://your-domain.com/api/login');
  
  final response = await http.post(
    url,
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
    body: json.encode({
      'email': email,
      'password': password,
    }),
  );
  
  if (response.statusCode == 200) {
    return json.decode(response.body);
  } else {
    throw Exception('فشل تسجيل الدخول');
  }
}
```

### مثال: جلب قائمة المزارع
```dart
Future<List<dynamic>> getFarms(String token) async {
  final url = Uri.parse('http://your-domain.com/api/farms');
  
  final response = await http.get(
    url,
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    },
  );
  
  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    return data['data'];
  } else {
    throw Exception('فشل جلب المزارع');
  }
}
```

---

## 🎉 انتهى التوثيق

للدعم أو الاستفسارات، يرجى التواصل مع فريق التطوير.

**نسخة API:** v1.0  
**تاريخ آخر تحديث:** 2024-01-22

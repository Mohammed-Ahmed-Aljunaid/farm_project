# 📊 جدول شامل: Request و Response لكل Endpoint

## 🎯 فهم Request و Response

```
Request  = الطلب الذي يرسله Flutter إلى Laravel
Response = الرد الذي يرسله Laravel إلى Flutter

كل endpoint له:
• Request (من صديقك → إليك)
• Response (منك → إلى صديقك)
```

---

## 🔐 Authentication Endpoints

### 1. تسجيل الدخول

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/login` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم تسجيل الدخول بنجاح",
  "token": "1|abcdefghijklmnop",
  "user": {
    "id": 1,
    "name": "أحمد محمد",
    "email": "user@example.com",
    "role": "farmer"
  }
}
```

---

### 2. تسجيل حساب جديد

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/register` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```json
{
  "name": "أحمد محمد",
  "email": "ahmed@example.com",
  "phone": "0501234567",
  "password": "password123",
  "password_confirmation": "password123",
  "city": "الرياض",
  "address": "شارع الملك فهد",
  "role": "farmer"
}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم التسجيل بنجاح",
  "token": "2|zyxwvutsrqponmlk",
  "user": {
    "id": 2,
    "name": "أحمد محمد",
    "email": "ahmed@example.com",
    "role": "farmer"
  }
}
```

---

### 3. جلب بيانات المستخدم الحالي

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/user` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/user
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
{
  "success": true,
  "user": {
    "id": 1,
    "name": "أحمد محمد",
    "email": "user@example.com",
    "phone": "0501234567",
    "role": "farmer",
    "is_active": true
  }
}
```

---

### 4. تسجيل الخروج

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/logout` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
POST /api/logout
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم تسجيل الخروج بنجاح"
}
```

---

## 👥 Users Endpoints

### 5. جلب قائمة المستخدمين

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/users` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/users?page=1&per_page=10&search=أحمد&role=farmer
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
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
      "is_active": true
    },
    {
      "id": 2,
      "name": "أحمد علي",
      "email": "ahmed2@example.com",
      "phone": "0509876543",
      "role": "farmer",
      "is_active": true
    }
  ],
  "total": 50,
  "per_page": 10,
  "current_page": 1,
  "last_page": 5
}
```

---

### 6. جلب مستخدم محدد

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/users/{id}` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/users/1
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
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
```

---

### 7. إنشاء مستخدم جديد

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/users` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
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

**Response (منك):**
```json
{
  "success": true,
  "message": "تم إنشاء المستخدم بنجاح",
  "user": {
    "id": 10,
    "name": "محمد علي",
    "email": "mohammed@example.com",
    "role": "user",
    "is_active": true
  }
}
```

---

## 🌾 Farmers Endpoints

### 8. جلب قائمة المزارعين

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/farmers` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/farmers?page=1&per_page=10
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "user_id": 2,
      "experience_years": 10,
      "farming_type": "عضوي",
      "is_active": true,
      "user": {
        "id": 2,
        "name": "أحمد المزارع",
        "email": "farmer@example.com",
        "phone": "0501234567"
      },
      "farms_count": 3
    }
  ],
  "total": 20
}
```

---

### 9. إنشاء مزارع جديد

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/farmers` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```json
{
  "name": "سعيد المزارع",
  "email": "saeed@example.com",
  "phone": "0507777777",
  "password": "password123",
  "city": "الدمام",
  "address": "حي الفيصلية",
  "experience_years": 5,
  "farming_type": "تقليدي"
}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم إنشاء المزارع بنجاح",
  "farmer": {
    "id": 5,
    "user_id": 15,
    "experience_years": 5,
    "farming_type": "تقليدي",
    "user": {
      "id": 15,
      "name": "سعيد المزارع",
      "email": "saeed@example.com"
    }
  }
}
```

---

## 🏞️ Farms Endpoints

### 10. جلب قائمة المزارع

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/farms` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/farms?page=1&per_page=10&search=نخيل&status=active
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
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
      "status": "active",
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

### 11. إنشاء مزرعة جديدة

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/farms` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```json
{
  "name": "مزرعة الورد",
  "farmer_id": 1,
  "location": "جدة - حي الفيصلية",
  "area": 3000,
  "crop": "ورد",
  "soil_type": "طينية",
  "water_source": "مياه معالجة",
  "status": "active"
}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم إنشاء المزرعة بنجاح",
  "farm": {
    "id": 10,
    "name": "مزرعة الورد",
    "farmer_id": 1,
    "location": "جدة - حي الفيصلية",
    "area": 3000,
    "status": "active"
  }
}
```

---

## 🌾 Harvests Endpoints

### 12. جلب قائمة المحاصيل

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/harvests` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/harvests?page=1&farm_id=1
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "farm_id": 1,
      "product_name": "تمور خلاص",
      "quantity": 500,
      "unit": "kg",
      "harvest_date": "2024-06-15",
      "price_per_unit": 50,
      "status": "available",
      "farm": {
        "id": 1,
        "name": "مزرعة النخيل"
      }
    }
  ],
  "total": 25
}
```

---

### 13. إنشاء محصول جديد

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/harvests` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```json
{
  "farm_id": 1,
  "product_name": "تمور سكري",
  "quantity": 300,
  "unit": "kg",
  "harvest_date": "2024-07-01",
  "quality_grade": "جيد جداً",
  "price_per_unit": 45,
  "status": "available"
}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم إنشاء المحصول بنجاح",
  "harvest": {
    "id": 15,
    "farm_id": 1,
    "product_name": "تمور سكري",
    "quantity": 300,
    "unit": "kg",
    "harvest_date": "2024-07-01"
  }
}
```

---

## 📋 Evaluation Requests Endpoints

### 14. جلب قائمة طلبات التقييم

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/eval-requests` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/eval-requests?status=pending&priority=high
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "farmer_id": 1,
      "farm_id": 1,
      "request_type": "تقييم جودة التربة",
      "status": "pending",
      "priority": "high",
      "request_date": "2024-01-15",
      "farmer": {
        "user": {
          "name": "أحمد المزارع"
        }
      },
      "farm": {
        "name": "مزرعة النخيل"
      }
    }
  ],
  "total": 10
}
```

---

### 15. إنشاء طلب تقييم جديد

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/eval-requests` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```json
{
  "farmer_id": 1,
  "farm_id": 1,
  "request_type": "تقييم مكافحة الآفات",
  "request_date": "2024-02-01",
  "description": "نعاني من آفات في المحصول",
  "priority": "urgent"
}
```

**Response (منك):**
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

## 📄 Consultant Reports Endpoints

### 16. جلب قائمة التقارير

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/consultant-reports` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/consultant-reports?eval_request_id=1
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "eval_request_id": 1,
      "consultant_id": 3,
      "evaluation_date": "2024-01-20",
      "report": "تقرير مفصل...",
      "recommendations": "التوصيات...",
      "quality_score": 8.5,
      "consultant": {
        "user": {
          "name": "د. سارة الاستشارية"
        }
      }
    }
  ],
  "total": 8
}
```

---

### 17. إنشاء تقرير جديد

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/consultant-reports` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```json
{
  "eval_request_id": 2,
  "evaluation_date": "2024-02-05",
  "report": "تقرير تقييم الآفات...",
  "recommendations": "التوصيات...",
  "quality_score": 7.5
}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم إنشاء التقرير بنجاح",
  "report": {
    "id": 5,
    "eval_request_id": 2,
    "consultant_id": 3,
    "evaluation_date": "2024-02-05",
    "quality_score": 7.5
  }
}
```

---

## 🏷️ Auctions Endpoints

### 18. جلب قائمة المزادات

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/auctions` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/auctions?status=active&product_type=تمور
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "product_name": "تمور خلاص ممتازة",
      "product_type": "تمور",
      "quantity": 500,
      "unit": "kg",
      "starting_price": 45,
      "current_price": 52,
      "status": "active",
      "end_date": "2024-02-10T23:59:59.000000Z",
      "bids_count": 5
    }
  ],
  "total": 12
}
```

---

### 19. إنشاء مزاد جديد

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/auctions` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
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
  "description": "تمور سكري من أجود الأنواع"
}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم إنشاء المزاد بنجاح",
  "auction": {
    "id": 10,
    "product_name": "تمور سكري فاخرة",
    "starting_price": 40,
    "status": "pending",
    "start_date": "2024-03-01"
  }
}
```

---

## 🚚 Logistics Endpoints

### 20. جلب قائمة الخدمات اللوجستية

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/logistics` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/logistics?service_type=نقل محاصيل&status=active
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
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
      "vehicle_type": "شاحنة مبردة",
      "capacity": "5 أطنان",
      "price_per_km": 5,
      "status": "active",
      "rating": 4.5
    }
  ],
  "total": 15
}
```

---

### 21. إنشاء خدمة لوجستية جديدة

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `POST /api/logistics` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```json
{
  "company_name": "شركة التوصيل الممتاز",
  "service_type": "نقل محاصيل",
  "contact_person": "سعيد التوصيل",
  "phone": "0507777777",
  "email": "saeed@delivery.com",
  "vehicle_type": "شاحنة مبردة",
  "capacity": "3 أطنان",
  "price_per_km": 4,
  "coverage_area": "المنطقة الغربية"
}
```

**Response (منك):**
```json
{
  "success": true,
  "message": "تم إنشاء الخدمة اللوجستية بنجاح",
  "logistics": {
    "id": 10,
    "company_name": "شركة التوصيل الممتاز",
    "service_type": "نقل محاصيل",
    "status": "pending"
  }
}
```

---

## 📊 Dashboard Endpoint

### 22. جلب إحصائيات لوحة التحكم

| المعلومة | التفاصيل |
|---------|----------|
| **Endpoint** | `GET /api/dashboard` |
| **من يرسل Request** | Flutter App (صديقك) |
| **من يرسل Response** | Laravel API (أنت) |

**Request (من صديقك):**
```
GET /api/dashboard
Headers:
  Authorization: Bearer {token}
```

**Response (منك):**
```json
{
  "success": true,
  "data": {
    "users": {
      "total": 150,
      "active": 120,
      "by_role": {
        "admin": 5,
        "farmer": 80,
        "consultant": 15,
        "user": 50
      }
    },
    "farmers": {
      "total": 80,
      "active": 70
    },
    "farms": {
      "total": 120,
      "active": 100,
      "total_area": 500000
    },
    "harvests": {
      "total": 250,
      "available": 150,
      "total_quantity": 125000
    },
    "auctions": {
      "total": 50,
      "active": 12,
      "total_bids": 256
    }
  }
}
```

---

## 🎯 ملخص شامل

### **عدد الـ Endpoints: 58**

### **توزيع Request/Response:**

```
┌─────────────────────────────────────────────────────────┐
│                                                         │
│  كل endpoint له:                                       │
│  ════════════════                                       │
│                                                         │
│  Request  → من Flutter (صديقك) إلى Laravel (أنت)      │
│  Response ← من Laravel (أنت) إلى Flutter (صديقك)       │
│                                                         │
│  ═══════════════════════════════════════════════        │
│                                                         │
│  إجمالي Requests:  58 (كلها من صديقك)                 │
│  إجمالي Responses: 58 (كلها منك)                       │
│                                                         │
│  ═══════════════════════════════════════════════        │
│                                                         │
│  أنت مسؤول عن:                                          │
│  • استقبال الـ 58 Request                              │
│  • معالجتها                                            │
│  • إرسال الـ 58 Response                               │
│                                                         │
│  صديقك مسؤول عن:                                        │
│  • إرسال الـ 58 Request                                │
│  • استقبال الـ 58 Response                             │
│  • عرض البيانات في UI                                  │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## ✅ الخلاصة النهائية

1. **كل endpoint له Request و Response**
2. **Request دائماً من Flutter (صديقك)**
3. **Response دائماً من Laravel (أنت)**
4. **أنت انتهيت من كل شيء ✅**
5. **الآن دور صديقك للبدء بالتطوير 🚀**

**حظاً موفقاً! 💪**

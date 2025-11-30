# 📱 Complete API Endpoints - Flutter Mobile App

## 📋 Project Information

**Project:** Farmer Management System  
**Backend:** Laravel + Sanctum Authentication  
**Base URL (Development):** `http://localhost:8000/api`  
**Base URL (Production):** `https://your-domain.com/api`  
**Total Endpoints:** 58  
**Authentication:** Bearer Token (Laravel Sanctum)  
**Date:** February 2024  
**Version:** 1.0

---

## 🔐 Authentication

### Required Headers (for protected endpoints):
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json",
  "Authorization": "Bearer {token}"
}
```

---

## 📊 Complete Endpoints List

### ✅ Authentication (6 endpoints) - Public

#### 1. Login
```
POST /api/login
Auth: No
```
**Request:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم تسجيل الدخول بنجاح",
  "token": "1|abcdefghijklmnop",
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

#### 2. Register
```
POST /api/register
Auth: No
```
**Request:**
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
**Response (201):**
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

#### 3. Get Current User
```
GET /api/user
Auth: Required
```
**Response (200):**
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

#### 4. Logout
```
POST /api/logout
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم تسجيل الخروج بنجاح"
}
```

---

#### 5. Forgot Password
```
POST /api/forgot-password
Auth: No
```
**Request:**
```json
{
  "email": "user@example.com"
}
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني"
}
```

---

#### 6. Reset Password
```
POST /api/reset-password
Auth: No
```
**Request:**
```json
{
  "token": "reset_token_here",
  "email": "user@example.com",
  "password": "newpassword123",
  "password_confirmation": "newpassword123"
}
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم إعادة تعيين كلمة المرور بنجاح"
}
```

---

### 👥 Users (6 endpoints) - Admin Only

#### 7. Get Users List
```
GET /api/users
Auth: Required (Admin)
Query Parameters: ?page=1&per_page=10&search=أحمد&role=farmer&is_active=1
```
**Response (200):**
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
  "total": 50,
  "per_page": 10,
  "current_page": 1,
  "last_page": 5
}
```

---

#### 8. Get Single User
```
GET /api/users/{id}
Auth: Required (Admin)
```
**Response (200):**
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

#### 9. Create User
```
POST /api/users
Auth: Required (Admin)
```
**Request:**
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
**Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المستخدم بنجاح",
  "user": {
    "id": 10,
    "name": "محمد علي",
    "email": "mohammed@example.com",
    "role": "user"
  }
}
```

---

#### 10. Update User
```
PUT /api/users/{id}
Auth: Required (Admin)
```
**Request:**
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
**Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث المستخدم بنجاح",
  "user": {
    "id": 10,
    "name": "محمد علي المحدث"
  }
}
```

---

#### 11. Delete User
```
DELETE /api/users/{id}
Auth: Required (Admin)
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المستخدم بنجاح"
}
```

---

#### 12. Toggle User Status
```
POST /api/users/{id}/toggle-status
Auth: Required (Admin)
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث حالة المستخدم بنجاح",
  "is_active": true
}
```

---

### 🌾 Farmers (6 endpoints)

#### 13. Get Farmers List
```
GET /api/farmers
Auth: Required
Query Parameters: ?page=1&per_page=10&search=أحمد
```
**Response (200):**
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

#### 14. Get Single Farmer
```
GET /api/farmers/{id}
Auth: Required
```
**Response (200):**
```json
{
  "id": 1,
  "user_id": 2,
  "experience_years": 10,
  "farming_type": "عضوي",
  "latitude": 24.7136,
  "longitude": 46.6753,
  "is_active": true,
  "notes": "مزارع متميز",
  "user": {
    "id": 2,
    "name": "أحمد المزارع",
    "email": "farmer@example.com",
    "phone": "0501234567"
  },
  "farms": [...]
}
```

---

#### 15. Create Farmer
```
POST /api/farmers
Auth: Required
```
**Request (Create with new user):**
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
  "longitude": 50.0888
}
```
**Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المزارع بنجاح",
  "farmer": {
    "id": 5,
    "user_id": 15,
    "experience_years": 5
  }
}
```

---

#### 16. Update Farmer
```
PUT /api/farmers/{id}
Auth: Required
```
**Request:**
```json
{
  "experience_years": 15,
  "farming_type": "عضوي",
  "latitude": 24.7136,
  "longitude": 46.6753
}
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث المزارع بنجاح",
  "farmer": {
    "id": 5,
    "experience_years": 15
  }
}
```

---

#### 17. Delete Farmer
```
DELETE /api/farmers/{id}
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المزارع بنجاح"
}
```

---

#### 18. Get Farmer Farms
```
GET /api/farmers/{id}/farms
Auth: Required
```
**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "name": "مزرعة النخيل",
      "location": "الرياض",
      "area": 5000,
      "crop": "نخيل",
      "status": "active"
    }
  ]
}
```

---

### 🏞️ Farms (8 endpoints)

#### 19. Get Farms List
```
GET /api/farms
Auth: Required
Query Parameters: ?page=1&per_page=10&search=نخيل&farmer_id=1&crop=نخيل&status=active
```
**Response (200):**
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
      "farmer": {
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

#### 20. Get Single Farm
```
GET /api/farms/{id}
Auth: Required
```
**Response (200):**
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
  "status": "active",
  "farmer": {...},
  "harvests": [...]
}
```

---

#### 21. Create Farm
```
POST /api/farms
Auth: Required
```
**Request:**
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
**Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المزرعة بنجاح",
  "farm": {
    "id": 10,
    "name": "مزرعة الورد",
    "farmer_id": 1,
    "area": 3000
  }
}
```

---

#### 22. Update Farm
```
PUT /api/farms/{id}
Auth: Required
```
**Request:**
```json
{
  "name": "مزرعة الورد المحدثة",
  "area": 3500,
  "status": "active"
}
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث المزرعة بنجاح",
  "farm": {
    "id": 10,
    "name": "مزرعة الورد المحدثة"
  }
}
```

---

#### 23. Delete Farm
```
DELETE /api/farms/{id}
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المزرعة بنجاح"
}
```

---

#### 24. Toggle Farm Status
```
POST /api/farms/{id}/toggle-status
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث حالة المزرعة بنجاح",
  "status": "active"
}
```

---

#### 25. Get Farm Harvests
```
GET /api/farms/{id}/harvests
Auth: Required
```
**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "product_name": "تمور خلاص",
      "quantity": 500,
      "unit": "kg",
      "harvest_date": "2024-06-15"
    }
  ]
}
```

---

#### 26. Get Farm Evaluation Requests
```
GET /api/farms/{id}/eval-requests
Auth: Required
```
**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "request_type": "تقييم جودة التربة",
      "status": "pending",
      "priority": "high"
    }
  ]
}
```

---

### 🌾 Harvests (5 endpoints)

#### 27. Get Harvests List
```
GET /api/harvests
Auth: Required
Query Parameters: ?page=1&per_page=10&search=تمور&farm_id=1&type=تمور&is_active=1
```
**Response (200):**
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
      "farm": {
        "name": "مزرعة النخيل"
      }
    }
  ],
  "total": 25
}
```

---

#### 28. Get Single Harvest
```
GET /api/harvests/{id}
Auth: Required
```
**Response (200):**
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
  "notes": "محصول ممتاز",
  "farm": {...}
}
```

---

#### 29. Create Harvest
```
POST /api/harvests
Auth: Required
```
**Request:**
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
  "storage_location": "المستودع 2"
}
```
**Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء المحصول بنجاح",
  "harvest": {
    "id": 15,
    "farm_id": 1,
    "product_name": "تمور سكري",
    "quantity": 300
  }
}
```

---

#### 30. Update Harvest
```
PUT /api/harvests/{id}
Auth: Required
```
**Request:**
```json
{
  "quantity": 250,
  "price_per_unit": 48,
  "status": "sold"
}
```
**Response (200):**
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

#### 31. Delete Harvest
```
DELETE /api/harvests/{id}
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المحصول بنجاح"
}
```

---

### 📋 Evaluation Requests (6 endpoints)

#### 32. Get Evaluation Requests List
```
GET /api/eval-requests
Auth: Required
Query Parameters: ?page=1&farmer_id=1&farm_id=1&status=pending&priority=high
```
**Response (200):**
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

#### 33. Get Single Evaluation Request
```
GET /api/eval-requests/{id}
Auth: Required
```
**Response (200):**
```json
{
  "id": 1,
  "farmer_id": 1,
  "farm_id": 1,
  "request_type": "تقييم جودة التربة",
  "request_date": "2024-01-15",
  "description": "نحتاج لتقييم جودة التربة",
  "status": "approved",
  "priority": "high",
  "notes": "تم الموافقة",
  "farmer": {...},
  "farm": {...},
  "report": {...}
}
```

---

#### 34. Create Evaluation Request
```
POST /api/eval-requests
Auth: Required
```
**Request:**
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
**Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء طلب التقييم بنجاح",
  "eval_request": {
    "id": 5,
    "farmer_id": 1,
    "farm_id": 1,
    "status": "pending"
  }
}
```

---

#### 35. Update Evaluation Request
```
PUT /api/eval-requests/{id}
Auth: Required
```
**Request:**
```json
{
  "description": "تحديث الوصف",
  "priority": "high"
}
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم تحديث طلب التقييم بنجاح",
  "eval_request": {
    "id": 5,
    "description": "تحديث الوصف"
  }
}
```

---

#### 36. Delete Evaluation Request
```
DELETE /api/eval-requests/{id}
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم حذف طلب التقييم بنجاح"
}
```

---

#### 37. Update Evaluation Request Status
```
POST /api/eval-requests/{id}/update-status
Auth: Required
```
**Request:**
```json
{
  "status": "approved",
  "notes": "تم الموافقة على الطلب"
}
```
**Response (200):**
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

### 📄 Consultant Reports (5 endpoints)

#### 38. Get Consultant Reports List
```
GET /api/consultant-reports
Auth: Required
Query Parameters: ?page=1&eval_request_id=1&consultant_id=3
```
**Response (200):**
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
      "is_accepted": true,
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

#### 39. Get Single Consultant Report
```
GET /api/consultant-reports/{id}
Auth: Required
```
**Response (200):**
```json
{
  "id": 1,
  "eval_request_id": 1,
  "consultant_id": 3,
  "evaluation_date": "2024-01-20",
  "report": "تقرير مفصل...",
  "recommendations": "التوصيات...",
  "is_accepted": true,
  "quality_score": 8.5,
  "consultant": {...},
  "eval_request": {...}
}
```

---

#### 40. Create Consultant Report
```
POST /api/consultant-reports
Auth: Required (Consultant)
```
**Request:**
```json
{
  "eval_request_id": 2,
  "evaluation_date": "2024-02-05",
  "report": "تقرير تقييم الآفات...",
  "recommendations": "التوصيات...",
  "quality_score": 7.5,
  "notes": "تقرير أولي"
}
```
**Response (201):**
```json
{
  "success": true,
  "message": "تم إنشاء التقرير بنجاح",
  "report": {
    "id": 5,
    "eval_request_id": 2,
    "consultant_id": 3
  }
}
```

---

#### 41. Update Consultant Report
```
PUT /api/consultant-reports/{id}
Auth: Required (Consultant)
```
**Request:**
```json
{
  "report": "تقرير محدث...",
  "recommendations": "توصيات محدثة...",
  "quality_score": 8.0
}
```
**Response (200):**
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

#### 42. Delete Consultant Report
```
DELETE /api/consultant-reports/{id}
Auth: Required (Consultant)
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم حذف التقرير بنجاح"
}
```

---

### 🏷️ Auctions (7 endpoints)

#### 43. Get Auctions List
```
GET /api/auctions
Auth: Required
Query Parameters: ?page=1&search=تمور&product_type=تمور&status=active&sort_by=created_at&sort_order=desc
```
**Response (200):**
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
      "bids_count": 5,
      "highest_bidder": {
        "id": 10,
        "name": "محمد المشتري"
      }
    }
  ],
  "total": 12
}
```

---

#### 44. Get Single Auction
```
GET /api/auctions/{id}
Auth: Required
```
**Response (200):**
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
  "description": "تمور خلاص من الدرجة الأولى",
  "terms_conditions": "الدفع خلال 3 أيام",
  "bids_count": 5,
  "harvest": {...},
  "bids": [...]
}
```

---

#### 45. Create Auction
```
POST /api/auctions
Auth: Required
```
**Request:**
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
  "terms_conditions": "الدفع نقداً أو تحويل بنكي"
}
```
**Response (201):**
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

#### 46. Update Auction
```
PUT /api/auctions/{id}
Auth: Required
```
**Request:**
```json
{
  "description": "تمور سكري من أجود الأنواع - تحديث",
  "end_date": "2024-03-15"
}
```
**Response (200):**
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

#### 47. Delete Auction
```
DELETE /api/auctions/{id}
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم حذف المزاد بنجاح"
}
```

---

#### 48. Get Auctions Statistics
```
GET /api/auctions-statistics
Auth: Required
```
**Response (200):**
```json
{
  "total_auctions": 50,
  "active_auctions": 12,
  "completed_auctions": 35,
  "cancelled_auctions": 3,
  "total_bids": 256,
  "average_bid_price": 48.5,
  "highest_auction_price": 120
}
```

---

#### 49. Activate Scheduled Auctions
```
POST /api/auctions/activate-scheduled
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم تفعيل 3 مزادات مجدولة",
  "activated_count": 3
}
```

---

### 🚚 Logistics (8 endpoints)

#### 50. Get Logistics Services List
```
GET /api/logistics
Auth: Required
Query Parameters: ?page=1&search=نقل&service_type=نقل محاصيل&status=active&sort_by=created_at&sort_order=desc
```
**Response (200):**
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
      "availability": "متاح"
    }
  ],
  "total": 15
}
```

---

#### 51. Get Single Logistics Service
```
GET /api/logistics/{id}
Auth: Required
```
**Response (200):**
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
  "availability": "متاح"
}
```

---

#### 52. Create Logistics Service
```
POST /api/logistics
Auth: Required
```
**Request:**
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
  "availability": "متاح"
}
```
**Response (201):**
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

#### 53. Update Logistics Service
```
PUT /api/logistics/{id}
Auth: Required
```
**Request:**
```json
{
  "price_per_km": 4.5,
  "availability": "غير متاح مؤقتاً"
}
```
**Response (200):**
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

#### 54. Delete Logistics Service
```
DELETE /api/logistics/{id}
Auth: Required
```
**Response (200):**
```json
{
  "success": true,
  "message": "تم حذف الخدمة اللوجستية بنجاح"
}
```

---

#### 55. Approve Logistics Service
```
POST /api/logistics/{id}/approve
Auth: Required (Admin)
```
**Response (200):**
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

#### 56. Reject Logistics Service
```
POST /api/logistics/{id}/reject
Auth: Required (Admin)
```
**Request:**
```json
{
  "rejection_reason": "بيانات غير مكتملة"
}
```
**Response (200):**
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

#### 57. Get Logistics Statistics
```
GET /api/logistics-statistics
Auth: Required
```
**Response (200):**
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

### 📊 Dashboard (1 endpoint)

#### 58. Get Dashboard Statistics
```
GET /api/dashboard
Auth: Required
```
**Response (200):**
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
      "completed": 8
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
    }
  }
}
```

---

## 📋 Summary

### Total Endpoints: **58**

**By Category:**
- Authentication: 6 endpoints
- Users: 6 endpoints
- Farmers: 6 endpoints
- Farms: 8 endpoints
- Harvests: 5 endpoints
- Evaluation Requests: 6 endpoints
- Consultant Reports: 5 endpoints
- Auctions: 7 endpoints
- Logistics: 8 endpoints
- Dashboard: 1 endpoint

**By Method:**
- GET: 28 endpoints
- POST: 18 endpoints
- PUT: 7 endpoints
- DELETE: 5 endpoints

**By Authentication:**
- Public: 4 endpoints (login, register, forgot-password, reset-password)
- Protected: 54 endpoints (require Bearer token)

---

## 🔑 Test Account

```
Email: admin@example.com
Password: password
Role: admin
```

---

## ⚠️ Important Notes

1. **Base URL**: Replace with your actual domain in production
2. **Authentication**: All protected endpoints require `Authorization: Bearer {token}` header
3. **Content-Type**: Always use `application/json`
4. **Pagination**: Most list endpoints support `?page=` and `?per_page=` parameters
5. **Error Handling**: All endpoints return appropriate HTTP status codes

---

## 📞 Support

For any issues or questions, contact the backend team.

---

**Document Version:** 1.0  
**Last Updated:** February 2024  
**Status:** ✅ Production Ready

# 🧪 Postman - أمثلة كاملة لجميع الـ API

## 🔑 **أولاً: احصل على Token**

---

## 1️⃣ **Login (احفظ Token)**

### Method:
```
POST
```

### URL:
```
http://localhost:8000/api/login
```

### Headers:
```
Content-Type: application/json
Accept: application/json
```

### Body (raw → JSON):
```json
{
  "email": "admin@example.com",
  "password": "password"
}
```

### Response:
```json
{
  "success": true,
  "token": "1|abcdefghijklmnop",  ← انسخ هذا!
  "user": {...}
}
```

---

## 📋 **قبل كل Request:**

**لأي endpoint محمي، استخدم هذه الـ Headers:**
```
Authorization: Bearer {التوكن_الذي_حصلت_عليه}
Content-Type: application/json
Accept: application/json
```

---

## 👥 **Users APIs**

### 2️⃣ **Get Users List**

```
Method: GET
URL: http://localhost:8000/api/users

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد (اتركه فارغ)

Response:
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "name": "Admin User",
      "email": "admin@example.com",
      "role": "admin"
    }
  ],
  "total": 10
}
```

---

### 3️⃣ **Get Single User**

```
Method: GET
URL: http://localhost:8000/api/users/1

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "id": 1,
  "name": "Admin User",
  "email": "admin@example.com",
  "role": "admin",
  "phone": "0500000000"
}
```

---

### 4️⃣ **Create User**

```
Method: POST
URL: http://localhost:8000/api/users

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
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

Response:
{
  "success": true,
  "message": "تم إنشاء المستخدم بنجاح",
  "user": {
    "id": 10,
    "name": "محمد علي",
    "email": "mohammed@example.com"
  }
}
```

---

### 5️⃣ **Update User**

```
Method: PUT
URL: http://localhost:8000/api/users/10

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
{
  "name": "محمد علي المحدث",
  "phone": "0509876544",
  "city": "الرياض"
}

Response:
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

### 6️⃣ **Delete User**

```
Method: DELETE
URL: http://localhost:8000/api/users/10

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "success": true,
  "message": "تم حذف المستخدم بنجاح"
}
```

---

### 7️⃣ **Toggle User Status**

```
Method: POST
URL: http://localhost:8000/api/users/1/toggle-status

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "success": true,
  "message": "تم تحديث حالة المستخدم بنجاح",
  "is_active": false
}
```

---

## 🌾 **Farmers APIs**

### 8️⃣ **Get Farmers List**

```
Method: GET
URL: http://localhost:8000/api/farmers

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "user_id": 2,
      "experience_years": 10,
      "farming_type": "عضوي",
      "user": {
        "name": "أحمد المزارع"
      }
    }
  ]
}
```

---

### 9️⃣ **Get Single Farmer**

```
Method: GET
URL: http://localhost:8000/api/farmers/1

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "id": 1,
  "user_id": 2,
  "experience_years": 10,
  "farming_type": "عضوي",
  "user": {...},
  "farms": [...]
}
```

---

### 🔟 **Create Farmer**

```
Method: POST
URL: http://localhost:8000/api/farmers

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
{
  "name": "سعيد المزارع",
  "email": "saeed@example.com",
  "phone": "0507777777",
  "password": "password123",
  "city": "الدمام",
  "address": "حي الفيصلية",
  "national_id": "9876543210",
  "experience_years": 5,
  "farming_type": "تقليدي"
}

Response:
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

### 1️⃣1️⃣ **Update Farmer**

```
Method: PUT
URL: http://localhost:8000/api/farmers/1

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
{
  "experience_years": 15,
  "farming_type": "عضوي"
}

Response:
{
  "success": true,
  "message": "تم تحديث المزارع بنجاح"
}
```

---

### 1️⃣2️⃣ **Delete Farmer**

```
Method: DELETE
URL: http://localhost:8000/api/farmers/1

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "success": true,
  "message": "تم حذف المزارع بنجاح"
}
```

---

## 🏞️ **Farms APIs**

### 1️⃣3️⃣ **Get Farms List**

```
Method: GET
URL: http://localhost:8000/api/farms

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "name": "مزرعة النخيل",
      "farmer_id": 1,
      "location": "الرياض",
      "area": 5000,
      "crop": "نخيل",
      "status": "active"
    }
  ]
}
```

---

### 1️⃣4️⃣ **Get Farms with Filters**

```
Method: GET
URL: http://localhost:8000/api/farms?search=نخيل&status=active&page=1

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد
```

---

### 1️⃣5️⃣ **Get Single Farm**

```
Method: GET
URL: http://localhost:8000/api/farms/1

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "id": 1,
  "name": "مزرعة النخيل",
  "farmer_id": 1,
  "location": "الرياض",
  "area": 5000,
  "crop": "نخيل",
  "status": "active",
  "farmer": {...}
}
```

---

### 1️⃣6️⃣ **Create Farm**

```
Method: POST
URL: http://localhost:8000/api/farms

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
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

Response:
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

### 1️⃣7️⃣ **Update Farm**

```
Method: PUT
URL: http://localhost:8000/api/farms/10

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
{
  "name": "مزرعة الورد المحدثة",
  "area": 3500,
  "status": "active"
}

Response:
{
  "success": true,
  "message": "تم تحديث المزرعة بنجاح"
}
```

---

### 1️⃣8️⃣ **Delete Farm**

```
Method: DELETE
URL: http://localhost:8000/api/farms/10

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "success": true,
  "message": "تم حذف المزرعة بنجاح"
}
```

---

### 1️⃣9️⃣ **Toggle Farm Status**

```
Method: POST
URL: http://localhost:8000/api/farms/1/toggle-status

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "success": true,
  "message": "تم تحديث حالة المزرعة بنجاح",
  "status": "inactive"
}
```

---

## 🌾 **Harvests APIs**

### 2️⃣0️⃣ **Get Harvests List**

```
Method: GET
URL: http://localhost:8000/api/harvests

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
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
      "status": "available"
    }
  ]
}
```

---

### 2️⃣1️⃣ **Create Harvest**

```
Method: POST
URL: http://localhost:8000/api/harvests

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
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

Response:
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

### 2️⃣2️⃣ **Update Harvest**

```
Method: PUT
URL: http://localhost:8000/api/harvests/15

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
{
  "quantity": 250,
  "price_per_unit": 48,
  "status": "sold"
}

Response:
{
  "success": true,
  "message": "تم تحديث المحصول بنجاح"
}
```

---

## 📋 **Evaluation Requests APIs**

### 2️⃣3️⃣ **Get Eval Requests**

```
Method: GET
URL: http://localhost:8000/api/eval-requests

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "farmer_id": 1,
      "farm_id": 1,
      "request_type": "تقييم جودة التربة",
      "status": "pending",
      "priority": "high"
    }
  ]
}
```

---

### 2️⃣4️⃣ **Create Eval Request**

```
Method: POST
URL: http://localhost:8000/api/eval-requests

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
{
  "farmer_id": 1,
  "farm_id": 1,
  "request_type": "تقييم مكافحة الآفات",
  "request_date": "2024-02-01",
  "description": "نعاني من آفات في المحصول",
  "priority": "urgent",
  "notes": "نحتاج تدخل عاجل"
}

Response:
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

## 📊 **Dashboard API**

### 2️⃣5️⃣ **Get Dashboard Statistics**

```
Method: GET
URL: http://localhost:8000/api/dashboard

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "success": true,
  "data": {
    "users": {
      "total": 150,
      "active": 120,
      "by_role": {
        "admin": 5,
        "farmer": 80,
        "consultant": 15
      }
    },
    "farmers": {
      "total": 80,
      "active": 70
    },
    "farms": {
      "total": 120,
      "active": 100
    }
  }
}
```

---

## 🏷️ **Auctions APIs**

### 2️⃣6️⃣ **Get Auctions**

```
Method: GET
URL: http://localhost:8000/api/auctions

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "product_name": "تمور خلاص ممتازة",
      "product_type": "تمور",
      "quantity": 500,
      "starting_price": 45,
      "current_price": 52,
      "status": "active"
    }
  ]
}
```

---

### 2️⃣7️⃣ **Create Auction**

```
Method: POST
URL: http://localhost:8000/api/auctions

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
{
  "harvest_id": 1,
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

Response:
{
  "success": true,
  "message": "تم إنشاء المزاد بنجاح",
  "auction": {
    "id": 10,
    "product_name": "تمور سكري فاخرة",
    "starting_price": 40
  }
}
```

---

## 🚚 **Logistics APIs**

### 2️⃣8️⃣ **Get Logistics**

```
Method: GET
URL: http://localhost:8000/api/logistics

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body: لا يوجد

Response:
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "company_name": "شركة النقل السريع",
      "service_type": "نقل محاصيل",
      "contact_person": "خالد النقل",
      "phone": "0506666666",
      "status": "active"
    }
  ]
}
```

---

### 2️⃣9️⃣ **Create Logistics**

```
Method: POST
URL: http://localhost:8000/api/logistics

Headers:
Authorization: Bearer 1|abcdefghijklmnop
Content-Type: application/json
Accept: application/json

Body (raw → JSON):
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

Response:
{
  "success": true,
  "message": "تم إنشاء الخدمة اللوجستية بنجاح",
  "logistics": {
    "id": 10,
    "company_name": "شركة التوصيل الممتاز"
  }
}
```

---

## 📝 **ملخص الـ Headers:**

### **لـ Login و Register (بدون Token):**
```
Content-Type: application/json
Accept: application/json
```

### **لباقي الـ APIs (يحتاج Token):**
```
Authorization: Bearer {التوكن_هنا}
Content-Type: application/json
Accept: application/json
```

---

## 🎯 **ملخص HTTP Methods:**

```
GET    = جلب البيانات (قراءة فقط)
POST   = إنشاء بيانات جديدة
PUT    = تحديث بيانات موجودة
DELETE = حذف بيانات
```

---

## ⚠️ **نصائح مهمة:**

1. **احفظ Token بعد Login**
2. **استخدم Token في كل Request محمي**
3. **تأكد من Headers في كل Request**
4. **لـ GET Requests: لا تحتاج Body**
5. **لـ POST/PUT: تحتاج Body**
6. **لـ DELETE: لا تحتاج Body**

---

## ✅ **جاهز للاختبار!**

**جرب هذه الأمثلة واحد تلو الآخر! 🚀**

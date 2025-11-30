# 🧪 Postman Testing - جاهز للنسخ المباشر

## 🎯 Base URL (انسخه أولاً)

```
http://localhost:8000/api
```

---

## 🔐 Test Account (انسخه)

```
Email: admin@example.com
Password: password
```

---

## 📋 جميع الـ API Endpoints - جاهزة للنسخ

### ✅ Authentication (لا تحتاج Token)

#### 1. Login (ابدأ بهذا أولاً)
```
POST
http://localhost:8000/api/login
```
**Body (انسخ واللصق في Body → raw → JSON):**
```json
{
  "email": "admin@example.com",
  "password": "password"
}
```

---

#### 2. Register
```
POST
http://localhost:8000/api/register
```
**Body:**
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

---

#### 3. Get Current User (يحتاج Token)
```
GET
http://localhost:8000/api/user
```
**Headers:**
```
Authorization: Bearer {ضع_التوكن_هنا}
```

---

#### 4. Logout (يحتاج Token)
```
POST
http://localhost:8000/api/logout
```

---

#### 5. Forgot Password
```
POST
http://localhost:8000/api/forgot-password
```
**Body:**
```json
{
  "email": "admin@example.com"
}
```

---

#### 6. Reset Password
```
POST
http://localhost:8000/api/reset-password
```
**Body:**
```json
{
  "token": "reset_token_here",
  "email": "admin@example.com",
  "password": "newpassword123",
  "password_confirmation": "newpassword123"
}
```

---

## 👥 Users (يحتاج Token)

#### 7. Get Users List
```
GET
http://localhost:8000/api/users
```

#### مع Filters:
```
GET
http://localhost:8000/api/users?page=1&per_page=10&search=أحمد&role=farmer
```

---

#### 8. Get Single User
```
GET
http://localhost:8000/api/users/1
```

---

#### 9. Create User
```
POST
http://localhost:8000/api/users
```
**Body:**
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

---

#### 10. Update User
```
PUT
http://localhost:8000/api/users/1
```
**Body:**
```json
{
  "name": "محمد علي المحدث",
  "phone": "0509876544",
  "city": "جدة",
  "is_active": true
}
```

---

#### 11. Delete User
```
DELETE
http://localhost:8000/api/users/1
```

---

#### 12. Toggle User Status
```
POST
http://localhost:8000/api/users/1/toggle-status
```

---

## 🌾 Farmers (يحتاج Token)

#### 13. Get Farmers List
```
GET
http://localhost:8000/api/farmers
```

#### مع Pagination:
```
GET
http://localhost:8000/api/farmers?page=1&per_page=10
```

---

#### 14. Get Single Farmer
```
GET
http://localhost:8000/api/farmers/1
```

---

#### 15. Create Farmer
```
POST
http://localhost:8000/api/farmers
```
**Body:**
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
  "farming_type": "تقليدي"
}
```

---

#### 16. Update Farmer
```
PUT
http://localhost:8000/api/farmers/1
```
**Body:**
```json
{
  "experience_years": 15,
  "farming_type": "عضوي"
}
```

---

#### 17. Delete Farmer
```
DELETE
http://localhost:8000/api/farmers/1
```

---

#### 18. Get Farmer Farms
```
GET
http://localhost:8000/api/farmers/1/farms
```

---

## 🏞️ Farms (يحتاج Token)

#### 19. Get Farms List
```
GET
http://localhost:8000/api/farms
```

#### مع Filters:
```
GET
http://localhost:8000/api/farms?page=1&search=نخيل&farmer_id=1&status=active
```

---

#### 20. Get Single Farm
```
GET
http://localhost:8000/api/farms/1
```

---

#### 21. Create Farm
```
POST
http://localhost:8000/api/farms
```
**Body:**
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

---

#### 22. Update Farm
```
PUT
http://localhost:8000/api/farms/1
```
**Body:**
```json
{
  "name": "مزرعة الورد المحدثة",
  "area": 3500,
  "status": "active"
}
```

---

#### 23. Delete Farm
```
DELETE
http://localhost:8000/api/farms/1
```

---

#### 24. Toggle Farm Status
```
POST
http://localhost:8000/api/farms/1/toggle-status
```

---

#### 25. Get Farm Harvests
```
GET
http://localhost:8000/api/farms/1/harvests
```

---

#### 26. Get Farm Eval Requests
```
GET
http://localhost:8000/api/farms/1/eval-requests
```

---

## 🌾 Harvests (يحتاج Token)

#### 27. Get Harvests List
```
GET
http://localhost:8000/api/harvests
```

#### مع Filters:
```
GET
http://localhost:8000/api/harvests?page=1&farm_id=1
```

---

#### 28. Get Single Harvest
```
GET
http://localhost:8000/api/harvests/1
```

---

#### 29. Create Harvest
```
POST
http://localhost:8000/api/harvests
```
**Body:**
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
  "status": "available"
}
```

---

#### 30. Update Harvest
```
PUT
http://localhost:8000/api/harvests/1
```
**Body:**
```json
{
  "quantity": 250,
  "price_per_unit": 48,
  "status": "sold"
}
```

---

#### 31. Delete Harvest
```
DELETE
http://localhost:8000/api/harvests/1
```

---

## 📋 Evaluation Requests (يحتاج Token)

#### 32. Get Eval Requests List
```
GET
http://localhost:8000/api/eval-requests
```

#### مع Filters:
```
GET
http://localhost:8000/api/eval-requests?status=pending&priority=high
```

---

#### 33. Get Single Eval Request
```
GET
http://localhost:8000/api/eval-requests/1
```

---

#### 34. Create Eval Request
```
POST
http://localhost:8000/api/eval-requests
```
**Body:**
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

---

#### 35. Update Eval Request
```
PUT
http://localhost:8000/api/eval-requests/1
```
**Body:**
```json
{
  "description": "تحديث الوصف",
  "priority": "high"
}
```

---

#### 36. Delete Eval Request
```
DELETE
http://localhost:8000/api/eval-requests/1
```

---

#### 37. Update Eval Request Status
```
POST
http://localhost:8000/api/eval-requests/1/update-status
```
**Body:**
```json
{
  "status": "approved",
  "notes": "تم الموافقة على الطلب"
}
```

---

## 📄 Consultant Reports (يحتاج Token)

#### 38. Get Reports List
```
GET
http://localhost:8000/api/consultant-reports
```

---

#### 39. Get Single Report
```
GET
http://localhost:8000/api/consultant-reports/1
```

---

#### 40. Create Report
```
POST
http://localhost:8000/api/consultant-reports
```
**Body:**
```json
{
  "eval_request_id": 1,
  "evaluation_date": "2024-02-05",
  "report": "تقرير تقييم الآفات...",
  "recommendations": "التوصيات...",
  "quality_score": 7.5
}
```

---

#### 41. Update Report
```
PUT
http://localhost:8000/api/consultant-reports/1
```
**Body:**
```json
{
  "report": "تقرير محدث...",
  "quality_score": 8.0
}
```

---

#### 42. Delete Report
```
DELETE
http://localhost:8000/api/consultant-reports/1
```

---

## 🏷️ Auctions (يحتاج Token)

#### 43. Get Auctions List
```
GET
http://localhost:8000/api/auctions
```

#### مع Filters:
```
GET
http://localhost:8000/api/auctions?status=active&product_type=تمور
```

---

#### 44. Get Single Auction
```
GET
http://localhost:8000/api/auctions/1
```

---

#### 45. Create Auction
```
POST
http://localhost:8000/api/auctions
```
**Body:**
```json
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
```

---

#### 46. Update Auction
```
PUT
http://localhost:8000/api/auctions/1
```
**Body:**
```json
{
  "description": "تمور سكري - تحديث",
  "end_date": "2024-03-15"
}
```

---

#### 47. Delete Auction
```
DELETE
http://localhost:8000/api/auctions/1
```

---

#### 48. Get Auctions Statistics
```
GET
http://localhost:8000/api/auctions-statistics
```

---

#### 49. Activate Scheduled Auctions
```
POST
http://localhost:8000/api/auctions/activate-scheduled
```

---

## 🚚 Logistics (يحتاج Token)

#### 50. Get Logistics List
```
GET
http://localhost:8000/api/logistics
```

#### مع Filters:
```
GET
http://localhost:8000/api/logistics?status=active&service_type=نقل محاصيل
```

---

#### 51. Get Single Logistics
```
GET
http://localhost:8000/api/logistics/1
```

---

#### 52. Create Logistics
```
POST
http://localhost:8000/api/logistics
```
**Body:**
```json
{
  "company_name": "شركة التوصيل الممتاز",
  "service_type": "نقل محاصيل",
  "contact_person": "سعيد التوصيل",
  "phone": "0507777777",
  "email": "saeed@delivery.com",
  "vehicle_type": "شاحنة مبردة",
  "capacity": "3 أطنان",
  "price_per_km": 4
}
```

---

#### 53. Update Logistics
```
PUT
http://localhost:8000/api/logistics/1
```
**Body:**
```json
{
  "price_per_km": 4.5,
  "availability": "متاح"
}
```

---

#### 54. Delete Logistics
```
DELETE
http://localhost:8000/api/logistics/1
```

---

#### 55. Approve Logistics
```
POST
http://localhost:8000/api/logistics/1/approve
```

---

#### 56. Reject Logistics
```
POST
http://localhost:8000/api/logistics/1/reject
```
**Body:**
```json
{
  "rejection_reason": "بيانات غير مكتملة"
}
```

---

#### 57. Get Logistics Statistics
```
GET
http://localhost:8000/api/logistics-statistics
```

---

## 📊 Dashboard (يحتاج Token)

#### 58. Get Dashboard Statistics
```
GET
http://localhost:8000/api/dashboard
```

---

## 🎯 كيف تستخدم في Postman؟

### الخطوة 1: Login أولاً
```
1. افتح Postman
2. أنشئ New Request
3. اختر POST
4. انسخ الـ URL:
   http://localhost:8000/api/login

5. اذهب لـ Body
6. اختر raw
7. اختر JSON
8. انسخ والصق:
   {
     "email": "admin@example.com",
     "password": "password"
   }

9. اضغط Send
10. احفظ التوكن من Response!
```

### الخطوة 2: احفظ التوكن
```
من Response:
{
  "token": "1|abcdefg..."  ← انسخ هذا
}
```

### الخطوة 3: استخدم التوكن
```
لأي endpoint آخر:

1. اذهب لـ Headers
2. أضف:
   Key: Authorization
   Value: Bearer {الصق_التوكن_هنا}

3. أضف:
   Key: Content-Type
   Value: application/json

4. أضف:
   Key: Accept
   Value: application/json
```

---

## 📝 مثال عملي كامل

### اختبار Users List:

```
1. Method: GET
2. URL: http://localhost:8000/api/users
3. Headers:
   Authorization: Bearer 1|abcdefg...
   Content-Type: application/json
   Accept: application/json
4. اضغط Send
```

### اختبار Create Farm:

```
1. Method: POST
2. URL: http://localhost:8000/api/farms
3. Headers:
   Authorization: Bearer 1|abcdefg...
   Content-Type: application/json
   Accept: application/json
4. Body → raw → JSON:
   {
     "name": "مزرعة التجربة",
     "farmer_id": 1,
     "location": "الرياض",
     "area": 5000,
     "crop": "نخيل",
     "status": "active"
   }
5. اضغط Send
```

---

## ⚠️ ملاحظات مهمة

### 1. تشغيل السيرفر
```
تأكد أن Laravel يعمل:
php artisan serve

إذا يعمل على port آخر، غير localhost:8000
```

### 2. التوكن صالح لمدة معينة
```
إذا حصلت على 401 Unauthorized:
• سجل دخول من جديد
• احصل على توكن جديد
```

### 3. IDs موجودة
```
عند اختبار endpoints مثل:
GET /api/users/1

تأكد أن User بـ ID=1 موجود!
```

### 4. Foreign Keys
```
عند إنشاء Farm:
farmer_id يجب أن يكون موجود!

عند إنشاء Harvest:
farm_id يجب أن يكون موجود!
```

---

## ✅ قائمة اختبار سريعة

```
□ Login ← ابدأ بهذا
□ احفظ التوكن
□ GET /api/user
□ GET /api/users
□ GET /api/farmers
□ GET /api/farms
□ POST /api/farms (أنشئ مزرعة)
□ GET /api/harvests
□ GET /api/dashboard
```

---

## 🎉 انتهى!

**جميع الـ 58 endpoint جاهزة للنسخ واللصق!**

**ابدأ الآن واختبر!** 🚀

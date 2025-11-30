# 📚 دليل API - منصة ثمور

## 🔐 **Authentication APIs**

### 1. تسجيل الدخول
```http
POST /api/login
Content-Type: application/json

{
    "email": "user@example.com",
    "password": "password123"
}
```

**Response:**
```json
{
    "success": true,
    "message": "تم تسجيل الدخول بنجاح",
    "data": {
        "user": {
            "id": 1,
            "name": "أحمد محمد",
            "email": "user@example.com",
            "role": "farmer",
            "is_active": true
        },
        "token": "1|abc123...",
        "token_type": "Bearer"
    }
}
```

### 2. تسجيل مستخدم جديد
```http
POST /api/register
Content-Type: application/json

{
    "name": "أحمد محمد",
    "email": "user@example.com",
    "password": "password123",
    "password_confirmation": "password123",
    "phone": "967771234567",
    "city": "صنعاء",
    "address": "شارع الزبيري",
    "national_id": "12345678901234",
    "role": "farmer"
}
```

### 3. معلومات المستخدم الحالي
```http
GET /api/user
Authorization: Bearer {token}
```

### 4. تسجيل الخروج
```http
POST /api/logout
Authorization: Bearer {token}
```

---

## 👥 **User Management APIs**

### 1. قائمة المستخدمين
```http
GET /api/users
Authorization: Bearer {token}
```

### 2. إنشاء مستخدم جديد
```http
POST /api/users
Authorization: Bearer {token}
Content-Type: application/json

{
    "name": "مستخدم جديد",
    "email": "new@example.com",
    "password": "password123",
    "phone": "01234567890",
    "city": "القاهرة",
    "address": "شارع التحرير",
    "role": "farmer"
}
```

### 3. عرض مستخدم محدد
```http
GET /api/users/{id}
Authorization: Bearer {token}
```

### 4. تحديث مستخدم
```http
PUT /api/users/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
    "name": "اسم محدث",
    "email": "updated@example.com"
}
```

### 5. حذف مستخدم
```http
DELETE /api/users/{id}
Authorization: Bearer {token}
```

### 6. تبديل حالة المستخدم
```http
POST /api/users/{id}/toggle-status
Authorization: Bearer {token}
```

---

## 🌾 **Farmer Management APIs**

### 1. قائمة المزارعين
```http
GET /api/farmers
Authorization: Bearer {token}
```

### 2. إنشاء مزارع جديد
```http
POST /api/farmers
Authorization: Bearer {token}
Content-Type: application/json

{
    "user_id": 1,
    "experience_years": 5,
    "specialization": "زراعة الخضروات",
    "certifications": ["شهادة عضوية زراعية"]
}
```

### 3. عرض مزارع محدد
```http
GET /api/farmers/{id}
Authorization: Bearer {token}
```

### 4. تحديث مزارع
```http
PUT /api/farmers/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
    "experience_years": 6,
    "specialization": "زراعة الفواكه"
}
```

### 5. حذف مزارع
```http
DELETE /api/farmers/{id}
Authorization: Bearer {token}
```

---

## 🏡 **Farm Management APIs**

### 1. قائمة المزارع
```http
GET /api/farms
Authorization: Bearer {token}
```

### 2. إنشاء مزرعة جديدة
```http
POST /api/farms
Authorization: Bearer {token}
Content-Type: application/json

{
    "farmer_id": 1,
    "name": "مزرعة النخيل",
    "location": "الرياض",
    "area": 1000,
    "crop": "النخيل",
    "soil_type": "طيني",
    "irrigation_system": "تنقيط"
}
```

### 3. عرض مزرعة محددة
```http
GET /api/farms/{id}
Authorization: Bearer {token}
```

### 4. تحديث مزرعة
```http
PUT /api/farms/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
    "name": "مزرعة النخيل المحدثة",
    "area": 1200
}
```

### 5. حذف مزرعة
```http
DELETE /api/farms/{id}
Authorization: Bearer {token}
```

### 6. تبديل حالة المزرعة
```http
POST /api/farms/{id}/toggle-status
Authorization: Bearer {token}
```

### 7. مزارع مزارع معين
```http
GET /api/farmers/{id}/farms
Authorization: Bearer {token}
```

---

## 🌱 **Harvest Management APIs**

### 1. قائمة المحاصيل
```http
GET /api/harvests
Authorization: Bearer {token}
```

### 2. إنشاء محصول جديد
```http
POST /api/harvests
Authorization: Bearer {token}
Content-Type: application/json

{
    "farm_id": 1,
    "crop_type": "قمح",
    "planting_date": "2024-01-15",
    "expected_harvest_date": "2024-06-15",
    "area_planted": 500,
    "expected_yield": 2000,
    "notes": "محصول جيد"
}
```

### 3. عرض محصول محدد
```http
GET /api/harvests/{id}
Authorization: Bearer {token}
```

### 4. تحديث محصول
```http
PUT /api/harvests/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
    "crop_type": "قمح محسن",
    "expected_yield": 2500
}
```

### 5. حذف محصول
```http
DELETE /api/harvests/{id}
Authorization: Bearer {token}
```

### 6. محاصيل مزرعة معينة
```http
GET /api/farms/{id}/harvests
Authorization: Bearer {token}
```

---

## 📋 **Evaluation Request APIs**

### 1. قائمة طلبات التقييم
```http
GET /api/eval-requests
Authorization: Bearer {token}
```

### 2. إنشاء طلب تقييم جديد
```http
POST /api/eval-requests
Authorization: Bearer {token}
Content-Type: application/json

{
    "farmer_id": 1,
    "farm_id": 1,
    "request_type": "تقييم التربة",
    "date": "2024-02-15",
    "notes": "طلب تقييم شامل للمزرعة"
}
```

### 3. عرض طلب تقييم محدد
```http
GET /api/eval-requests/{id}
Authorization: Bearer {token}
```

### 4. تحديث طلب تقييم
```http
PUT /api/eval-requests/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
    "request_type": "تقييم المحاصيل",
    "notes": "تحديث الطلب"
}
```

### 5. حذف طلب تقييم
```http
DELETE /api/eval-requests/{id}
Authorization: Bearer {token}
```

### 6. تحديث حالة طلب التقييم
```http
POST /api/eval-requests/{id}/update-status
Authorization: Bearer {token}
Content-Type: application/json

{
    "status": "in_progress"
}
```

### 7. طلبات تقييم مزرعة معينة
```http
GET /api/farms/{id}/eval-requests
Authorization: Bearer {token}
```

---

## 📊 **Consultant Report APIs**

### 1. قائمة التقارير
```http
GET /api/consultant-reports
Authorization: Bearer {token}
```

### 2. إنشاء تقرير جديد
```http
POST /api/consultant-reports
Authorization: Bearer {token}
Content-Type: application/json

{
    "eval_request_id": 1,
    "evaluation_date": "2024-02-20",
    "report": "تقرير مفصل عن حالة المزرعة",
    "is_accepted": true,
    "quality_score": 4.5,
    "notes": "مزرعة ممتازة"
}
```

### 3. عرض تقرير محدد
```http
GET /api/consultant-reports/{id}
Authorization: Bearer {token}
```

### 4. تحديث تقرير
```http
PUT /api/consultant-reports/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
    "report": "تقرير محدث",
    "quality_score": 5.0
}
```

### 5. حذف تقرير
```http
DELETE /api/consultant-reports/{id}
Authorization: Bearer {token}
```

---

## 🏆 **Auction APIs**

### 1. قائمة المزادات
```http
GET /api/auctions
Authorization: Bearer {token}
```

### 2. إنشاء مزاد جديد
```http
POST /api/auctions
Authorization: Bearer {token}
Content-Type: application/json

{
    "title": "مزاد قمح عالي الجودة",
    "description": "قمح عضوي عالي الجودة",
    "product_type": "grains",
    "quantity": 1000,
    "unit": "كيلو",
    "starting_price": 5.50,
    "minimum_increment": 0.25,
    "start_date": "2024-03-01T10:00:00Z",
    "end_date": "2024-03-02T18:00:00Z",
    "location": "الرياض"
}
```

### 3. عرض مزاد محدد
```http
GET /api/auctions/{auction}
Authorization: Bearer {token}
```

### 4. تحديث مزاد
```http
PUT /api/auctions/{auction}
Authorization: Bearer {token}
Content-Type: application/json

{
    "title": "مزاد قمح محدث",
    "starting_price": 6.00
}
```

### 5. حذف مزاد
```http
DELETE /api/auctions/{auction}
Authorization: Bearer {token}
```

### 6. إحصائيات المزادات
```http
GET /api/auctions-statistics
Authorization: Bearer {token}
```

### 7. تنشيط المزادات المجدولة
```http
POST /api/auctions/activate-scheduled
Authorization: Bearer {token}
```

---

## 🚚 **Logistics APIs**

### 1. قائمة الخدمات اللوجستية
```http
GET /api/logistics
Authorization: Bearer {token}
```

### 2. إنشاء خدمة لوجستية جديدة
```http
POST /api/logistics
Authorization: Bearer {token}
Content-Type: application/json

{
    "name": "خدمة النقل السريع",
    "description": "نقل سريع وآمن للمحاصيل",
    "service_type": "transport",
    "provider_name": "شركة النقل الحديث",
    "provider_phone": "01234567890",
    "provider_email": "info@transport.com",
    "coverage_areas": "الرياض، جدة، الدمام",
    "base_price": 100.00,
    "pricing_type": "per_km",
    "vehicle_types": ["شاحنة صغيرة", "شاحنة كبيرة"],
    "temperature_controlled": true,
    "available_24_7": false
}
```

### 3. عرض خدمة لوجستية محددة
```http
GET /api/logistics/{logisticsService}
Authorization: Bearer {token}
```

### 4. تحديث خدمة لوجستية
```http
PUT /api/logistics/{logisticsService}
Authorization: Bearer {token}
Content-Type: application/json

{
    "name": "خدمة النقل المحدثة",
    "base_price": 120.00
}
```

### 5. حذف خدمة لوجستية
```http
DELETE /api/logistics/{logisticsService}
Authorization: Bearer {token}
```

### 6. الموافقة على خدمة
```http
POST /api/logistics/{logisticsService}/approve
Authorization: Bearer {token}
```

### 7. رفض خدمة
```http
POST /api/logistics/{logisticsService}/reject
Authorization: Bearer {token}
```

### 8. إحصائيات الخدمات اللوجستية
```http
GET /api/logistics-statistics
Authorization: Bearer {token}
```

---

## 🔧 **Error Codes**

| Code | Description |
|------|-------------|
| 200 | Success |
| 201 | Created |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 422 | Validation Error |
| 500 | Server Error |

---

## 📝 **Usage Examples**

### Flutter App Example:
```dart
// Login
final response = await http.post(
  Uri.parse('http://localhost:8000/api/login'),
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({
    'email': 'user@example.com',
    'password': 'password123'
  }),
);

final data = jsonDecode(response.body);
final token = data['data']['token'];

// Use token in subsequent requests
final headers = {
  'Authorization': 'Bearer $token',
  'Content-Type': 'application/json'
};
```

### Vue.js with Inertia:
```javascript
// Inertia handles authentication automatically
// No need for manual token management
```

---

## 🚀 **Getting Started**

1. **Setup Database**: Create `farmer` database in XAMPP
2. **Run Migrations**: `php artisan migrate`
3. **Start Server**: `php artisan serve`
4. **Test APIs**: Use Postman or similar tool
5. **Integrate Flutter**: Use the API endpoints above

---

## 📞 **Support**

For any questions or issues, please contact the development team.

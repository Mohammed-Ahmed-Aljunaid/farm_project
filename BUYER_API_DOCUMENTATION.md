# توثيق API الخاص بالمشتري (Buyer API Documentation)

هذا المستند يحتوي على كافة نقاط الاتصال (Endpoints) المتاحة للمستخدمين بصلاحية **مشتري (Buyer)** في منصة "ثمور".

## معلومات عامة
- **Base URL:** `http://localhost:8000/api`
- **Authentication:** يتم استخدام `Bearer Token`. يجب إرسال الـ Token في الـ Header مع كل الطلبات (ما عدا تسجيل الدخول والتسجيل).
- **Headers المطلوبة:**
  ```http
  Accept: application/json
  Content-Type: application/json
  Authorization: Bearer {YOUR_TOKEN}
  ```

---

## 1. المصادقة (Authentication)

### تسجيل الدخول
- **Endpoint:** `POST /login`
- **Body:**
  ```json
  {
    "email": "buyer@example.com",
    "password": "password"
  }
  ```

### تسجيل مستخدم جديد
- **Endpoint:** `POST /register`
- **Body:**
  ```json
  {
    "name": "اسم المشتري",
    "email": "newbuyer@example.com",
    "password": "password",
    "password_confirmation": "password",
    "user_type": "buyer",
    "phone": "777777777", // اختياري
    "city": "صنعاء"      // اختياري
  }
  ```

### تسجيل الخروج
- **Endpoint:** `POST /logout`

### جلب بيانات المستخدم الحالي
- **Endpoint:** `GET /user`

---

## 2. إدارة المزادات والمزايدات (Bids & Auctions)

### إضافة مزايدة جديدة
- **Endpoint:** `POST /bids`
- **الوصف:** تقديم عرض سعر على منتج معروض للمزاد.
- **Body:**
  ```json
  {
    "product_id": 15,
    "amount": 5500
  }
  ```

### عرض جميع مزايداتي
- **Endpoint:** `GET /bids/my-bids`
- **الوصف:** يعرض سجل كامل لكل المزايدات التي قمت بها.

### عرض المزادات الرابحة (التي فزت بها)
- **Endpoint:** `GET /bids/won-auctions`
- **الوصف:** يعرض فقط المزادات التي انتهت وكنت أنت صاحب أعلى سعر فيها.

### عرض المزادات الخاسرة
- **Endpoint:** `GET /bids/lost-auctions`
- **الوصف:** يعرض المزادات التي انتهت ولم تكن أنت الفائز بها.

### تعديل مزايدة
- **Endpoint:** `PUT /bids/{id}`
- **الوصف:** تعديل قيمة المزايدة (يجب أن تكون أعلى من السعر الحالي).
- **Body:**
  ```json
  {
    "amount": 6000
  }
  ```

### حذف مزايدة
- **Endpoint:** `DELETE /bids/{id}`

---

## 3. الشراء والطلبات (Orders)

### طلب شراء مباشر (لمنتجات غير المزاد)
- **Endpoint:** `POST /orders`
- **Body:**
  ```json
  {
    "product_id": 20,
    "quantity": 5,
    "notes": "يرجى التغليف الجيد" // اختياري
  }
  ```

### سجل مشترياتي
- **Endpoint:** `GET /orders/my-purchases`
- **الوصف:** عرض قائمة بجميع الطلبات التي قمت بشرائها.

---

## 4. الخدمات اللوجستية / التوصيل (Logistics)

### إنشاء طلب نقل (توصيل)
- **Endpoint:** `POST /logistics-requests`
- **الوصف:** طلب خدمة نقل لطلب شراء أو مزاد فزت به.
- **Body:**
  ```json
  {
    "order_id": 105,       // رقم الطلب أو المزاد الفائز
    "pickup_location": "عنوان المزرعة (تلقائي غالباً)",
    "delivery_location": "عنوان التوصيل الخاص بي",
    "preferred_date": "2024-01-20",
    "notes": "احتاج شاحنة مبردة"
  }
  ```

### عرض طلبات النقل الخاصة بي
- **Endpoint:** `GET /logistics-requests/my-requests`

### تفاصيل طلب نقل
- **Endpoint:** `GET /logistics-requests/{id}`

### قبول عرض سعر للنقل
- **Endpoint:** `POST /logistics-requests/{id}/accept`
- **الوصف:** الموافقة على التكلفة المقدمة من شركة النقل أو المسؤول.

### رفض عرض سعر للنقل
- **Endpoint:** `POST /logistics-requests/{id}/reject`

---

## 5. تصفح المنتجات والمزادات (Marketplace)

### تصفح المنتجات
- **Endpoint:** `GET /products`
- **Parameters (Optional):** `?category=fruits&search=tomatot`

### تفاصيل منتج
- **Endpoint:** `GET /products/{id}`

### المزادات النشطة حالياً
- **Endpoint:** `GET /auctions/active`
- **الوصف:** يعرض فقط المزادات السارية التي يمكن المزايدة عليها الآن.

### تصفح جميع المزادات
- **Endpoint:** `GET /auctions`

---

## 6. الإشعارات (Notifications)

### عرض الإشعارات
- **Endpoint:** `GET /notifications`

### تحديد الكل كمقروء
- **Endpoint:** `POST /notifications/mark-all-read`

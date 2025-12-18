# API Endpoints Documentation - مشروع المزارعين (محدث)

**Base URL:** `http://127.0.0.1:8000/api`  
**تاريخ التحديث:** 2025-12-15

---

## 📋 جدول المحتويات

1. [Authentication](#1-authentication)
2. [Users](#2-users-admin-only)
3. [Products](#3-products)
4. [Auctions](#4-auctions)
5. [Bids](#5-bids)
6. [Orders](#6-orders)
7. [Logistics Requests](#7-logistics-requests)
8. [Consultation Requests](#8-consultation-requests)
9. [Notifications](#9-notifications)
10. [Dashboard](#10-dashboard)

---

## 🔑 Headers المطلوبة

### للطلبات العامة (بدون مصادقة):
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json"
}
```

### للطلبات المحمية (تحتاج Token):
```json
{
  "Content-Type": "application/json",
  "Accept": "application/json",
  "Authorization": "Bearer YOUR_TOKEN_HERE"
}
```

### للطلبات التي تحتوي على ملفات:
```json
{
  "Content-Type": "multipart/form-data",
  "Accept": "application/json",
  "Authorization": "Bearer YOUR_TOKEN_HERE"
}
```

---

## 1. Authentication

### 1.1 تسجيل الدخول
```
POST /api/login
```

**Headers:** عامة (بدون Token)

**Request:**
```json
{
  "email": "admin@example.com",
  "password": "password123"
}
```

**Response (200):**
```json
{
  "user": {
    "id": 1,
    "name": "Admin User",
    "email": "admin@example.com",
    "user_type": "admin",
    "phone": "0555123456"
  },
  "token": "1|abcdef123456789...",
  "message": "Login successful"
}
```

---

### 1.2 تسجيل مستخدم جديد
```
POST /api/register
```

**Headers:** عامة

**Request:**
```json
{
  "name": "محمد أحمد",
  "email": "mohammed@example.com",
  "password": "password123",
  "password_confirmation": "password123",
  "phone": "0555123456",
  "user_type": "farmer",
  "governorate": "جازان",
  "region": "صامطة"
}
```

**Response (201):**
```json
{
  "user": {
    "id": 5,
    "name": "محمد أحمد",
    "email": "mohammed@example.com",
    "user_type": "farmer"
  },
  "token": "2|xyz789...",
  "message": "Registration successful"
}
```

---

### 1.3 الحصول على بيانات المستخدم الحالي
```
GET /api/user
```

**Headers:** محمية (Token مطلوب)

**Response (200):**
```json
{
  "id": 1,
  "name": "Admin User",
  "email": "admin@example.com",
  "user_type": "admin",
  "phone": "0555123456",
  "governorate": "الرياض",
  "region": "حي النخيل",
  "is_active": true
}
```

---

### 1.4 تسجيل الخروج
```
POST /api/logout
```

**Headers:** محمية

**Response (200):**
```json
{
  "message": "Logged out successfully"
}
```

---

### 1.5 نسيت كلمة المرور
```
POST /api/forgot-password
```

**Headers:** عامة

**Request:**
```json
{
  "email": "user@example.com"
}
```

**Response (200):**
```json
{
  "message": "Password reset link sent to your email"
}
```

---

### 1.6 إعادة تعيين كلمة المرور
```
POST /api/reset-password
```

**Headers:** عامة

**Request:**
```json
{
  "email": "user@example.com",
  "password": "newpassword123",
  "password_confirmation": "newpassword123",
  "token": "reset_token_here"
}
```

**Response (200):**
```json
{
  "message": "Password reset successfully"
}
```

---

## 2. Users (Admin Only)

### 2.1 قائمة المستخدمين
```
GET /api/users
```

**Headers:** محمية + Admin

**Query Parameters:**
- `page` (optional): رقم الصفحة
- `per_page` (optional): عدد العناصر في الصفحة

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "name": "Admin User",
      "email": "admin@example.com",
      "user_type": "admin",
      "phone": "0555123456",
      "is_active": true,
      "created_at": "2025-12-15T00:00:00.000000Z"
    }
  ],
  "current_page": 1,
  "total": 50,
  "per_page": 15
}
```

---

### 2.2 إنشاء مستخدم
```
POST /api/users
```

**Headers:** محمية + Admin

**Request:**
```json
{
  "name": "مستخدم جديد",
  "email": "newuser@example.com",
  "password": "password123",
  "user_type": "buyer",
  "phone": "0544111222",
  "governorate": "الرياض",
  "region": "حي السلام"
}
```

**Response (201):**
```json
{
  "message": "User created successfully",
  "user": {
    "id": 10,
    "name": "مستخدم جديد",
    "email": "newuser@example.com",
    "user_type": "buyer"
  }
}
```

---

### 2.3 عرض مستخدم
```
GET /api/users/{id}
```

**Headers:** محمية + Admin

**Response (200):**
```json
{
  "id": 1,
  "name": "Admin User",
  "email": "admin@example.com",
  "user_type": "admin",
  "phone": "0555123456",
  "governorate": "الرياض",
  "is_active": true,
  "created_at": "2025-12-15T00:00:00.000000Z"
}
```

---

### 2.4 تحديث مستخدم
```
PUT /api/users/{id}
```

**Headers:** محمية + Admin

**Request:**
```json
{
  "name": "اسم محدث",
  "phone": "0555999888"
}
```

**Response (200):**
```json
{
  "message": "User updated successfully",
  "user": {
    "id": 10,
    "name": "اسم محدث",
    "phone": "0555999888"
  }
}
```

---

### 2.5 حذف مستخدم
```
DELETE /api/users/{id}
```

**Headers:** محمية + Admin

**Response (200):**
```json
{
  "message": "User deleted successfully"
}
```

---

### 2.6 تفعيل/تعطيل مستخدم
```
POST /api/users/{id}/toggle-status
```

**Headers:** محمية + Admin

**Response (200):**
```json
{
  "message": "User status updated successfully",
  "is_active": false
}
```

---

## 3. Products

### 3.1 قائمة المنتجات
```
GET /api/products
```

**Headers:** محمية

**Query Parameters:**
- `status` (optional): pending, approved, rejected
- `type` (optional): نوع المنتج
- `sales_method` (optional): store, auction

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "name": "طماطم طازجة",
      "type": "خضروات",
      "quantity": 100,
      "unit": "كجم",
      "price": 5.50,
      "sales_method":"store"-"auction",
      "status": "approved",
      "location": "جازان - صامطة",
      "seller": {
        "id": 2,
        "name": "مزارع أحمد",
        "phone": "0555123456"
      },
      "media": [
        {
          "id": 1,
          "url": "http://127.0.0.1:8000/storage/products/tomato.jpg"
        }
      ],
      "admin_approval_date": "2025-12-15T02:00:00.000000Z",
      "created_at": "2025-12-14T00:00:00.000000Z"
    }
  ],
  "current_page": 1,
  "total": 100
}
```

---

### 3.2 عرض منتج واحد
```
GET /api/products/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "id": 1,
  "name": "طماطم طازجة",
  "type": "خضروات",
  "quantity": 100,
  "unit": "كجم",
  "price": 5.50,
  "sales_method": "direct",
  "status": "approved",
  "location": "جازان - صامطة",
  "description": "طماطم طازجة من المزرعة",
  "seller": {
    "id": 2,
    "name": "مزارع أحمد",
    "phone": "0555123456",
    "governorate": "جازان"
  },
  "media": [
    {
      "id": 1,
      "url": "http://127.0.0.1:8000/storage/products/tomato.jpg"
    }
  ]
}
```

---

### 3.3 إنشاء منتج (Farmer Only)
```
POST /api/products
```

**Headers:** محمية + Farmer + multipart/form-data

**Request (Form Data):**
```
name: "خيار طازج"
type: "خضروات"
quantity: 50
unit: "كجم"
price: 3.00
sales_method: "direct"
location: "جازان - صامطة"
description: "خيار طازج من المزرعة"
image_file: [FILE]
```

**Response (201):**
```json
{
  "message": "Product created successfully",
  "product": {
    "id": 15,
    "name": "خيار طازج",
    "status": "pending",
    "seller_id": 2
  }
}
```

---

### 3.4 تحديث منتج (Farmer Only)
```
PUT /api/products/{id}
```

**Headers:** محمية + Farmer

**Request:**
```json
{
  "name": "خيار طازج محدث",
  "price": 3.50,
  "quantity": 60
}
```

**Response (200):**
```json
{
  "message": "Product updated successfully",
  "product": {
    "id": 15,
    "name": "خيار طازج محدث",
    "price": 3.50
  }
}
```

---

### 3.5 حذف منتج (Farmer Only)
```
DELETE /api/products/{id}
```

**Headers:** محمية + Farmer

**Response (200):**
```json
{
  "message": "Product deleted successfully"
}
```

---

### 3.6 منتجاتي (Farmer Only)
```
GET /api/products/my-products
```

**Headers:** محمية + Farmer

**Response (200):**
```json
{
  "data": [
    {
      "id": 15,
      "name": "خيار طازج",
      "status": "pending",
      "quantity": 50,
      "price": 3.00
    }
  ]
}
```

---

### 3.7 الموافقة على منتج (Admin Only)
```
POST /api/products/{id}/approve
```

**Headers:** محمية + Admin

**Response (200):**
```json
{
  "message": "تم قبول المنتج بنجاح",
  "product": {
    "id": 15,
    "status": "approved",
    "admin_approval_date": "2025-12-15T04:00:00.000000Z"
  }
}
```

---

### 3.8 رفض منتج (Admin Only)
```
POST /api/products/{id}/reject
```

**Headers:** محمية + Admin

**Request:**
```json
{
  "rejection_reason": "الصور غير واضحة"
}
```

**Response (200):**
```json
{
  "message": "تم رفض المنتج",
  "product": {
    "id": 15,
    "status": "rejected",
    "rejection_reason": "الصور غير واضحة"
  }
}
```

---

### 3.9 إحصائيات المنتجات
```
GET /api/products/statistics
```

**Headers:** محمية

**Response (200):**
```json
{
  "total": 100,
  "pending": 15,
  "approved": 80,
  "rejected": 5
}
```

---

### 3.10 المنتجات المعتمدة
```
GET /api/products/approved
```

**Headers:** محمية

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "name": "طماطم طازجة",
      "status": "approved",
      "price": 5.50
    }
  ]
}
```

---

### 3.11 المزادات النشطة
```
GET /api/products/active-auctions
```

**Headers:** محمية

**Response (200):**
```json
{
  "data": [
    {
      "id": 5,
      "name": "قمح عضوي",
      "sales_method": "auction",
      "min_bid": 1000,
      "auction_end": "2025-12-20T23:59:59.000000Z"
    }
  ]
}
```

---

## 4. Auctions

### 4.1 قائمة المزادات
```
GET /api/auctions
```

**Headers:** محمية

**Query Parameters:**
- `status` (optional): active, ended

**Response (200):**
```json
{
  "data": [
    {
      "id": 5,
      "name": "قمح عضوي",
      "min_bid": 1000,
      "current_bid": 1500,
      "auction_start": "2025-12-10T00:00:00.000000Z",
      "auction_end": "2025-12-20T23:59:59.000000Z",
      "status": "approved",
      "seller": {
        "id": 2,
        "name": "مزارع علي",
        "phone": "0555123456"
      },
      "bids": [
        {
          "id": 10,
          "amount": 1500,
          "buyer_id": 3
        }
      ],
      "media": []
    }
  ]
}
```

---

### 4.2 عرض مزاد واحد
```
GET /api/auctions/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "id": 5,
  "name": "قمح عضوي",
  "type": "حبوب",
  "quantity": 1000,
  "unit": "كجم",
  "min_bid": 1000,
  "current_bid": 1500,
  "auction_start": "2025-12-10T00:00:00.000000Z",
  "auction_end": "2025-12-20T23:59:59.000000Z",
  "seller": {
    "id": 2,
    "name": "مزارع علي"
  },
  "bids": [
    {
      "id": 10,
      "amount": 1500,
      "buyer": {
        "id": 3,
        "name": "مشتري محمد"
      },
      "created_at": "2025-12-15T03:00:00.000000Z"
    }
  ]
}
```

---

### 4.3 إحصائيات المزادات
```
GET /api/auctions/statistics
```

**Headers:** محمية

**Response (200):**
```json
{
  "total": 20,
  "active": 5,
  "ended": 10,
  "pending": 5
}
```

---

## 5. Bids (المزايدات)

### 5.1 قائمة المزايدات
```
GET /api/bids
```

**Headers:** محمية

**Response (200):**
```json
{
  "data": [
    {
      "id": 10,
      "auction_id": 5,
      "buyer_id": 3,
      "amount": 1500,
      "is_winner": false,
      "created_at": "2025-12-15T03:00:00.000000Z"
    }
  ]
}
```

---

### 5.2 عرض مزايدة واحدة
```
GET /api/bids/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "id": 10,
  "auction_id": 5,
  "buyer_id": 3,
  "amount": 1500,
  "is_winner": false,
  "auction": {
    "id": 5,
    "name": "قمح عضوي"
  }
}
```

---

### 5.3 تقديم مزايدة (Buyer Only)
```
POST /api/bids
```

**Headers:** محمية + Buyer

**Request:**
```json
{
  "auction_id": 5,
  "amount": 1600
}
```

**Response (201):**
```json
{
  "message": "Bid placed successfully",
  "bid": {
    "id": 15,
    "auction_id": 5,
    "buyer_id": 3,
    "amount": 1600
  }
}
```

---

### 5.4 تحديث مزايدة (Buyer Only)
```
PUT /api/bids/{id}
```

**Headers:** محمية + Buyer

**Request:**
```json
{
  "amount": 1700
}
```

**Response (200):**
```json
{
  "message": "Bid updated successfully",
  "bid": {
    "id": 15,
    "amount": 1700
  }
}
```

---

### 5.5 حذف مزايدة (Buyer Only)
```
DELETE /api/bids/{id}
```

**Headers:** محمية + Buyer

**Response (200):**
```json
{
  "message": "Bid deleted successfully"
}
```

---

### 5.6 مزايداتي (Buyer Only)
```
GET /api/bids/my-bids
```

**Headers:** محمية + Buyer

**Response (200):**
```json
{
  "data": [
    {
      "id": 15,
      "auction_id": 5,
      "amount": 1600,
      "auction": {
        "name": "قمح عضوي",
        "auction_end": "2025-12-20T23:59:59.000000Z"
      }
    }
  ]
}
```

---

### 5.7 المزادات الرابحة (Buyer Only)
```
GET /api/bids/won-auctions
```

**Headers:** محمية + Buyer

**Response (200):**
```json
{
  "data": [
    {
      "id": 12,
      "auction_id": 3,
      "amount": 2000,
      "is_winner": true,
      "auction": {
        "name": "شعير",
        "status": "ended"
      }
    }
  ]
}
```

---

### 5.8 المزادات الخاسرة (Buyer Only)
```
GET /api/bids/lost-auctions
```

**Headers:** محمية + Buyer

**Response (200):**
```json
{
  "data": [
    {
      "id": 10,
      "auction_id": 2,
      "amount": 1500,
      "is_winner": false,
      "auction": {
        "name": "ذرة",
        "status": "ended"
      }
    }
  ]
}
```

---

## 6. Orders (الطلبات)

### 6.1 قائمة الطلبات
```
GET /api/orders
```

**Headers:** محمية (Admin يرى الكل، غيره يرى طلباته)

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "buyer": {
        "id": 3,
        "name": "مشتري محمد",
        "phone": "0555111222"
      },
      "product": {
        "id": 1,
        "name": "طماطم طازجة",
        "price": 5.50,
        "seller": {
          "id": 2,
          "name": "مزارع أحمد",
          "phone": "0555123456"
        },
        "media": [
          {
            "url": "http://127.0.0.1:8000/storage/products/tomato.jpg"
          }
        ]
      },
      "quantity": 10,
      "total_price": 55.00,
      "status": "pending",
      "delivery_method": "delivery",
      "contact_seller": false,
      "created_at": "2025-12-15T03:00:00.000000Z"
    }
  ]
}
```

---

### 6.2 عرض طلب واحد
```
GET /api/orders/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "id": 1,
  "buyer_id": 3,
  "product_id": 1,
  "quantity": 10,
  "total_price": 55.00,
  "status": "pending",
  "delivery_method": "delivery",
  "buyer": {
    "name": "مشتري محمد",
    "phone": "0555111222"
  },
  "product": {
    "name": "طماطم طازجة",
    "seller": {
      "name": "مزارع أحمد"
    }
  }
}
```

---

### 6.3 إنشاء طلب (Buyer Only)
```
POST /api/orders
```

**Headers:** محمية + Buyer

**Request:**
```json
{
  "product_id": 1,
  "quantity": 10,
  "delivery_method": "delivery"
}
```

**Response (201):**
```json
{
  "message": "Order created successfully",
  "order": {
    "id": 5,
    "product_id": 1,
    "quantity": 10,
    "total_price": 55.00,
    "status": "pending"
  }
}
```

---

### 6.4 مشترياتي (Buyer Only)
```
GET /api/orders/my-purchases
```

**Headers:** محمية + Buyer

**Response (200):**
```json
{
  "data": [
    {
      "id": 5,
      "product": {
        "name": "طماطم طازجة"
      },
      "quantity": 10,
      "total_price": 55.00,
      "status": "pending"
    }
  ]
}
```

---

### 6.5 مبيعاتي (Farmer Only)
```
GET /api/orders/my-sales
```

**Headers:** محمية + Farmer

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "buyer": {
        "name": "مشتري محمد",
        "phone": "0555111222"
      },
      "product": {
        "name": "طماطم طازجة"
      },
      "quantity": 10,
      "total_price": 55.00,
      "status": "pending"
    }
  ]
}
```

---

### 6.6 تأكيد طلب (Farmer Only)
```
POST /api/orders/{id}/confirm
```

**Headers:** محمية + Farmer

**Response (200):**
```json
{
  "message": "Order confirmed successfully",
  "order": {
    "id": 1,
    "status": "confirmed"
  }
}
```

---

### 6.7 إلغاء طلب (Farmer Only)
```
POST /api/orders/{id}/cancel
```

**Headers:** محمية + Farmer

**Request:**
```json
{
  "reason": "المنتج غير متوفر"
}
```

**Response (200):**
```json
{
  "message": "Order cancelled successfully",
  "order": {
    "id": 1,
    "status": "cancelled"
  }
}
```

---

## 7. Logistics Requests (طلبات الخدمات اللوجستية)

### 7.1 قائمة الطلبات اللوجستية (Admin)
```
GET /api/logistics-requests
```

**Headers:** محمية + Admin

**Query Parameters:**
- `status` (optional): pending, responded, completed
- `requester_type` (optional): buyer, farmer

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "buyer_id": 3,
      "type": "transport",
      "status": "pending",
      "requester_name": "محمد أحمد",
      "requester_phone": "0555123456",
      "requester_type": "farmer",
      "needs_transport": true,
      "needs_cooling": true,
      "needs_packaging": false,
      "pickup_location": "جازان - مزرعة الجنيد",
      "delivery_location": "الرياض - حي النخيل",
      "estimated_weight": 100.00,
      "requested_date": "2025-12-20",
      "estimated_cost": null,
      "admin_response": null,
      "details": {},
      "created_at": "2025-12-15T02:00:00.000000Z"
    }
  ],
  "current_page": 1,
  "total": 15
}
```

---

### 7.2 عرض طلب لوجستي واحد
```
GET /api/logistics-requests/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "id": 1,
  "requester_name": "محمد أحمد",
  "requester_phone": "0555123456",
  "requester_type": "farmer",
  "needs_transport": true,
  "needs_cooling": true,
  "needs_packaging": false,
  "pickup_location": "جازان - مزرعة الجنيد",
  "delivery_location": "الرياض - حي النخيل",
  "estimated_weight": 100.00,
  "requested_date": "2025-12-20",
  "status": "pending",
  "buyer": {
    "id": 3,
    "name": "محمد أحمد"
  }
}
```

---

### 7.3 إنشاء طلب لوجستي (Buyer/Farmer)
```
POST /api/logistics-requests
```

**Headers:** محمية + (Buyer أو Farmer)

**Request:**
```json
{
  "type": "transport",
  "details": {},
  "requester_name": "أحمد محمد",
  "requester_phone": "0544111222",
  "requester_type": "buyer",
  "needs_transport": true,
  "needs_cooling": false,
  "needs_packaging": true,
  "pickup_location": "الرياض - حي السلام",
  "delivery_location": "جدة - حي الروضة",
  "estimated_weight": 50,
  "requested_date": "2025-12-25"
}
```

**Response (201):**
```json
{
  "message": "Logistics request sent successfully",
  "data": {
    "id": 5,
    "status": "pending",
    "requester_name": "أحمد محمد"
  }
}
```

---

### 7.4 تحديث طلب لوجستي
```
PUT /api/logistics-requests/{id}
```

**Headers:** محمية

**Request:**
```json
{
  "status": "in_progress"
}
```

**Response (200):**
```json
{
  "message": "Updated successfully",
  "data": {
    "id": 5,
    "status": "in_progress"
  }
}
```

---

### 7.5 حذف طلب لوجستي
```
DELETE /api/logistics-requests/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "message": "Deleted successfully"
}
```

---

### 7.6 الاستجابة لطلب لوجستي (Admin Only)
```
POST /api/logistics-requests/{id}/respond
```

**Headers:** محمية + Admin

**Request:**
```json
{
  "estimated_cost": 1500,
  "admin_response": "سيتم التنفيذ خلال 3 أيام. التكلفة تشمل النقل والتغليف.",
  "execution_date": "2025-12-18"
}
```

**Response (200):**
```json
{
  "success": true,
  "message": "تم إرسال الاستجابة بنجاح",
  "data": {
    "id": 5,
    "status": "responded",
    "estimated_cost": 1500.00,
    "admin_response": "سيتم التنفيذ خلال 3 أيام..."
  }
}
```

---

### 7.7 إحصائيات الخدمات اللوجستية (Admin)
```
GET /api/logistics-requests/statistics
```

**Headers:** محمية + Admin

**Response (200):**
```json
{
  "total": 15,
  "pending": 5,
  "responded": 8,
  "completed": 2,
  "by_type": {
    "transport": 10,
    "cooling": 3,
    "packaging": 2
  }
}
```

---

## 8. Consultation Requests (طلبات الاستشارات)

### 8.1 قائمة طلبات الاستشارات
```
GET /api/consultation-requests
```

**Headers:** محمية

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "farmer_id": 2,
      "consultant_id": null,
      "type": "agricultural",
      "status": "pending",
      "governorate": "جازان",
      "region": "صامطة",
      "details": {
        "land_area": 100,
        "soil_type": "طينية",
        "problem": "ضعف الإنتاج"
      },
      "created_at": "2025-12-15T01:00:00.000000Z"
    }
  ]
}
```

---

### 8.2 عرض طلب استشارة واحد
```
GET /api/consultation-requests/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "id": 1,
  "farmer_id": 2,
  "consultant_id": null,
  "type": "agricultural",
  "status": "pending",
  "governorate": "جازان",
  "region": "صامطة",
  "details": {
    "land_area": 100,
    "soil_type": "طينية",
    "water_type": "جوفية",
    "problem": "ضعف الإنتاج"
  },
  "farmer": {
    "id": 2,
    "name": "مزارع أحمد",
    "phone": "0555123456"
  }
}
```

---

### 8.3 إنشاء طلب استشارة (Farmer Only)
```
POST /api/consultation-requests
```

**Headers:** محمية + Farmer

**Request:**
```json
{
  "type": "agricultural",
  "governorate": "جازان",
  "region": "صامطة",
  "details": {
    "land_area": 100,
    "soil_type": "رملية",
    "water_type": "جوفية",
    "problem": "تحسين الإنتاج"
  }
}
```

**Response (201):**
```json
{
  "message": "Consultation request created successfully",
  "consultation": {
    "id": 5,
    "type": "agricultural",
    "status": "pending"
  }
}
```

---

### 8.4 تحديث طلب استشارة (Admin)
```
PUT /api/consultation-requests/{id}
```

**Headers:** محمية + Admin

**Request:**
```json
{
  "consultant_id": 4,
  "status": "assigned"
}
```

**Response (200):**
```json
{
  "message": "Consultation updated successfully",
  "consultation": {
    "id": 5,
    "consultant_id": 4,
    "status": "assigned"
  }
}
```

---

### 8.5 حذف طلب استشارة (Admin)
```
DELETE /api/consultation-requests/{id}
```

**Headers:** محمية + Admin

**Response (200):**
```json
{
  "message": "Consultation deleted successfully"
}
```

---

### 8.6 استشاراتي (Farmer Only)
```
GET /api/consultation-requests/my-consultations
```

**Headers:** محمية + Farmer

**Response (200):**
```json
{
  "data": [
    {
      "id": 5,
      "type": "agricultural",
      "status": "pending",
      "created_at": "2025-12-15T02:00:00.000000Z"
    }
  ]
}
```

---

### 8.7 الاستشارات المعينة لي (Consultant Only)
```
GET /api/consultation-requests/assigned-to-me
```

**Headers:** محمية + Consultant

**Response (200):**
```json
{
  "data": [
    {
      "id": 5,
      "farmer": {
        "name": "مزارع أحمد",
        "phone": "0555123456"
      },
      "type": "agricultural",
      "status": "assigned",
      "details": {}
    }
  ]
}
```

---

### 8.8 تقديم تقرير استشارة (Consultant Only)
```
POST /api/consultation-requests/{id}/submit-report
```

**Headers:** محمية + Consultant

**Request:**
```json
{
  "report": "بعد فحص التربة والمحصول...",
  "recommendations": "يُنصح بتحسين نظام الري وإضافة سماد عضوي",
  "suitable_crops": ["قمح", "شعير", "ذرة"]
}
```

**Response (200):**
```json
{
  "message": "Report submitted successfully",
  "consultation": {
    "id": 5,
    "status": "completed"
  }
}
```

---

### 8.9 الموافقة على استشارة (Admin)
```
POST /api/consultations/{id}/approve
```

**Headers:** محمية + Admin

**Response (200):**
```json
{
  "message": "Consultation approved successfully"
}
```

---

### 8.10 رفض استشارة (Admin)
```
POST /api/consultations/{id}/reject
```

**Headers:** محمية + Admin

**Request:**
```json
{
  "reason": "معلومات غير كافية"
}
```

**Response (200):**
```json
{
  "message": "Consultation rejected successfully"
}
```

---

## 9. Notifications (الإشعارات)

### 9.1 قائمة الإشعارات
```
GET /api/notifications
```

**Headers:** محمية

**Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "type": "product_approved",
      "title": "تم قبول منتجك",
      "message": "تم قبول منتج طماطم طازجة",
      "data": {
        "product_id": 1
      },
      "is_read": false,
      "created_at": "2025-12-15T03:00:00.000000Z"
    }
  ]
}
```

---

### 9.2 عرض إشعار واحد
```
GET /api/notifications/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "id": 1,
  "type": "product_approved",
  "title": "تم قبول منتجك",
  "message": "تم قبول منتج طماطم طازجة",
  "is_read": false,
  "created_at": "2025-12-15T03:00:00.000000Z"
}
```

---

### 9.3 إنشاء إشعار
```
POST /api/notifications
```

**Headers:** محمية

**Request:**
```json
{
  "type": "custom",
  "title": "عنوان الإشعار",
  "message": "نص الإشعار"
}
```

**Response (201):**
```json
{
  "message": "Notification created successfully",
  "notification": {
    "id": 10,
    "title": "عنوان الإشعار"
  }
}
```

---

### 9.4 تحديث إشعار
```
PUT /api/notifications/{id}
```

**Headers:** محمية

**Request:**
```json
{
  "is_read": true
}
```

**Response (200):**
```json
{
  "message": "Notification updated successfully"
}
```

---

### 9.5 حذف إشعار
```
DELETE /api/notifications/{id}
```

**Headers:** محمية

**Response (200):**
```json
{
  "message": "Notification deleted successfully"
}
```

---

### 9.6 تحديد جميع الإشعارات كمقروءة
```
POST /api/notifications/mark-all-read
```

**Headers:** محمية

**Response (200):**
```json
{
  "message": "All notifications marked as read"
}
```

---

## 10. Dashboard (لوحة التحكم)

### 10.1 إحصائيات Dashboard
```
GET /api/dashboard/stats
```

**Headers:** محمية

**Response (200):**
```json
{
  "total_users": 50,
  "active_users": 45,
  "farmers": 20,
  "consultants": 5,
  "products": 100,
  "pending_products": 15,
  "approved_products": 80,
  "active_auctions": 5,
  "orders": 200,
  "pending_orders": 20,
  "completed_orders": 150,
  "pending_logistics": 10,
  "total_consultations": 30,
  "pending_consultations": 8,
  "users_growth": 15.5,
  "users_by_role": {
    "admin": 2,
    "farmer": 20,
    "buyer": 25,
    "consultant": 3
  },
  "products_by_status": {
    "معلق": 15,
    "مقبول": 80,
    "مرفوض": 5
  },
  "new_users_last_7_days": [2, 3, 1, 4, 2, 5, 3]
}
```

---

## 📝 ملاحظات مهمة

### أنواع المستخدمين والصلاحيات:

| Role | الصلاحيات |
|------|-----------|
| **admin** | الوصول لجميع الـ endpoints + إدارة المستخدمين + الموافقة/الرفض |
| **farmer** | إنشاء منتجات + طلب استشارات + طلبات لوجستية + إدارة المبيعات |
| **buyer** | الشراء + المزايدة + طلبات لوجستية |
| **consultant** | الاستشارات المعينة له + تقديم التقارير |

### رموز الحالة (Status Codes):

| Code | المعنى |
|------|--------|
| 200 | نجاح |
| 201 | تم الإنشاء بنجاح |
| 401 | غير مصرح (Unauthorized) - Token غير صحيح |
| 403 | ممنوع (Forbidden) - لا توجد صلاحية |
| 404 | غير موجود |
| 422 | بيانات غير صحيحة (Validation Error) |
| 500 | خطأ في الخادم |

### للاختبار:
1. استخدم **Postman** أو **Insomnia**
2. ابدأ بـ `/api/login` للحصول على Token
3. استخدم Token في Header `Authorization: Bearer TOKEN`
4. جرب الـ endpoints حسب نوع المستخدم

---

**إجمالي Endpoints:** 69 endpoint  
**آخر تحديث:** 2025-12-15  
**الإصدار:** 1.0

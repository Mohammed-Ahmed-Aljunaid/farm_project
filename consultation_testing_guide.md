# 🧪 دليل اختبار نظام الاستشارات الكامل

> **الهدف:** اختبار Flow الكامل من طلب الاستشارة حتى استلام التقرير

---

## 📋 **السيناريو الكامل:**

```
1. المزارع يطلب استشارة
2. Admin يعين استشاري
3. الاستشاري يستلم إشعار
4. الاستشاري يعرض الطلب
5. الاستشاري يزور المزرعة
6. الاستشاري يرسل التقرير
7. المزارع يستلم إشعار
8. المزارع يعرض التقرير
```

---

## 🎬 **الخطوة 1: المزارع يطلب استشارة**

### **في Postman:**

```
POST http://localhost:8000/api/consultation-requests
```

**Headers:**
```
Authorization: Bearer FARMER_TOKEN
Content-Type: application/json
Accept: application/json
```

**Body (JSON):**
```json
{
    "type": "agricultural",
    "details": {
        "crop_type": "طماطم",
        "land_area": 5,
        "location": "مزرعة الخير - صنعاء",
        "description": "أريد فحص جودة المحصول قبل البيع. المحصول جاهز للحصاد."
    },
    "notes": "يرجى الزيارة خلال 3 أيام"
}
```

**Response المتوقع (201):**
```json
{
    "message": "Consultation requested successfully",
    "data": {
        "id": 1,
        "farmer_id": 2,
        "consultant_id": null,
        "type": "agricultural",
        "status": "pending",
        "details": {
            "crop_type": "طماطم",
            "land_area": 5,
            "location": "مزرعة الخير - صنعاء",
            "description": "أريد فحص جودة المحصول قبل البيع"
        },
        "notes": "يرجى الزيارة خلال 3 أيام",
        "report": null,
        "created_at": "2025-12-20T07:00:00.000000Z"
    }
}
```

✅ **احفظ الـ `id` (مثلاً: 1) - ستحتاجه في الخطوات التالية**

---

## 🎬 **الخطوة 2: Admin يعين استشاري**

### **في Postman:**

```
PUT http://localhost:8000/api/consultation-requests/1
```

**Headers:**
```
Authorization: Bearer ADMIN_TOKEN
Content-Type: application/json
Accept: application/json
```

**Body (JSON):**
```json
{
    "consultant_id": 3,
    "status": "assigned"
}
```

**Response المتوقع (200):**
```json
{
    "message": "Updated successfully",
    "data": {
        "id": 1,
        "farmer_id": 2,
        "consultant_id": 3,
        "status": "assigned",
        "farmer": {
            "id": 2,
            "name": "المزارع أحمد",
            "phone": "777123456"
        },
        "consultant": {
            "id": 3,
            "name": "الاستشاري محمد",
            "phone": "777888999"
        }
    }
}
```

✅ **الآن تم إرسال إشعار تلقائي للاستشاري!**

---

## 🎬 **الخطوة 3: التحقق من إشعار الاستشاري**

### **في Postman:**

```
GET http://localhost:8000/api/notifications
```

**Headers:**
```
Authorization: Bearer CONSULTANT_TOKEN
Accept: application/json
```

**Response المتوقع (200):**
```json
{
    "data": [
        {
            "id": 1,
            "type": "consultation_assigned",
            "title": "طلب استشارة جديد",
            "body": "تم تكليفك بطلب استشارة من المزارع المزارع أحمد",
            "is_read": false,
            "data": {
                "consultation_id": 1,
                "farmer_id": 2,
                "type": "agricultural"
            },
            "created_at": "2025-12-20T07:05:00.000000Z"
        }
    ]
}
```

✅ **الإشعار وصل للاستشاري!**

---

## 🎬 **الخطوة 4: الاستشاري يعرض الطلبات المكلف بها**

### **في Postman:**

```
GET http://localhost:8000/api/consultation-requests/assigned-to-me
```

**Headers:**
```
Authorization: Bearer CONSULTANT_TOKEN
Accept: application/json
```

**Response المتوقع (200):**
```json
{
    "current_page": 1,
    "data": [
        {
            "id": 1,
            "farmer_id": 2,
            "consultant_id": 3,
            "type": "agricultural",
            "status": "assigned",
            "details": {
                "crop_type": "طماطم",
                "land_area": 5,
                "location": "مزرعة الخير - صنعاء",
                "description": "أريد فحص جودة المحصول قبل البيع"
            },
            "notes": "يرجى الزيارة خلال 3 أيام",
            "report": null,
            "farmer": {
                "id": 2,
                "name": "المزارع أحمد",
                "phone": "777123456",
                "city": "صنعاء"
            },
            "created_at": "2025-12-20T07:00:00.000000Z"
        }
    ],
    "per_page": 10,
    "total": 1
}
```

✅ **الاستشاري يرى الطلب ومعلومات المزارع!**

---

## 🎬 **الخطوة 5: الاستشاري يزور المزرعة ويفحص المنتج**

**هذه خطوة واقعية - الاستشاري يذهب للمزرعة ويفحص المحصول**

---

## 🎬 **الخطوة 6: الاستشاري يرسل التقرير**

### **في Postman:**

```
POST http://localhost:8000/api/consultation-requests/1/submit-report
```

**Headers:**
```
Authorization: Bearer CONSULTANT_TOKEN
Content-Type: application/json
Accept: application/json
```

**Body (JSON):**
```json
{
    "report": "تقرير فحص محصول الطماطم\n\nتاريخ الزيارة: 2025-12-20\nالموقع: مزرعة الخير - صنعاء\n\n📊 نتائج الفحص:\n\n1. جودة المحصول: ممتازة (Grade A)\n2. نسبة النضج: 95%\n3. الحجم: متوسط إلى كبير\n4. اللون: أحمر زاهي\n5. الخلو من الآفات: ✅ نعم\n6. الخلو من الأمراض: ✅ نعم\n\n💡 التوصيات:\n\n✅ المحصول جاهز للبيع فوراً\n✅ السعر المقترح: 45-50 ريال/كيلو\n✅ يفضل البيع خلال 5-7 أيام للحصول على أفضل سعر\n✅ التخزين: في مكان بارد وجاف\n✅ التعبئة: في صناديق خشبية مع ورق تغليف\n\n📈 توقعات السوق:\nالطلب على الطماطم عالي حالياً\nالسوق المحلي يحتاج هذا النوع\n\n✍️ الخلاصة:\nمحصول ممتاز ومناسب للبيع المباشر. أنصح بالبيع في سوق الجملة المركزي.\n\nالاستشاري: محمد علي\nالتوقيع: _________",
    "status": "completed"
}
```

**Response المتوقع (200):**
```json
{
    "message": "Report submitted successfully",
    "data": {
        "id": 1,
        "farmer_id": 2,
        "consultant_id": 3,
        "type": "agricultural",
        "status": "completed",
        "report": "تقرير فحص محصول الطماطم...",
        "farmer": {
            "id": 2,
            "name": "المزارع أحمد"
        },
        "consultant": {
            "id": 3,
            "name": "الاستشاري محمد"
        }
    }
}
```

✅ **تم إرسال التقرير وإشعار تلقائي للمزارع!**

---

## 🎬 **الخطوة 7: التحقق من إشعار المزارع**

### **في Postman:**

```
GET http://localhost:8000/api/notifications
```

**Headers:**
```
Authorization: Bearer FARMER_TOKEN
Accept: application/json
```

**Response المتوقع (200):**
```json
{
    "data": [
        {
            "id": 2,
            "type": "consultation_report_submitted",
            "title": "تم إرسال تقرير الاستشارة",
            "body": "تم إرسال تقرير الاستشارة من قبل الاستشاري",
            "is_read": false,
            "data": {
                "consultation_id": 1,
                "consultant_id": 3
            },
            "created_at": "2025-12-20T07:30:00.000000Z"
        }
    ]
}
```

✅ **المزارع استلم الإشعار!**

---

## 🎬 **الخطوة 8: المزارع يعرض التقرير**

### **في Postman:**

```
GET http://localhost:8000/api/consultation-requests/my-consultations
```

**Headers:**
```
Authorization: Bearer FARMER_TOKEN
Accept: application/json
```

**Response المتوقع (200):**
```json
{
    "current_page": 1,
    "data": [
        {
            "id": 1,
            "farmer_id": 2,
            "consultant_id": 3,
            "type": "agricultural",
            "status": "completed",
            "details": {
                "crop_type": "طماطم",
                "land_area": 5
            },
            "report": "تقرير فحص محصول الطماطم\n\nتاريخ الزيارة: 2025-12-20...",
            "consultant": {
                "id": 3,
                "name": "الاستشاري محمد",
                "phone": "777888999"
            },
            "created_at": "2025-12-20T07:00:00.000000Z"
        }
    ]
}
```

✅ **المزارع يرى التقرير الكامل!**

---

## 📱 **كيف يظهر في التطبيق:**

### **شاشة المزارع - استشاراتي:**

```
┌─────────────────────────────────┐
│  📋 استشاراتي                   │
├─────────────────────────────────┤
│                                 │
│  ✅ استشارة زراعية - طماطم      │
│  📅 2025-12-20                  │
│  👤 الاستشاري: محمد             │
│  📊 الحالة: مكتمل               │
│                                 │
│  [زر: عرض التقرير الكامل]       │
│                                 │
└─────────────────────────────────┘
```

### **شاشة التقرير:**

```
┌─────────────────────────────────┐
│  📄 تقرير الاستشارة             │
├─────────────────────────────────┤
│                                 │
│  المحصول: طماطم                 │
│  المساحة: 5 هكتار               │
│  الاستشاري: محمد علي            │
│  التاريخ: 2025-12-20            │
│                                 │
│  ─────────────────────────       │
│                                 │
│  📊 نتائج الفحص:                │
│                                 │
│  ✅ جودة المحصول: ممتازة        │
│  ✅ نسبة النضج: 95%             │
│  ✅ خالي من الآفات              │
│                                 │
│  💡 التوصيات:                   │
│                                 │
│  • البيع خلال 5-7 أيام          │
│  • السعر المقترح: 45-50 ريال    │
│  • التخزين في مكان بارد         │
│                                 │
│  [التقرير الكامل...]            │
│                                 │
│  ─────────────────────────       │
│                                 │
│  [زر: طباعة]  [زر: مشاركة]     │
│                                 │
└─────────────────────────────────┘
```

---

## 🔑 **الحصول على Tokens للاختبار:**

### **1. تسجيل دخول المزارع:**
```
POST http://localhost:8000/api/login
Body:
{
    "email": "farmer@test.com",
    "password": "password123"
}
```

### **2. تسجيل دخول الاستشاري:**
```
POST http://localhost:8000/api/login
Body:
{
    "email": "consultant@test.com",
    "password": "password123"
}
```

### **3. تسجيل دخول Admin:**
```
POST http://localhost:8000/api/login
Body:
{
    "email": "admin@test.com",
    "password": "password123"
}
```

---

## ✅ **Checklist الاختبار:**

```
□ المزارع يطلب استشارة ✅
□ الطلب يظهر بحالة "pending" ✅
□ Admin يعين استشاري ✅
□ الاستشاري يستلم إشعار ✅
□ الاستشاري يعرض الطلب ✅
□ الاستشاري يرسل التقرير ✅
□ المزارع يستلم إشعار ✅
□ المزارع يعرض التقرير ✅
□ التقرير يحتوي على كل البيانات ✅
```

---

## 🐛 **إذا واجهت مشاكل:**

### **المشكلة: Unauthenticated**
**الحل:** تأكد من إرسال Token صحيح في الـ Headers

### **المشكلة: Unauthorized**
**الحل:** تأكد من أن المستخدم لديه الـ role الصحيح

### **المشكلة: Consultant not found**
**الحل:** تأكد من وجود مستخدم بـ role = "consultant"

---

*آخر تحديث: 2025-12-20*

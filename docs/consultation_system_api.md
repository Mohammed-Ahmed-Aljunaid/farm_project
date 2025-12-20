# 📋 نظام الاستشارات - API Documentation

> **للمطور:** وثيقة شاملة لنظام الاستشارات بين المزارع والاستشاري

**Base URL:** `http://your-domain.com/api`

---

## 🔄 **Flow عملية الاستشارة الكاملة**

```
1. المزارع يطلب استشارة
   POST /api/consultation-requests
   ↓
2. status = "pending" (قيد الانتظار)
   ↓
3. Admin يعين استشاري
   PUT /api/consultation-requests/{id}
   ↓
4. status = "assigned" (تم التعيين)
   ↓
5. الاستشاري يستلم الطلب
   GET /api/consultation-requests/assigned-to-me
   ↓
6. الاستشاري يقوم بالزيارة ويكتب التقرير
   POST /api/consultation-requests/{id}/submit-report
   ↓
7. status = "completed" (مكتمل)
   ↓
8. المزارع يستلم التقرير
   GET /api/consultation-requests/my-consultations
```

---

## 👨‍🌾 **للمزارع (Farmer)**

### **1. طلب استشارة جديدة**

```
POST /api/consultation-requests
Headers: Authorization: Bearer TOKEN
Role: farmer
```

**Body:**
```json
{
    "type": "agricultural",
    "details": {
        "crop_type": "طماطم",
        "land_area": 5,
        "description": "أريد فحص جودة المحصول قبل البيع"
    },
    "notes": "ملاحظات إضافية"
}
```

**Response (201):**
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
            "description": "أريد فحص جودة المحصول قبل البيع"
        },
        "notes": "ملاحظات إضافية",
        "report": null,
        "created_at": "2025-12-20T06:00:00.000000Z"
    }
}
```

---

### **2. عرض استشارات المزارع**

```
GET /api/consultation-requests/my-consultations
Headers: Authorization: Bearer TOKEN
Role: farmer
```

**Response (200):**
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
            "report": "بعد الفحص الميداني، وجدت أن المحصول بجودة ممتازة. الطماطم ناضجة ومناسبة للبيع. أنصح بالبيع خلال أسبوع للحصول على أفضل سعر.",
            "notes": "ملاحظات إضافية",
            "consultant": {
                "id": 3,
                "name": "الاستشاري محمد",
                "phone": "777888999"
            },
            "created_at": "2025-12-20T06:00:00.000000Z"
        },
        {
            "id": 2,
            "farmer_id": 2,
            "consultant_id": 3,
            "type": "service",
            "status": "assigned",
            "details": {
                "service_type": "تحليل التربة"
            },
            "report": null,
            "consultant": {
                "id": 3,
                "name": "الاستشاري محمد"
            },
            "created_at": "2025-12-19T10:00:00.000000Z"
        }
    ],
    "per_page": 10,
    "total": 2
}
```

**⭐ حالات الاستشارة (status):**
- `pending` - ⏳ قيد الانتظار (لم يتم تعيين استشاري بعد)
- `assigned` - 👤 تم التعيين (استشاري مكلف بالطلب)
- `completed` - ✅ مكتمل (تم إرسال التقرير)
- `rejected` - ❌ مرفوض

---

### **3. عرض تفاصيل استشارة واحدة**

```
GET /api/consultation-requests/{id}
Headers: Authorization: Bearer TOKEN
```

**Response (200):**
```json
{
    "id": 1,
    "farmer_id": 2,
    "consultant_id": 3,
    "type": "agricultural",
    "status": "completed",
    "report": "بعد الفحص الميداني...",
    "farmer": {
        "id": 2,
        "name": "المزارع أحمد"
    },
    "consultant": {
        "id": 3,
        "name": "الاستشاري محمد"
    }
}
```

---

## 👨‍💼 **للاستشاري (Consultant)**

### **1. عرض الاستشارات المكلف بها**

```
GET /api/consultation-requests/assigned-to-me
Headers: Authorization: Bearer TOKEN
Role: consultant
```

**Response (200):**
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
                "description": "أريد فحص جودة المحصول"
            },
            "report": null,
            "farmer": {
                "id": 2,
                "name": "المزارع أحمد",
                "phone": "777123456",
                "city": "صنعاء"
            },
            "created_at": "2025-12-20T06:00:00.000000Z"
        }
    ],
    "per_page": 10,
    "total": 5
}
```

---

### **2. إرسال التقرير**

```
POST /api/consultation-requests/{id}/submit-report
Headers: Authorization: Bearer TOKEN
Role: consultant
```

**Body:**
```json
{
    "report": "بعد الفحص الميداني للمحصول، وجدت التالي:\n\n1. جودة المحصول: ممتازة\n2. نسبة النضج: 95%\n3. التوصيات:\n   - البيع خلال أسبوع\n   - السعر المقترح: 50 ريال/كيلو\n   - التخزين في مكان بارد\n\nالمحصول جاهز للبيع ومناسب للسوق.",
    "status": "completed"
}
```

**Response (200):**
```json
{
    "message": "Report submitted successfully",
    "data": {
        "id": 1,
        "farmer_id": 2,
        "consultant_id": 3,
        "type": "agricultural",
        "status": "completed",
        "report": "بعد الفحص الميداني للمحصول...",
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

**⚠️ ملاحظة:** عند إرسال التقرير، يتم إرسال إشعار تلقائي للمزارع

---

## 👨‍💼 **للمسؤول (Admin)**

### **1. عرض جميع الاستشارات**

```
GET /api/consultation-requests
Headers: Authorization: Bearer TOKEN
Role: admin
```

**Query Parameters:**
- `status` - pending, assigned, completed, rejected
- `type` - service, agricultural
- `farmer_id` - معرف المزارع
- `consultant_id` - معرف الاستشاري

---

### **2. تعيين استشاري لطلب**

```
PUT /api/consultation-requests/{id}
Headers: Authorization: Bearer TOKEN
Role: admin
```

**Body:**
```json
{
    "consultant_id": 3,
    "status": "assigned"
}
```

**Response (200):**
```json
{
    "message": "Updated successfully",
    "data": {
        "id": 1,
        "consultant_id": 3,
        "status": "assigned"
    }
}
```

---

## 🔔 **الإشعارات**

### **عند إرسال التقرير:**

المزارع يستلم إشعار:
```json
{
    "type": "consultation_report_submitted",
    "title": "تم إرسال تقرير الاستشارة",
    "body": "تم إرسال تقرير الاستشارة من قبل الاستشاري",
    "data": {
        "consultation_id": 1,
        "consultant_id": 3
    }
}
```

---

## 📱 **UI Suggestions للتطبيق**

### **شاشة المزارع - استشاراتي:**

```
┌─────────────────────────────────┐
│  📋 استشاراتي                   │
├─────────────────────────────────┤
│                                 │
│  ✅ استشارة زراعية - طماطم      │
│  الاستشاري: محمد                │
│  الحالة: مكتمل                  │
│  [زر: عرض التقرير]              │
│  ─────────────────────────       │
│                                 │
│  👤 استشارة خدمية - تحليل تربة  │
│  الاستشاري: محمد                │
│  الحالة: تم التعيين             │
│  ⏳ في انتظار التقرير           │
│  ─────────────────────────       │
│                                 │
│  ⏳ استشارة زراعية - خيار       │
│  الاستشاري: لم يتم التعيين      │
│  الحالة: قيد الانتظار           │
│  ─────────────────────────       │
│                                 │
└─────────────────────────────────┘
```

### **شاشة عرض التقرير:**

```
┌─────────────────────────────────┐
│  📄 تقرير الاستشارة             │
├─────────────────────────────────┤
│                                 │
│  المحصول: طماطم                 │
│  الاستشاري: محمد                │
│  التاريخ: 2025-12-20            │
│                                 │
│  ─────────────────────────       │
│                                 │
│  📝 التقرير:                    │
│                                 │
│  بعد الفحص الميداني للمحصول،   │
│  وجدت التالي:                   │
│                                 │
│  1. جودة المحصول: ممتازة        │
│  2. نسبة النضج: 95%             │
│  3. التوصيات:                   │
│     - البيع خلال أسبوع          │
│     - السعر المقترح: 50 ريال    │
│     - التخزين في مكان بارد      │
│                                 │
│  المحصول جاهز للبيع ومناسب      │
│  للسوق.                         │
│                                 │
│  ─────────────────────────       │
│                                 │
│  [زر: طباعة التقرير]            │
│  [زر: مشاركة]                   │
│                                 │
└─────────────────────────────────┘
```

---

## 📋 **ملخص الـ Endpoints**

### **للمزارع:**

| الوظيفة | Endpoint | Method |
|---------|----------|--------|
| طلب استشارة | `/api/consultation-requests` | POST |
| عرض استشاراتي | `/api/consultation-requests/my-consultations` | GET |
| تفاصيل استشارة | `/api/consultation-requests/{id}` | GET |

### **للاستشاري:**

| الوظيفة | Endpoint | Method |
|---------|----------|--------|
| استشاراتي المكلف بها | `/api/consultation-requests/assigned-to-me` | GET |
| إرسال تقرير | `/api/consultation-requests/{id}/submit-report` | POST |

### **للمسؤول:**

| الوظيفة | Endpoint | Method |
|---------|----------|--------|
| عرض جميع الاستشارات | `/api/consultation-requests` | GET |
| تعيين استشاري | `/api/consultation-requests/{id}` | PUT |

---

## ⚠️ **ملاحظات مهمة:**

1. ✅ **التقرير يُرسل مرة واحدة فقط** - لا يمكن تعديله بعد الإرسال
2. ✅ **الاستشاري يجب أن يكون مُعيّن** - لا يمكن إرسال تقرير إلا إذا كان مكلف بالطلب
3. ✅ **المزارع يستلم إشعار تلقائي** - عند إرسال التقرير
4. ✅ **حقل `report` يحتوي على التقرير الكامل** - نص طويل

---

## 🔍 **أمثلة على الاستخدام**

### **مثال 1: المزارع يطلب استشارة**

```javascript
// في التطبيق
const requestConsultation = async () => {
  const response = await fetch(`${baseUrl}/api/consultation-requests`, {
    method: 'POST',
    headers: {
      'Authorization': `Bearer ${token}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      type: 'agricultural',
      details: {
        crop_type: 'طماطم',
        land_area: 5,
        description: 'أريد فحص جودة المحصول'
      },
      notes: 'ملاحظات إضافية'
    })
  });
  
  const data = await response.json();
  console.log(data.message); // "Consultation requested successfully"
};
```

### **مثال 2: المزارع يعرض استشاراته**

```javascript
const getMyConsultations = async () => {
  const response = await fetch(`${baseUrl}/api/consultation-requests/my-consultations`, {
    headers: {
      'Authorization': `Bearer ${token}`,
    }
  });
  
  const data = await response.json();
  
  data.data.forEach(consultation => {
    console.log(`الحالة: ${consultation.status}`);
    if (consultation.report) {
      console.log(`التقرير: ${consultation.report}`);
    }
  });
};
```

### **مثال 3: الاستشاري يرسل تقرير**

```javascript
const submitReport = async (consultationId, reportText) => {
  const response = await fetch(`${baseUrl}/api/consultation-requests/${consultationId}/submit-report`, {
    method: 'POST',
    headers: {
      'Authorization': `Bearer ${token}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      report: reportText,
      status: 'completed'
    })
  });
  
  const data = await response.json();
  console.log(data.message); // "Report submitted successfully"
};
```

---

*آخر تحديث: 2025-12-20*

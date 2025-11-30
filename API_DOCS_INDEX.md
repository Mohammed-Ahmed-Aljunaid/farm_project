# 📚 فهرس Documentation الـ API

## 🎯 نظرة عامة

هذا المجلد يحتوي على جميع الوثائق اللازمة لتطوير تطبيق الهاتف (Flutter) المتصل بـ API المشروع.

---

## 📁 الملفات المتاحة

### 1. 📖 **API_DOCUMENTATION_MOBILE_APP.md**
**الوثيقة الرئيسية - Documentation شاملة**

**الحجم:** ~50 صفحة  
**اللغة:** العربية  
**المستوى:** مبتدئ → متقدم

**يحتوي على:**
- ✅ شرح تفصيلي لكل endpoint (58 endpoint)
- ✅ أمثلة Request/Response كاملة
- ✅ معالجة الأخطاء وال status codes
- ✅ أمثلة كود Flutter جاهزة
- ✅ Models و Services
- ✅ أمثلة Widgets

**استخدمه:**
- عند البدء بالمشروع
- عند تطوير feature جديد
- عند مواجهة مشكلة في API
- للتعلم والمرجعية

**الأقسام الرئيسية:**
1. المصادقة (Authentication) - 6 endpoints
2. المستخدمون (Users) - 6 endpoints
3. المزارعون (Farmers) - 6 endpoints
4. المزارع (Farms) - 8 endpoints
5. المحاصيل (Harvests) - 5 endpoints
6. طلبات التقييم (Evaluation Requests) - 6 endpoints
7. تقارير الاستشاريين (Consultant Reports) - 5 endpoints
8. المزادات (Auctions) - 7 endpoints
9. الخدمات اللوجستية (Logistics) - 8 endpoints
10. لوحة التحكم (Dashboard) - 1 endpoint

---

### 2. 📋 **api_endpoints.json**
**قائمة سريعة - JSON Format**

**الحجم:** ~500 سطر  
**التنسيق:** JSON  
**المستوى:** مرجع سريع

**يحتوي على:**
- ✅ جميع الـ endpoints في ملف واحد
- ✅ معلومات مختصرة (Method, Path, Parameters)
- ✅ Auth requirements
- ✅ Role requirements
- ✅ سهل القراءة من الكود

**استخدمه:**
- كمرجع سريع
- لتحليل الـ API programmatically
- لبناء API client تلقائي

**الهيكل:**
```json
{
  "base_url": "...",
  "endpoints": {
    "auth": {...},
    "users": {...},
    "farmers": {...}
  }
}
```

---

### 3. 🧪 **POSTMAN_COLLECTION.json**
**مجموعة Postman - للاختبار**

**الحجم:** ~300 سطر  
**التنسيق:** Postman Collection v2.1  
**المستوى:** للمختبرين والمطورين

**يحتوي على:**
- ✅ 40+ request جاهز للاختبار
- ✅ أمثلة Request Body
- ✅ متغيرات (base_url, auth_token)
- ✅ مجموعات منظمة حسب الموديول

**استخدمه:**
- قبل البدء بالكود
- لاختبار الـ endpoints
- لفهم كيفية عمل الـ API
- لإيجاد الأخطاء

**كيفية الاستخدام:**
1. افتح Postman
2. File → Import
3. اختر POSTMAN_COLLECTION.json
4. اضبط base_url
5. اختبر Login وخذ التوكن
6. ابدأ الاختبار

---

### 4. 📱 **API_USAGE_GUIDE.md**
**دليل الاستخدام - للمبتدئين**

**الحجم:** ~30 صفحة  
**اللغة:** العربية  
**المستوى:** مبتدئ

**يحتوي على:**
- ✅ كيفية البدء خطوة بخطوة
- ✅ أمثلة بسيطة وواضحة
- ✅ نصائح Flutter
- ✅ معالجة الأخطاء
- ✅ Pagination
- ✅ Authentication

**استخدمه:**
- إذا كنت جديد على Flutter
- إذا كنت جديد على REST APIs
- للحصول على أمثلة سريعة
- للتعلم التدريجي

**الأقسام:**
1. كيفية البدء
2. أمثلة سريعة
3. Authentication
4. معالجة الأخطاء
5. Pagination
6. نصائح Flutter

---

### 5. 📝 **API_DOCS_INDEX.md** (هذا الملف)
**الفهرس - نقطة البداية**

**يحتوي على:**
- ✅ نظرة عامة على جميع الملفات
- ✅ كيفية البدء حسب دورك
- ✅ روابط سريعة
- ✅ إحصائيات الـ API

---

## 🎯 من أين أبدأ؟

### إذا كنت **مطور Flutter**:

**البدء السريع (15 دقيقة):**
1. اقرأ: `API_USAGE_GUIDE.md` - القسم "كيفية البدء"
2. انسخ: ApiService class من `API_DOCUMENTATION_MOBILE_APP.md`
3. جرب: Login في Postman
4. نفّذ: Login في Flutter
5. ابدأ: بناء التطبيق!

**البدء المتقدم (1 ساعة):**
1. اقرأ: `API_DOCUMENTATION_MOBILE_APP.md` كاملة
2. اختبر: جميع الـ endpoints في Postman
3. انسخ: جميع Services و Models
4. نفّذ: Authentication كاملة
5. ابدأ: بناء Features

---

### إذا كنت **مختبر (QA)**:

**خطوات الاختبار:**
1. استورد: `POSTMAN_COLLECTION.json` في Postman
2. اضبط: base_url و auth_token
3. اختبر: Login
4. اختبر: جميع الـ endpoints
5. وثّق: الأخطاء والملاحظات

**مرجع:**
- `API_DOCUMENTATION_MOBILE_APP.md` - لفهم الـ expected responses
- `api_endpoints.json` - قائمة سريعة

---

### إذا كنت **مدير المشروع**:

**للمراجعة:**
1. اقرأ: هذا الملف (API_DOCS_INDEX.md)
2. راجع: قسم "إحصائيات الـ API" أدناه
3. تحقق: من اكتمال الوثائق

**للتخطيط:**
- استخدم: `api_endpoints.json` لتقدير الوقت
- راجع: الـ roles و permissions

---

## 📊 إحصائيات الـ API

### عدد الـ Endpoints:
- **المجموع:** 58 endpoint
- **Public (بدون auth):** 4 endpoints
- **Protected (يحتاج auth):** 54 endpoints
- **Admin only:** 8 endpoints
- **Consultant only:** 2 endpoints

### التوزيع حسب الموديول:
```
Authentication:          6 endpoints (10%)
Users:                   6 endpoints (10%)
Farmers:                 6 endpoints (10%)
Farms:                   8 endpoints (14%)
Harvests:                5 endpoints (9%)
Evaluation Requests:     6 endpoints (10%)
Consultant Reports:      5 endpoints (9%)
Auctions:                7 endpoints (12%)
Logistics:               8 endpoints (14%)
Dashboard:               1 endpoint  (2%)
```

### HTTP Methods:
```
GET:     28 endpoints (48%)
POST:    18 endpoints (31%)
PUT:      7 endpoints (12%)
DELETE:   5 endpoints (9%)
```

### Response Formats:
```
JSON:                   100%
Pagination:             9 endpoints (قوائم)
Single Object:          28 endpoints
Statistics:             3 endpoints
Status Update:          4 endpoints
```

---

## 🔐 Authentication

### نظام المصادقة:
- **النوع:** Bearer Token (Laravel Sanctum)
- **Header:** `Authorization: Bearer {token}`
- **Expiry:** حسب إعدادات Laravel
- **Refresh:** يجب Login مرة أخرى

### Roles و Permissions:
```
admin       → صلاحيات كاملة
farmer      → إدارة مزارعه ومحاصيله
consultant  → كتابة التقارير
user        → المشاركة في المزادات
```

---

## 📡 Base URL

### Development:
```
http://localhost:8000/api
```

### Production:
```
https://your-domain.com/api
```

**تغيير Base URL:**
- في Postman: Variables → base_url
- في Flutter: ApiService.baseUrl

---

## 🔄 Updates و Changelog

### الإصدار الحالي: **v1.0**
**تاريخ:** February 2024

**ما الجديد:**
- ✅ Documentation شاملة باللغة العربية
- ✅ 58 endpoint موثق بالكامل
- ✅ أمثلة Flutter جاهزة
- ✅ Postman Collection
- ✅ JSON endpoints list

**التحديثات القادمة:**
- [ ] WebSocket endpoints
- [ ] File upload endpoints
- [ ] Notification endpoints
- [ ] Payment endpoints

---

## 📞 الدعم و المساعدة

### الأسئلة الشائعة:

**س: كيف أحصل على التوكن؟**  
ج: استخدم `/api/login` مع email و password

**س: التوكن expired، ماذا أفعل؟**  
ج: اعمل Login مرة أخرى

**س: كيف أختبر الـ API؟**  
ج: استخدم Postman Collection المرفق

**س: أين أجد أمثلة Flutter؟**  
ج: في `API_DOCUMENTATION_MOBILE_APP.md` - قسم "أمثلة Flutter"

**س: الـ endpoint يرجع 401، ما السبب؟**  
ج: تحقق من التوكن في Header

**س: الـ endpoint يرجع 422، ما السبب؟**  
ج: خطأ في البيانات المدخلة، راجع errors في Response

---

## 🛠️ Tools موصى بها

### للتطوير:
- **Flutter:** 3.0 أو أحدث
- **Dart:** 2.17 أو أحدث
- **HTTP Client:** dio أو http
- **State Management:** Provider أو Riverpod
- **Storage:** shared_preferences

### للاختبار:
- **Postman:** لاختبار API
- **Flutter DevTools:** للـ debugging
- **Charles Proxy:** لمراقبة الـ requests

---

## 📚 موارد إضافية

### دروس Flutter:
- [Flutter Official Docs](https://flutter.dev/docs)
- [HTTP Requests in Flutter](https://flutter.dev/docs/cookbook/networking/fetch-data)
- [State Management](https://flutter.dev/docs/development/data-and-backend/state-mgmt)

### دروس REST APIs:
- [RESTful API Tutorial](https://restfulapi.net/)
- [HTTP Status Codes](https://httpstatuses.com/)
- [JSON.org](https://www.json.org/)

---

## ✅ Checklist قبل البدء

### للمطور:
- [ ] قرأت API_USAGE_GUIDE.md
- [ ] فهمت نظام Authentication
- [ ] جربت Login في Postman
- [ ] نسخت ApiService class
- [ ] أعددت Flutter project
- [ ] أضفت dependencies (dio, shared_preferences)

### للمختبر:
- [ ] استوردت Postman Collection
- [ ] اختبرت Login
- [ ] اختبرت 5 endpoints على الأقل
- [ ] وثقت الأخطاء إن وجدت

---

## 🎉 ابدأ الآن!

**كل شيء جاهز! اختر الملف المناسب وابدأ التطوير! 🚀**

**حظاً موفقاً! 💪**

---

**آخر تحديث:** February 2024  
**الإصدار:** 1.0  
**المطور:** Farmer Project Team

# 🧪 Postman - خطوة بخطوة (حل مشكلة HTML)

## ❌ **المشكلة:**
تحصل على HTML بدلاً من JSON؟

## ✅ **الحل:**

---

## 📋 **الخطوات الصحيحة:**

### الخطوة 1: افتح Postman
```
أنشئ New Request
```

---

### الخطوة 2: اختر Method
```
في القائمة المنسدلة اختر: POST
(ليس GET!)

[POST ▼]  [                                    ]
```

---

### الخطوة 3: اكتب URL
```
انسخ والصق بالضبط:

http://localhost:8000/api/login
```

---

### الخطوة 4: أضف Headers
```
1. انقر على تبويب "Headers"
2. أضف هذين الـ Headers:

┌─────────────────┬──────────────────────┬────┐
│ Key             │ Value                │ ✓  │
├─────────────────┼──────────────────────┼────┤
│ Content-Type    │ application/json     │ ✓  │
│ Accept          │ application/json     │ ✓  │
└─────────────────┴──────────────────────┴────┘

⚠️ مهم جداً: تأكد من تفعيل الـ checkboxes (✓)
```

---

### الخطوة 5: أضف Body
```
1. انقر على تبويب "Body"
2. اختر "raw"
3. من القائمة المنسدلة اختر "JSON" (ليس Text!)
4. اكتب أو الصق:

{
  "email": "admin@example.com",
  "password": "password"
}
```

---

### الخطوة 6: اضغط Send
```
[Send] ← اضغط هنا
```

---

## ✅ **النتيجة الصحيحة:**

### يجب أن ترى:
```
Status: 200 OK

Body:
{
  "success": true,
  "message": "تم تسجيل الدخول بنجاح",
  "token": "1|abcdefghijklmnop...",
  "user": {
    "id": 1,
    "name": "Admin User",
    "email": "admin@example.com",
    "role": "admin"
  }
}
```

---

## ❌ **النتيجة الخاطئة (مشكلتك الحالية):**

```
<!DOCTYPE html>
<html>
...
```

### السبب:
- ❌ لم تضع Header: Accept: application/json
- ❌ أو استخدمت GET بدلاً من POST
- ❌ أو لم تختر raw → JSON في Body

---

## 🔍 **Checklist:**

قبل الضغط على Send، تأكد من:

- [ ] Method = POST (ليس GET)
- [ ] URL = http://localhost:8000/api/login
- [ ] Headers → Content-Type = application/json ✓
- [ ] Headers → Accept = application/json ✓
- [ ] Body → raw ✓
- [ ] Body → JSON (من القائمة) ✓
- [ ] Body → يحتوي على email و password ✓

---

## 📸 **مثال مصور:**

```
┌───────────────────────────────────────────────────────────┐
│ Postman                                              ☰ × │
├───────────────────────────────────────────────────────────┤
│                                                           │
│  [POST ▼] http://localhost:8000/api/login    [Send]      │
│                                                           │
│  Params  Authorization  Headers  Body  Pre-req  Tests    │
│  ───────────────────────────────────────────────────────  │
│                                                           │
│  Headers                                                  │
│  ┌──────────────────┬─────────────────────────┬────┐     │
│  │ Key              │ Value                   │ ✓  │     │
│  ├──────────────────┼─────────────────────────┼────┤     │
│  │ Content-Type     │ application/json        │ ✓  │     │
│  │ Accept           │ application/json        │ ✓  │     │
│  └──────────────────┴─────────────────────────┴────┘     │
│                                                           │
│  Body                                                     │
│  ○ none  ○ form-data  ○ x-www-form  ● raw  ○ binary      │
│                                       [JSON ▼]            │
│  ┌────────────────────────────────────────────────┐      │
│  │ {                                              │      │
│  │   "email": "admin@example.com",                │      │
│  │   "password": "password"                       │      │
│  │ }                                              │      │
│  └────────────────────────────────────────────────┘      │
│                                                           │
│  [Send] ←────────── اضغط هنا                             │
│                                                           │
└───────────────────────────────────────────────────────────┘

Response:
┌───────────────────────────────────────────────────────────┐
│ Status: 200 OK                              Time: 520ms   │
├───────────────────────────────────────────────────────────┤
│ Body  Cookies  Headers  Test Results                     │
│ ──────────────────────────────────────────────────────    │
│                                                           │
│ {                                                         │
│   "success": true,                                        │
│   "message": "تم تسجيل الدخول بنجاح",                     │
│   "token": "1|abcdefghijklmnop...",                       │
│   "user": {                                               │
│     "id": 1,                                              │
│     "name": "Admin User",                                 │
│     "email": "admin@example.com",                         │
│     "role": "admin"                                       │
│   }                                                       │
│ }                                                         │
│                                                           │
└───────────────────────────────────────────────────────────┘
```

---

## 💡 **نصيحة:**

احفظ هذا الـ Request في Postman:
```
1. بعد ما تعمل Setup صح
2. اضغط Save
3. سمّيه: "Login - Admin"
4. احفظه في Collection جديد: "Farmer API"
```

---

## 🆘 **لو ما زال يعطيك HTML:**

### تحقق من:

1. **الـ URL صحيح؟**
   ```
   ✅ http://localhost:8000/api/login
   ❌ http://localhost:8000/login (بدون /api)
   ```

2. **Method صح؟**
   ```
   ✅ POST
   ❌ GET
   ```

3. **Headers موجودة؟**
   ```
   ✅ Accept: application/json
   ```

4. **السيرفر شغال؟**
   ```
   في Terminal شوف:
   INFO  Server running on [http://127.0.0.1:8000]
   ```

---

## ✅ **إذا اتبعت الخطوات بالضبط:**

**🎉 يجب أن تحصل على JSON Response!**

جرب مرة أخرى بهذه الخطوات! 🚀

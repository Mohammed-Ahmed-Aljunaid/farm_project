# 📱 ملف إرسال لمطور Flutter - جاهز للإرسال

## 👋 أهلاً مطور Flutter!

هذا الملف يحتوي على جميع المعلومات التي تحتاجها للبدء بتطوير التطبيق.

---

## 🎯 معلومات أساسية

### Base URL:
```
Development: http://localhost:8000/api
Production: https://your-domain.com/api
```

### Test Account:
```
Email: admin@example.com
Password: password
Role: admin
```

### عدد الـ Endpoints:
```
58 endpoint جاهز للاستخدام
```

---

## 📁 الملفات المرفقة

### 1. **COMPLETE_API_ENDPOINTS_FOR_FLUTTER.md** ⭐ الأهم
```
هذا هو الملف الرئيسي!

يحتوي على:
✅ جميع الـ 58 endpoint
✅ Request examples لكل endpoint
✅ Response examples لكل endpoint
✅ جميع Parameters
✅ Error codes

اقرأه أولاً!
```

### 2. **POSTMAN_COLLECTION.json**
```
مجموعة Postman للاختبار

كيفية الاستخدام:
1. افتح Postman
2. File → Import
3. اختر هذا الملف
4. اختبر الـ endpoints
```

### 3. **api_endpoints.json**
```
قائمة JSON بجميع الـ endpoints

استخدمه إذا تريد:
• قراءة الـ endpoints programmatically
• مرجع سريع
```

---

## 🚀 كيف تبدأ؟

### الخطوة 1: اقرأ Documentation
```
افتح: COMPLETE_API_ENDPOINTS_FOR_FLUTTER.md
اقرأ: كل شيء!
```

### الخطوة 2: اختبر في Postman
```
1. استورد: POSTMAN_COLLECTION.json
2. اختبر: Login endpoint
3. احفظ: التوكن
4. اختبر: باقي الـ endpoints
```

### الخطوة 3: ابدأ Flutter
```
1. أنشئ: ApiService class
2. نفذ: Authentication
3. اختبر: Login
4. ابدأ: باقي Features
```

---

## 📊 قائمة الـ Endpoints (58)

### 🔐 Authentication (6)
```
1. POST /api/login
2. POST /api/register
3. GET /api/user
4. POST /api/logout
5. POST /api/forgot-password
6. POST /api/reset-password
```

### 👥 Users (6)
```
7. GET /api/users
8. GET /api/users/{id}
9. POST /api/users
10. PUT /api/users/{id}
11. DELETE /api/users/{id}
12. POST /api/users/{id}/toggle-status
```

### 🌾 Farmers (6)
```
13. GET /api/farmers
14. GET /api/farmers/{id}
15. POST /api/farmers
16. PUT /api/farmers/{id}
17. DELETE /api/farmers/{id}
18. GET /api/farmers/{id}/farms
```

### 🏞️ Farms (8)
```
19. GET /api/farms
20. GET /api/farms/{id}
21. POST /api/farms
22. PUT /api/farms/{id}
23. DELETE /api/farms/{id}
24. POST /api/farms/{id}/toggle-status
25. GET /api/farms/{id}/harvests
26. GET /api/farms/{id}/eval-requests
```

### 🌾 Harvests (5)
```
27. GET /api/harvests
28. GET /api/harvests/{id}
29. POST /api/harvests
30. PUT /api/harvests/{id}
31. DELETE /api/harvests/{id}
```

### 📋 Evaluation Requests (6)
```
32. GET /api/eval-requests
33. GET /api/eval-requests/{id}
34. POST /api/eval-requests
35. PUT /api/eval-requests/{id}
36. DELETE /api/eval-requests/{id}
37. POST /api/eval-requests/{id}/update-status
```

### 📄 Consultant Reports (5)
```
38. GET /api/consultant-reports
39. GET /api/consultant-reports/{id}
40. POST /api/consultant-reports
41. PUT /api/consultant-reports/{id}
42. DELETE /api/consultant-reports/{id}
```

### 🏷️ Auctions (7)
```
43. GET /api/auctions
44. GET /api/auctions/{id}
45. POST /api/auctions
46. PUT /api/auctions/{id}
47. DELETE /api/auctions/{id}
48. GET /api/auctions-statistics
49. POST /api/auctions/activate-scheduled
```

### 🚚 Logistics (8)
```
50. GET /api/logistics
51. GET /api/logistics/{id}
52. POST /api/logistics
53. PUT /api/logistics/{id}
54. DELETE /api/logistics/{id}
55. POST /api/logistics/{id}/approve
56. POST /api/logistics/{id}/reject
57. GET /api/logistics-statistics
```

### 📊 Dashboard (1)
```
58. GET /api/dashboard
```

---

## 🔑 Authentication

### كيف يعمل:

```
1. المستخدم يسجل دخول
   ↓
2. API يرجع Token
   ↓
3. احفظ Token في SharedPreferences
   ↓
4. أرسل Token مع كل Request
```

### مثال:

```dart
// 1. Login
final response = await http.post(
  Uri.parse('$baseUrl/login'),
  body: json.encode({
    'email': 'admin@example.com',
    'password': 'password',
  }),
  headers: {'Content-Type': 'application/json'},
);

final token = json.decode(response.body)['token'];

// 2. Save Token
await prefs.setString('token', token);

// 3. Use Token
final response2 = await http.get(
  Uri.parse('$baseUrl/users'),
  headers: {
    'Authorization': 'Bearer $token',
    'Content-Type': 'application/json',
  },
);
```

---

## ❌ معالجة الأخطاء

### Status Codes:

```
200 = OK - نجح
201 = Created - تم الإنشاء
400 = Bad Request - طلب خاطئ
401 = Unauthorized - غير مصرح
403 = Forbidden - ممنوع
404 = Not Found - غير موجود
422 = Validation Error - خطأ في البيانات
500 = Server Error - خطأ في السيرفر
```

### مثال:

```dart
try {
  final response = await http.post(...);
  
  if (response.statusCode == 200) {
    // Success
  } else if (response.statusCode == 401) {
    // Unauthorized - redirect to login
  } else if (response.statusCode == 422) {
    // Validation error - show errors
    final errors = json.decode(response.body)['errors'];
  }
} catch (e) {
  // Network error
}
```

---

## 📱 Flutter Examples

### ApiService Class:

```dart
class ApiService {
  static const baseUrl = 'http://your-domain.com/api';
  static String? authToken;

  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (authToken != null) 'Authorization': 'Bearer $authToken',
  };

  static Future<Map<String, dynamic>> get(String endpoint) async {
    final response = await http.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized');
    } else if (response.statusCode == 422) {
      throw ValidationException(json.decode(response.body)['errors']);
    } else {
      throw Exception('Server Error');
    }
  }
}
```

### Login Example:

```dart
Future<void> login(String email, String password) async {
  try {
    final response = await ApiService.post('/login', {
      'email': email,
      'password': password,
    });

    // Save token
    ApiService.authToken = response['token'];
    await prefs.setString('token', response['token']);

    // Navigate to home
    Navigator.pushReplacementNamed(context, '/home');
  } catch (e) {
    // Show error
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $e')),
    );
  }
}
```

### Get Data Example:

```dart
Future<List<Farm>> getFarms() async {
  try {
    final response = await ApiService.get('/farms');
    
    final List<dynamic> data = response['data'];
    return data.map((json) => Farm.fromJson(json)).toList();
  } catch (e) {
    print('Error: $e');
    return [];
  }
}
```

---

## ✅ Checklist

قبل البدء:
- [ ] قرأت COMPLETE_API_ENDPOINTS_FOR_FLUTTER.md
- [ ] اختبرت Login في Postman
- [ ] حصلت على Token
- [ ] اختبرت endpoint واحد على الأقل
- [ ] فهمت كيف يعمل Authentication

أثناء التطوير:
- [ ] أنشأت ApiService class
- [ ] نفذت Login
- [ ] نفذت Token storage
- [ ] أضفت Error handling
- [ ] اختبرت على الأقل 5 endpoints

---

## 🆘 إذا واجهت مشكلة

### 1. تحقق من Base URL
```
تأكد أنه صحيح في ApiService
```

### 2. تحقق من Token
```
تأكد أنك ترسله في Header
Authorization: Bearer {token}
```

### 3. تحقق من Console
```
اطبع الـ response لترى ماذا يرجع
print(response.body);
```

### 4. اختبر في Postman أولاً
```
إذا لم يعمل في Postman
لن يعمل في Flutter
```

### 5. تواصل مع Backend Developer
```
أنا جاهز للمساعدة!
```

---

## 🎉 مبروك!

**أنت الآن جاهز للبدء!**

**جميع الـ API endpoints جاهزة ومُختبرة!**

**Documentation كاملة!**

**ابدأ الآن وحظاً موفقاً!** 🚀

---

## 📞 للدعم

إذا احتجت أي مساعدة:
- راجع COMPLETE_API_ENDPOINTS_FOR_FLUTTER.md
- جرب في Postman
- تواصل معي

**حظاً موفقاً! 💪**

# 📱 دليل استخدام API Documentation

## 📁 الملفات المتاحة

### 1. **API_DOCUMENTATION_MOBILE_APP.md**
📖 **Documentation شاملة باللغة العربية**

**يحتوي على:**
- ✅ شرح تفصيلي لكل endpoint
- ✅ أمثلة Request/Response كاملة
- ✅ معالجة الأخطاء
- ✅ أمثلة كود Flutter
- ✅ Models و Services جاهزة

**استخدمه إذا:**
- تريد فهم كيفية عمل كل endpoint
- تحتاج أمثلة كود Flutter
- تريد معرفة تفاصيل الـ errors

---

### 2. **api_endpoints.json**
📋 **قائمة سريعة بجميع الـ endpoints**

**يحتوي على:**
- ✅ جميع الـ endpoints في ملف JSON واحد
- ✅ معلومات مختصرة عن كل endpoint
- ✅ Parameters المطلوبة
- ✅ سهل القراءة من Flutter

**استخدمه إذا:**
- تريد مرجع سريع
- تحتاج قائمة بجميع الـ endpoints
- تريد تحليل الـ API programmatically

---

### 3. **POSTMAN_COLLECTION.json**
🧪 **مجموعة Postman لاختبار الـ API**

**يحتوي على:**
- ✅ جميع الـ endpoints جاهزة للاختبار
- ✅ أمثلة Request Body
- ✅ متغيرات للـ base_url و auth_token

**استخدمه إذا:**
- تريد اختبار الـ API قبل الكود
- تحتاج التأكد من عمل الـ endpoints
- تريد استكشاف الـ API

---

## 🚀 كيفية البدء

### 1️⃣ **للمطورين (Flutter)**

#### الخطوة 1: اقرأ Documentation
```bash
افتح: API_DOCUMENTATION_MOBILE_APP.md
```

#### الخطوة 2: انسخ ApiService Class
```dart
// من ملف API_DOCUMENTATION_MOBILE_APP.md
// Section: أمثلة Flutter → إعداد HTTP Client
```

#### الخطوة 3: نفذ Authentication
```dart
// مثال تسجيل الدخول
final response = await AuthService.login(
  'user@example.com',
  'password'
);

// احفظ التوكن
ApiService.authToken = response['token'];
```

#### الخطوة 4: ابدأ استخدام الـ API
```dart
// جلب قائمة المزارع
final farms = await FarmService.getFarms();

// إنشاء محصول جديد
final harvest = await HarvestService.createHarvest({
  'farm_id': 1,
  'product_name': 'تمور خلاص',
  'quantity': 500,
  'unit': 'kg',
});
```

---

### 2️⃣ **للمختبرين (Postman)**

#### الخطوة 1: استورد Collection
```
1. افتح Postman
2. File → Import
3. اختر: POSTMAN_COLLECTION.json
```

#### الخطوة 2: اضبط المتغيرات
```
base_url: http://localhost:8000/api
auth_token: (سيتم تعبئته بعد Login)
```

#### الخطوة 3: اختبر Login
```
1. افتح: Authentication → Login
2. عدّل email و password
3. اضغط Send
4. انسخ التوكن من Response
5. ضعه في متغير auth_token
```

#### الخطوة 4: اختبر باقي الـ Endpoints
```
جميع الـ endpoints الآن ستستخدم التوكن تلقائياً!
```

---

## 🎯 Examples سريعة

### مثال 1: تسجيل الدخول

**Request:**
```bash
POST /api/login
Content-Type: application/json

{
  "email": "admin@example.com",
  "password": "password"
}
```

**Response:**
```json
{
  "success": true,
  "token": "1|abcdef...",
  "user": {
    "id": 1,
    "name": "Admin",
    "role": "admin"
  }
}
```

**Flutter Code:**
```dart
try {
  final response = await AuthService.login(
    'admin@example.com',
    'password'
  );
  
  // حفظ التوكن
  ApiService.authToken = response['token'];
  
  // التوجيه للصفحة الرئيسية
  Navigator.pushReplacementNamed(context, '/home');
} catch (e) {
  print('Error: $e');
}
```

---

### مثال 2: جلب قائمة المزارع

**Request:**
```bash
GET /api/farms?page=1&per_page=10
Authorization: Bearer {token}
```

**Response:**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "name": "مزرعة النخيل",
      "location": "الرياض",
      "area": 5000
    }
  ],
  "total": 50
}
```

**Flutter Code:**
```dart
final farms = await FarmService.getFarms(
  page: 1,
  perPage: 10
);

// عرض في ListView
ListView.builder(
  itemCount: farms.length,
  itemBuilder: (context, index) {
    final farm = farms[index];
    return ListTile(
      title: Text(farm.name),
      subtitle: Text(farm.location),
    );
  },
);
```

---

### مثال 3: إنشاء محصول جديد

**Request:**
```bash
POST /api/harvests
Authorization: Bearer {token}
Content-Type: application/json

{
  "farm_id": 1,
  "product_name": "تمور خلاص",
  "quantity": 500,
  "unit": "kg",
  "harvest_date": "2024-07-01",
  "price_per_unit": 50
}
```

**Response:**
```json
{
  "success": true,
  "message": "تم إنشاء المحصول بنجاح",
  "harvest": {
    "id": 10,
    "product_name": "تمور خلاص",
    "quantity": 500
  }
}
```

**Flutter Code:**
```dart
try {
  final harvest = await HarvestService.createHarvest({
    'farm_id': 1,
    'product_name': 'تمور خلاص',
    'quantity': 500,
    'unit': 'kg',
    'harvest_date': '2024-07-01',
    'price_per_unit': 50,
  });

  // عرض رسالة نجاح
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('تم إنشاء المحصول بنجاح'))
  );
} catch (e) {
  // عرض رسالة خطأ
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('خطأ: $e'))
  );
}
```

---

## 🔒 Authentication

### كيفية استخدام التوكن

**في كل request:**
```
Authorization: Bearer {token}
```

**في Flutter:**
```dart
class ApiService {
  static String? authToken;

  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (authToken != null) 'Authorization': 'Bearer $authToken',
  };
}
```

**حفظ التوكن محلياً:**
```dart
import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveToken(String token) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('auth_token', token);
}

Future<String?> getToken() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('auth_token');
}

Future<void> removeToken() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('auth_token');
}
```

---

## ❌ معالجة الأخطاء

### في Flutter

```dart
try {
  final response = await ApiService.post('/endpoint', data);
  // Success
} on ValidationException catch (e) {
  // خطأ في البيانات المدخلة (422)
  print('Validation errors: ${e.errors}');
} catch (e) {
  // أخطاء أخرى
  print('Error: $e');
}
```

### Error Types

```dart
// 401 Unauthorized
'غير مصرح. يرجى تسجيل الدخول مرة أخرى'

// 403 Forbidden
'ليس لديك صلاحية للقيام بهذا الإجراء'

// 404 Not Found
'المورد المطلوب غير موجود'

// 422 Validation Error
{
  "email": ["البريد الإلكتروني مطلوب"],
  "password": ["كلمة المرور قصيرة جداً"]
}

// 500 Server Error
'حدث خطأ في الخادم'
```

---

## 📊 Pagination

### في القوائم

**Request:**
```bash
GET /api/farms?page=2&per_page=10
```

**Response:**
```json
{
  "current_page": 2,
  "data": [...],
  "total": 50,
  "per_page": 10,
  "last_page": 5,
  "next_page_url": "...?page=3",
  "prev_page_url": "...?page=1"
}
```

**Flutter Implementation:**
```dart
class FarmListScreen extends StatefulWidget {
  @override
  _FarmListScreenState createState() => _FarmListScreenState();
}

class _FarmListScreenState extends State<FarmListScreen> {
  int currentPage = 1;
  int totalPages = 1;
  List<Farm> farms = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadFarms();
  }

  Future<void> loadFarms() async {
    setState(() => isLoading = true);
    
    try {
      final response = await FarmService.getFarms(
        page: currentPage,
        perPage: 10,
      );
      
      setState(() {
        farms = response;
        // استخرج totalPages من response
      });
    } catch (e) {
      print('Error: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void nextPage() {
    if (currentPage < totalPages) {
      setState(() => currentPage++);
      loadFarms();
    }
  }

  void prevPage() {
    if (currentPage > 1) {
      setState(() => currentPage--);
      loadFarms();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('المزارع')),
      body: Column(
        children: [
          Expanded(
            child: isLoading
                ? CircularProgressIndicator()
                : ListView.builder(
                    itemCount: farms.length,
                    itemBuilder: (context, index) {
                      return FarmCard(farm: farms[index]);
                    },
                  ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: currentPage > 1 ? prevPage : null,
              ),
              Text('صفحة $currentPage من $totalPages'),
              IconButton(
                icon: Icon(Icons.arrow_forward),
                onPressed: currentPage < totalPages ? nextPage : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
```

---

## 🔍 البحث والفلترة

### مثال: البحث في المزارع

**Request:**
```bash
GET /api/farms?search=نخيل&crop=تمور&status=active
```

**Flutter:**
```dart
final farms = await FarmService.getFarms(
  search: 'نخيل',
  crop: 'تمور',
  status: 'active',
);
```

---

## 📱 نصائح Flutter

### 1. استخدم FutureBuilder

```dart
FutureBuilder<List<Farm>>(
  future: FarmService.getFarms(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();
    }
    
    if (snapshot.hasError) {
      return Text('خطأ: ${snapshot.error}');
    }
    
    final farms = snapshot.data!;
    return ListView.builder(
      itemCount: farms.length,
      itemBuilder: (context, index) {
        return FarmCard(farm: farms[index]);
      },
    );
  },
);
```

### 2. استخدم Provider/Riverpod

```dart
// مع Provider
class FarmProvider extends ChangeNotifier {
  List<Farm> _farms = [];
  bool _isLoading = false;

  List<Farm> get farms => _farms;
  bool get isLoading => _isLoading;

  Future<void> loadFarms() async {
    _isLoading = true;
    notifyListeners();

    try {
      _farms = await FarmService.getFarms();
    } catch (e) {
      print('Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

### 3. استخدم dio بدلاً من http

```dart
import 'package:dio/dio.dart';

class ApiService {
  static final dio = Dio(BaseOptions(
    baseUrl: 'http://localhost:8000/api',
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  ));

  static void setAuthToken(String token) {
    dio.options.headers['Authorization'] = 'Bearer $token';
  }
}
```

---

## ✅ Checklist للبدء

- [ ] قرأت API_DOCUMENTATION_MOBILE_APP.md
- [ ] نسخت ApiService class
- [ ] نفذت Authentication
- [ ] اختبرت Login في Postman
- [ ] جربت endpoint واحد على الأقل
- [ ] فهمت معالجة الأخطاء
- [ ] نفذت Pagination
- [ ] أضفت Loading indicators
- [ ] أضفت Error handling

---

## 📞 للدعم

**إذا واجهت مشكلة:**
1. تحقق من API_DOCUMENTATION_MOBILE_APP.md
2. جرب في Postman أولاً
3. تحقق من التوكن والـ headers
4. تحقق من الـ console للـ errors

**معلومات الاتصال:**
- البريد: support@example.com
- الهاتف: 0500000000

---

## 🎉 مبروك!

**أنت الآن جاهز لتطوير تطبيق Flutter مع API!** 🚀

**حظاً موفقاً!** 💪

// resources/js/spa.js - تطبيق Vue SPA الرئيسي
import { createApp, nextTick } from 'vue'; // أضفنا nextTick هنا
import { createPinia } from 'pinia';
import router from './router/index.js';
import App from './App.vue';
import axios from 'axios';
import { useAuthStore } from './stores/auth'; // نقلنا الاستيراد إلى الأعلى

// إعداد axios
axios.defaults.baseURL = window.location.origin;
axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest';
axios.defaults.headers.common['Accept'] = 'application/json';

// إعداد CSRF token إذا كان متوفراً
const token = document.head.querySelector('meta[name="csrf-token"]');
if (token) {
  axios.defaults.headers.common['X-CSRF-TOKEN'] = token.content;
}

// إعداد Authorization header إذا كان هناك token محفوظ
const storedToken = localStorage.getItem('token');
if (storedToken) {
  axios.defaults.headers.common['Authorization'] = `Bearer ${storedToken}`;
}

// إعداد interceptors للتعامل مع الأخطاء
axios.interceptors.response.use(
  (response) => response,
  (error) => {
    // إذا كان الخطأ 401 أو 403، قم بإزالة token وتوجيه المستخدم للتسجيل
    if (error.response?.status === 401 || error.response?.status === 403) {
      localStorage.removeItem('token');
      delete axios.defaults.headers.common['Authorization'];

      // إعادة توجيه إلى صفحة تسجيل الدخول إذا لم يكن المستخدم بها بالفعل
      if (!window.location.pathname.includes('/login')) {
        window.location.href = '/login';
      }
    }

    return Promise.reject(error);
  }
);

// إنشاء التطبيق
const app = createApp(App);

// إنشاء Pinia للـ state management
const pinia = createPinia();

// استخدام Pinia و Router
app.use(pinia);
app.use(router);

// تهيئة التطبيق بعد التحميل
app.mount('#app');

// تهيئة auth store بعد تحميل التطبيق
// استبدلنا app.config.globalProperties.$nextTick بـ nextTick مباشرة
nextTick(() => {
  const authStore = useAuthStore();
  authStore.initialize().catch(error => {
    console.error('Failed to initialize auth store:', error);
  });
});

// إضافة Font Awesome عالمياً
const link = document.createElement('link');
link.rel = 'stylesheet';
link.href = 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css';
document.head.appendChild(link);

// إضافة خط Cairo
const fontLink = document.createElement('link');
fontLink.rel = 'stylesheet';
fontLink.href = 'https://fonts.googleapis.com/css2?family=Droid+Arabic+Kufi:wght@400;700&display=swap';;
document.head.appendChild(fontLink);

// إضافة أنماط CSS الأساسية عالمياً
const style = document.createElement('style');
style.textContent = `
  * {
    box-sizing: border-box;
  }

  body {
    margin: 0;
    font-family: 'Droid Arabic Kufi', Tahoma, sans-serif;
    background-color: #f8f9fa;
    direction: rtl;
  }

  .loading {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 200px;
  }

  .spinner {
    width: 40px;
    height: 40px;
    border: 4px solid #f3f3f3;
    border-top: 4px solid #3498db;
    border-radius: 50%;
    animation: spin 1s linear infinite;
  }

  @keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
  }

  .error {
    color: #e74c3c;
    background-color: #fadbd8;
    border: 1px solid #f1948a;
    padding: 10px;
    border-radius: 4px;
    margin: 10px 0;
  }

  .success {
    color: #27ae60;
    background-color: #d5f4e6;
    border: 1px solid #82e0aa;
    padding: 10px;
    border-radius: 4px;
    margin: 10px 0;
  }

  .btn {
    display: inline-block;
    padding: 8px 16px;
    margin: 4px 2px;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    text-decoration: none;
    text-align: center;
    transition: all 0.3s ease;
  }

  .btn-primary {
    background-color: #3498db;
    color: white;
  }

  .btn-primary:hover {
    background-color: #2980b9;
  }

  .btn-success {
    background-color: #27ae60;
    color: white;
  }

  .btn-success:hover {
    background-color: #219a52;
  }

  .btn-danger {
    background-color: #e74c3c;
    color: white;
  }

  .btn-danger:hover {
    background-color: #c0392b;
  }

  .form-group {
    margin-bottom: 15px;
  }

  .form-label {
    display: block;
    margin-bottom: 5px;
    font-weight: bold;
    color: #2c3e50;
  }

  .form-control {
    width: 100%;
    padding: 8px 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 14px;
  }

  .form-control:focus {
    outline: none;
    border-color: #3498db;
    box-shadow: 0 0 0 2px rgba(52, 152, 219, 0.25);
  }

  .card {
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    overflow: hidden;
  }

  .card-header {
    background-color: #f8f9fa;
    padding: 15px 20px;
    border-bottom: 1px solid #dee2e6;
    font-weight: bold;
  }

  .card-body {
    padding: 20px;
  }
`;
document.head.appendChild(style);

export default app;

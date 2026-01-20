// resources/js/app.js - تطبيق Vue SPA الرئيسي
import { createApp } from 'vue';
import { createPinia } from 'pinia';
import router from './router/index.js';
import App from './App.vue';
import axios from 'axios';
import { useAuthStore } from './stores/auth';

// إعداد axios
axios.defaults.baseURL = window.location.origin;
axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest';
axios.defaults.headers.common['Accept'] = 'application/json';

// إعداد CSRF token
const token = document.head.querySelector('meta[name="csrf-token"]');
if (token) {
  axios.defaults.headers.common['X-CSRF-TOKEN'] = token.content;
}

// إعداد Authorization header - ديناميكياً قبل كل طلب
axios.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => {
    return Promise.reject(error);
  }
);

// إعداد interceptors
axios.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401 || error.response?.status === 403) {
      localStorage.removeItem('token');
      delete axios.defaults.headers.common['Authorization'];

      if (!window.location.pathname.includes('/login')) {
        window.location.href = '/login';
      }
    }
    return Promise.reject(error);
  }
);

// إنشاء التطبيق
const app = createApp(App);
const pinia = createPinia();

app.use(pinia);
app.use(router);
app.mount('#app');

// تهيئة auth store
const authStore = useAuthStore();
authStore.initialize().catch(error => {
  console.error('Failed to initialize auth store:', error);
});

// إصلاح مشكلة تعليق الصفحات - تنظيف عام للـ Modals
router.afterEach(() => {
  // تنظيف بعد كل انتقال بين الصفحات
  setTimeout(() => {
    document.body.classList.remove('modal-open');
    document.body.style.overflow = '';
    document.body.style.paddingRight = '';

    const backdrops = document.querySelectorAll('.modal-backdrop');
    backdrops.forEach(backdrop => backdrop.remove());

    const openModals = document.querySelectorAll('.modal.show');
    openModals.forEach(modal => {
      modal.classList.remove('show');
      modal.style.display = 'none';
    });
  }, 100);
});

// تنظيف عند تحميل الصفحة
window.addEventListener('load', () => {
  document.body.classList.remove('modal-open');
  document.body.style.overflow = '';
  document.body.style.paddingRight = '';
});

export default app;

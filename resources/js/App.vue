<template>
    <!-- المكون الجذري للتطبيق -->
    <div id="app">
      <!-- عرض رسالة التحميل أثناء تهيئة التطبيق -->
      <div v-if="!isInitialized" class="loading-spinner">
        <i class="fas fa-spinner"></i>
        جاري تحميل التطبيق...
      </div>
      <!-- عرض صفحات المصادقة إذا لم يكن المستخدم مسجلاً -->
      <div v-else-if="!isAuthenticated">
        <router-view></router-view>
      </div>
      <!-- عرض التطبيق الرئيسي للمستخدمين المسجلين -->
      <div v-else class="app-container">
        <sidebar />
        <div class="main-content">
          <app-header />
          <div class="content">
            <router-view></router-view>
          </div>
          <app-footer />
        </div>
      </div>
    </div>
  </template>

  <script>
  /**
   * المكون الجذري للتطبيق
   *
   * هذا المكون هو الحاوي الرئيسي لجميع المكونات الأخرى.
   * يقوم بتحديد الهيكل الأساسي للتطبيق والتحقق من حالة المصادقة.
   */
  import { computed } from 'vue';
  import { useAuthStore } from './stores/auth';
  // استيراد مكونات التخطيط
  import Sidebar from './components/Layout/Sidebar.vue';
  import Header from './components/Layout/Header.vue';
  import Footer from './components/Layout/Footer.vue';

  export default {
    name: 'App',
    components: {
      Sidebar,
      'app-header': Header,
      'app-footer': Footer
    },
    setup() {
      const authStore = useAuthStore();

      // حساب حالة المصادقة من Pinia store
      const isAuthenticated = computed(() => authStore.isAuthenticated);
      const isInitialized = computed(() => authStore.isInitialized);

      return {
        isAuthenticated,
        isInitialized
      };
    }
  };
  </script>

  <style>
  /* أنماط CSS الأساسية للتطبيق */
  #app {
    font-family: 'Cairo', sans-serif;
    -webkit-font-smoothing: antialiased;
    -moz-osx-font-smoothing: grayscale;
    color: #2c3e50;
    direction: rtl;
  }

  .app-container {
    display: flex;
    min-height: 100vh;
  }

  .main-content {
    flex: 1;
    display: flex;
    flex-direction: column;
    margin-right: 260px; /* عرض الشريط الجانبي */
  }

  .content {
    flex: 1;
    padding: 20px;
    background-color: #f5f9f5; /* لون خلفية أخضر فاتح */
  }

  /* أنماط متجاوبة */
  @media (max-width: 992px) {
    .main-content {
      margin-right: 0;
    }
  }

  .loading-spinner {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    font-size: 18px;
    color: #28a745;
  }

  .loading-spinner i {
    margin-left: 10px;
    animation: spin 1s linear infinite;
  }

  @keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
  }
  </style>

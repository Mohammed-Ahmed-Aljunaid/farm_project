 <template>
    <!-- مكون تسجيل الدخول -->
    <div class="auth-container">
      <div class="auth-card">
        <div class="auth-header">
          <h1>ثمور</h1>
          <p>منصة المزارعين الرقمية</p>
        </div>

        <!-- عرض رسائل الخطأ -->
        <div v-if="error" class="alert alert-danger">
          {{ error }}
        </div>

        <!-- نموذج تسجيل الدخول-->
        <form @submit.prevent="handleLogin">
          <div class="form-group">
            <label for="email">البريد الإلكتروني</label>
            <input
              type="email"
              id="email"
              v-model="form.email"
              class="form-control"
              :class="{ 'is-invalid': errors.email }"
              required
            />
            <div v-if="errors.email" class="invalid-feedback">
              {{ errors.email[0] }}
            </div>
          </div>

          <div class="form-group">
            <label for="password">كلمة المرور</label>
            <input
              type="password"
              id="password"
              v-model="form.password"
              class="form-control"
              :class="{ 'is-invalid': errors.password }"
              required
            />
            <div v-if="errors.password" class="invalid-feedback">
              {{ errors.password[0] }}
            </div>
          </div>

          <div class="form-group">
            <button type="submit" class="btn btn-primary btn-block" :disabled="loading">
              <span v-if="loading">
                <i class="fas fa-spinner fa-spin"></i> جاري تسجيل الدخول...
              </span>
              <span v-else>تسجيل الدخول</span>
            </button>
          </div>

          <div class="auth-links">
            <router-link to="/register">إنشاء حساب جديد</router-link>
          </div>
        </form>
      </div>
    </div>
  </template>

  <script>
  /**
   * مكون تسجيل الدخول
   *
   * هذا المكون مسؤول عن عرض نموذج تسجيل الدخول ومعالجة عملية المصادقة.
   * يستخدم متجر المصادقة في Pinia للتعامل مع حالة المستخدم.
   */

  import { reactive, ref } from 'vue';
  import { useAuthStore } from '@/stores/auth';
  import { useRouter } from 'vue-router';

  export default {
    name: 'Login',

    setup() {
      const authStore = useAuthStore();
      const router = useRouter();

      // نموذج تسجيل الدخول
      const form = reactive({
        email: '',
        password: ''
      });

      // حالة التحميل والأخطاء
      const loading = ref(false);
      const error = ref(null);
      const errors = ref({});

      // معالجة تسجيل الدخول
      const handleLogin = async () => {
        loading.value = true;
        error.value = null;
        errors.value = {};

        try {
          // استدعاء action تسجيل الدخول من متجر المصادقة
          await authStore.login(form);

          // التوجيه إلى لوحة التحكم بعد تسجيل الدخول الناجح
          router.push('/');
        } catch (err) {
          // معالجة الأخطاء
          if (err.response?.status === 422) {
            errors.value = err.response.data.errors;
          } else {
            error.value = authStore.error || 'فشل تسجيل الدخول';
          }
        } finally {
          loading.value = false;
        }
      };

      return {
        form,
        loading,
        error,
        errors,
        handleLogin
      };
    }
  };
  </script>

  <style scoped>
  /* أنماط مكون تسجيل الدخول */
  .auth-container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background-color: #f5f9f5;
  }

  .auth-card {
    width: 100%;
    max-width: 400px;
    padding: 30px;
    background-color: white;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  }

  .auth-header {
    text-align: center;
    margin-bottom: 30px;
  }

  .auth-header h1 {
    margin: 0 0 10px 0;
    color: #2e7d32;
    font-size: 28px;
  }

  .auth-header p {
    margin: 0;
    color: #689f38;
  }

  .form-group {
    margin-bottom: 20px;
  }

  .form-control {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 6px;
    font-size: 16px;
  }

  .form-control:focus {
    border-color: #2e7d32;
    box-shadow: 0 0 0 0.2rem rgba(46, 125, 50, 0.25);
    outline: 0;
  }

  .is-invalid {
    border-color: #dc3545;
  }

  .invalid-feedback {
    display: block;
    width: 100%;
    margin-top: 0.25rem;
    font-size: 80%;
    color: #dc3545;
  }

  .btn {
    display: inline-block;
    padding: 12px 20px;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    text-align: center;
    transition: all 0.3s;
  }

  .btn-primary {
    background-color: #2e7d32;
    color: white;
  }

  .btn-primary:hover {
    background-color: #1b5e20;
  }

  .btn-block {
    display: block;
    width: 100%;
  }

  .btn:disabled {
    opacity: 0.7;
    cursor: not-allowed;
  }

  .auth-links {
    text-align: center;
    margin-top: 20px;
  }

  .auth-links a {
    color: #2e7d32;
    text-decoration: none;
    font-weight: 600;
  }

  .auth-links a:hover {
    text-decoration: underline;
  }

  .alert {
    padding: 12px;
    margin-bottom: 20px;
    border-radius: 6px;
  }

  .alert-danger {
    background-color: #f8d7da;
    color: #721c24;
    border: 1px solid #f5c6cb;
  }
  </style>

<!--
 <template>
    <div class="login-container">
      <div class="login-card">
        <div class="login-header">
          <h1>تسجيل الدخول</h1>
          <p>مرحباً بك في منصة ثمور</p>
        </div>

        <div class="login-form">
          <div v-if="error" class="error">
            {{ error }}
          </div>

          <div class="form-group">
            <label class="form-label">البريد الإلكتروني</label>
            <input
              type="email"
              class="form-control"
              v-model="form.email"
              placeholder="أدخل بريدك الإلكتروني"
            >
          </div>

          <div class="form-group">
            <label class="form-label">كلمة المرور</label>
            <input
              type="password"
              class="form-control"
              v-model="form.password"
              placeholder="أدخل كلمة المرور"
            >
          </div>

          <div class="form-group">
            <label class="form-check">
              <input type="checkbox" class="form-check-input" v-model="form.remember">
              <span class="form-check-label">تذكرني</span>
            </label>
          </div>

          <div class="form-group">
            <button
              type="button"
              class="btn btn-primary btn-block"
              @click="login"
              :disabled="loading"
            >
              <span v-if="loading">
                <i class="fas fa-spinner fa-spin"></i>
                جاري تسجيل الدخول...
              </span>
              <span v-else>
                تسجيل الدخول
              </span>
            </button>
          </div>

          <div class="form-footer">
            <p>
              ليس لديك حساب؟
              <router-link to="/register">إنشاء حساب جديد</router-link>
            </p>
            <p>
              <router-link to="/forgot-password">نسيت كلمة المرور؟</router-link>
            </p>
          </div>
        </div>
      </div>
    </div>
  </template>

  <script>
  import { ref, reactive } from 'vue';
  import { useAuthStore } from '../../stores/auth';
  import { useRouter } from 'vue-router';

  export default {
    name: 'Login',
    setup() {
      const authStore = useAuthStore();
      const router = useRouter();

      const form = reactive({
        email: '',
        password: '',
        remember: false
      });

      const loading = ref(false);
      const error = ref('');

      const login = async () => {
        loading.value = true;
        error.value = '';

        try {
          await authStore.login({
            email: form.email,
            password: form.password
          });

          // توجيه المستخدم إلى الصفحة الرئيسية بعد تسجيل الدخول الناجح
          router.push('/');
        } catch (err) {
          if (err.response && err.response.data && err.response.data.message) {
            error.value = err.response.data.message;
          } else {
            error.value = 'حدث خطأ أثناء تسجيل الدخول. يرجى المحاولة مرة أخرى.';
          }
        } finally {
          loading.value = false;
        }
      };

      return {
        form,
        loading,
        error,
        login
      };
    }
  };
  </script>

  <style scoped>
  .login-container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background-color: #f8f9fa;
  }

  .login-card {
    width: 100%;
    max-width: 400px;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    overflow: hidden;
  }

  .login-header {
    background-color: #2c3e50;
    color: white;
    padding: 20px;
    text-align: center;
  }

  .login-header h1 {
    margin: 0 0 10px 0;
    font-size: 24px;
  }

  .login-header p {
    margin: 0;
    font-size: 14px;
    opacity: 0.8;
  }

  .login-form {
    padding: 20px;
  }

  .form-check {
    display: flex;
    align-items: center;
  }

  .form-check-input {
    margin-left: 5px;
  }

  .btn-block {
    width: 100%;
  }

  .form-footer {
    margin-top: 20px;
    text-align: center;
  }

  .form-footer p {
    margin: 5px 0;
    font-size: 14px;
  }

  .form-footer a {
    color: #3498db;
    text-decoration: none;
  }

  .form-footer a:hover {
    text-decoration: underline;
  }
  </style>
-->

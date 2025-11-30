<template>
  <!-- مكون إعادة تعيين كلمة المرور -->
  <div class="auth-container">
    <div class="auth-card">
      <div class="auth-header">
        <h1>ثمور</h1>
        <p>منصة المزارعين الرقمية</p>
        <h2>إعادة تعيين كلمة المرور</h2>
        <p class="auth-description">
          أدخل كلمة المرور الجديدة لتأكيد إعادة التعيين
        </p>
      </div>

      <!-- عرض رسائل الخطأ -->
      <div v-if="error" class="alert alert-danger">
        {{ error }}
      </div>

      <!-- عرض رسائل النجاح -->
      <div v-if="success" class="alert alert-success">
        {{ success }}
      </div>

      <!-- نموذج إعادة تعيين كلمة المرور -->
      <form @submit.prevent="handleResetPassword" v-if="!passwordReset">
        <!-- البريد الإلكتروني (مخفي) -->
        <input type="hidden" v-model="form.email" />

        <!-- كلمة المرور الجديدة -->
        <div class="form-group">
          <label for="password">كلمة المرور الجديدة *</label>
          <div class="password-input">
            <input
              :type="showPassword ? 'text' : 'password'"
              id="password"
              v-model="form.password"
              class="form-control"
              :class="{ 'is-invalid': errors.password }"
              placeholder="أدخل كلمة المرور الجديدة (8 أحرف على الأقل)"
              required
              autocomplete="new-password"
            />
            <button
              type="button"
              class="password-toggle"
              @click="showPassword = !showPassword"
            >
              <i :class="showPassword ? 'fas fa-eye-slash' : 'fas fa-eye'"></i>
            </button>
          </div>
          <div v-if="errors.password" class="invalid-feedback">
            {{ errors.password[0] }}
          </div>
          
          <!-- مؤشر قوة كلمة المرور -->
          <div class="password-strength" v-if="form.password">
            <div class="strength-bar">
              <div 
                class="strength-fill" 
                :class="passwordStrength.class"
                :style="{ width: passwordStrength.width }"
              ></div>
            </div>
            <div class="strength-text" :class="passwordStrength.class">
              {{ passwordStrength.text }}
            </div>
          </div>
        </div>

        <!-- تأكيد كلمة المرور الجديدة -->
        <div class="form-group">
          <label for="password_confirmation">تأكيد كلمة المرور الجديدة *</label>
          <div class="password-input">
            <input
              :type="showConfirmPassword ? 'text' : 'password'"
              id="password_confirmation"
              v-model="form.password_confirmation"
              class="form-control"
              :class="{ 'is-invalid': errors.password_confirmation }"
              placeholder="أعد إدخال كلمة المرور الجديدة"
              required
              autocomplete="new-password"
            />
            <button
              type="button"
              class="password-toggle"
              @click="showConfirmPassword = !showConfirmPassword"
            >
              <i :class="showConfirmPassword ? 'fas fa-eye-slash' : 'fas fa-eye'"></i>
            </button>
          </div>
          <div v-if="errors.password_confirmation" class="invalid-feedback">
            {{ errors.password_confirmation[0] }}
          </div>
          
          <!-- مؤشر تطابق كلمة المرور -->
          <div class="password-match" v-if="form.password_confirmation">
            <i :class="passwordsMatch ? 'fas fa-check-circle text-success' : 'fas fa-times-circle text-danger'"></i>
            <span :class="passwordsMatch ? 'text-success' : 'text-danger'">
              {{ passwordsMatch ? 'كلمة المرور متطابقة' : 'كلمة المرور غير متطابقة' }}
            </span>
          </div>
        </div>

        <!-- زر إعادة التعيين -->
        <div class="form-group">
          <button type="submit" class="btn btn-primary btn-block" :disabled="loading || !isFormValid">
            <span v-if="loading">
              <i class="fas fa-spinner fa-spin"></i> جاري إعادة التعيين...
            </span>
            <span v-else>
              <i class="fas fa-key"></i> إعادة تعيين كلمة المرور
            </span>
          </button>
        </div>

        <!-- روابط إضافية -->
        <div class="auth-links">
          <p>
            تذكرت كلمة المرور؟ 
            <router-link to="/login">تسجيل الدخول</router-link>
          </p>
        </div>
      </form>

      <!-- رسالة تأكيد إعادة التعيين -->
      <div v-if="passwordReset" class="reset-success-message">
        <div class="success-icon">
          <i class="fas fa-check-circle"></i>
        </div>
        <h3>تم إعادة تعيين كلمة المرور بنجاح!</h3>
        <p>
          تم تغيير كلمة المرور بنجاح. يمكنك الآن تسجيل الدخول باستخدام كلمة المرور الجديدة.
        </p>
        
        <div class="action-buttons">
          <router-link to="/login" class="btn btn-primary">
            <i class="fas fa-sign-in-alt"></i> تسجيل الدخول
          </router-link>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
/**
 * مكون إعادة تعيين كلمة المرور
 * 
 * هذا المكون مسؤول عن:
 * 1. عرض نموذج لإدخال كلمة المرور الجديدة
 * 2. التحقق من قوة كلمة المرور
 * 3. التحقق من تطابق كلمة المرور وتأكيدها
 * 4. إرسال طلب إعادة تعيين كلمة المرور إلى الخادم
 * 5. عرض رسالة تأكيد إعادة التعيين
 * 6. معالجة الأخطاء وعرضها للمستخدم
 */

import { reactive, ref, computed, onMounted } from 'vue';
import { useRouter, useRoute } from 'vue-router';
import axios from 'axios';

export default {
  name: 'ResetPassword',

  setup() {
    const router = useRouter();
    const route = useRoute();

    // نموذج البيانات
    const form = reactive({
      token: '',                    // رمز إعادة التعيين من الرابط
      email: '',                   // البريد الإلكتروني من الرابط
      password: '',                // كلمة المرور الجديدة
      password_confirmation: ''    // تأكيد كلمة المرور الجديدة
    });

    // حالة التطبيق
    const loading = ref(false);        // حالة التحميل أثناء إرسال الطلب
    const error = ref(null);           // رسائل الخطأ العامة
    const errors = ref({});            // أخطاء التحقق من صحة البيانات
    const success = ref(null);          // رسائل النجاح
    const passwordReset = ref(false);   // حالة إعادة تعيين كلمة المرور
    const showPassword = ref(false);    // إظهار/إخفاء كلمة المرور
    const showConfirmPassword = ref(false); // إظهار/إخفاء تأكيد كلمة المرور

    /**
     * حساب قوة كلمة المرور
     * 
     * هذه الدالة تحسب قوة كلمة المرور بناءً على:
     * 1. طول كلمة المرور
     * 2. وجود أحرف كبيرة وصغيرة
     * 3. وجود أرقام ورموز خاصة
     */
    const passwordStrength = computed(() => {
      const password = form.password;
      if (!password) return { width: '0%', class: '', text: '' };

      let score = 0;
      let feedback = [];

      // طول كلمة المرور
      if (password.length >= 8) score += 1;
      else feedback.push('8 أحرف على الأقل');

      if (password.length >= 12) score += 1;

      // وجود أحرف كبيرة
      if (/[A-Z]/.test(password)) score += 1;
      else feedback.push('حرف كبير');

      // وجود أحرف صغيرة
      if (/[a-z]/.test(password)) score += 1;
      else feedback.push('حرف صغير');

      // وجود أرقام
      if (/\d/.test(password)) score += 1;
      else feedback.push('رقم');

      // وجود رموز خاصة
      if (/[!@#$%^&*(),.?":{}|<>]/.test(password)) score += 1;
      else feedback.push('رمز خاص');

      // تحديد مستوى القوة
      if (score < 3) {
        return {
          width: '25%',
          class: 'weak',
          text: 'ضعيفة - ' + feedback.slice(0, 2).join('، ')
        };
      } else if (score < 5) {
        return {
          width: '50%',
          class: 'medium',
          text: 'متوسطة - يمكن تحسينها'
        };
      } else if (score < 6) {
        return {
          width: '75%',
          class: 'good',
          text: 'جيدة'
        };
      } else {
        return {
          width: '100%',
          class: 'strong',
          text: 'قوية جداً'
        };
      }
    });

    /**
     * التحقق من تطابق كلمة المرور وتأكيدها
     */
    const passwordsMatch = computed(() => {
      return form.password && form.password_confirmation && 
             form.password === form.password_confirmation;
    });

    /**
     * التحقق من صحة النموذج للسماح بالإرسال
     */
    const isFormValid = computed(() => {
      return form.password && 
             form.password_confirmation && 
             passwordsMatch.value &&
             form.password.length >= 8;
    });

    /**
     * معالجة عملية إعادة تعيين كلمة المرور
     * 
     * هذه الدالة تقوم بـ:
     * 1. التحقق من صحة البيانات المدخلة
     * 2. إرسال طلب إعادة تعيين كلمة المرور إلى الخادم
     * 3. عرض رسالة تأكيد إعادة التعيين
     * 4. معالجة الأخطاء في حالة الفشل
     */
    const handleResetPassword = async () => {
      // إعادة تعيين رسائل الخطأ والنجاح
      error.value = null;
      errors.value = {};
      success.value = null;

      // التحقق من صحة البيانات محلياً
      if (!validateForm()) {
        return;
      }

      loading.value = true;

      try {
        // إرسال طلب إعادة تعيين كلمة المرور إلى الخادم
        const response = await axios.post('/api/reset-password', {
          token: form.token,
          email: form.email,
          password: form.password,
          password_confirmation: form.password_confirmation
        });

        // في حالة النجاح، عرض رسالة تأكيد إعادة التعيين
        passwordReset.value = true;
        success.value = 'تم إعادة تعيين كلمة المرور بنجاح!';

      } catch (err) {
        // معالجة الأخطاء المختلفة
        if (err.response?.status === 422) {
          // أخطاء التحقق من صحة البيانات
          errors.value = err.response.data.errors;
        } else if (err.response?.status === 400) {
          // رمز إعادة التعيين غير صحيح أو منتهي الصلاحية
          error.value = 'رمز إعادة التعيين غير صحيح أو منتهي الصلاحية. يرجى طلب رابط جديد.';
        } else {
          // أخطاء عامة
          error.value = err.response?.data?.message || 'حدث خطأ أثناء إعادة تعيين كلمة المرور. يرجى المحاولة مرة أخرى.';
        }
      } finally {
        loading.value = false;
      }
    };

    /**
     * التحقق من صحة البيانات محلياً
     * 
     * هذه الدالة تقوم بـ:
     * 1. التحقق من وجود كلمة المرور وتأكيدها
     * 2. التحقق من تطابق كلمة المرور وتأكيدها
     * 3. التحقق من طول كلمة المرور
     * 4. التحقق من قوة كلمة المرور
     */
    const validateForm = () => {
      const validationErrors = {};

      // التحقق من كلمة المرور
      if (!form.password) {
        validationErrors.password = ['كلمة المرور مطلوبة'];
      } else if (form.password.length < 8) {
        validationErrors.password = ['كلمة المرور يجب أن تكون 8 أحرف على الأقل'];
      }

      // التحقق من تأكيد كلمة المرور
      if (!form.password_confirmation) {
        validationErrors.password_confirmation = ['تأكيد كلمة المرور مطلوب'];
      } else if (form.password !== form.password_confirmation) {
        validationErrors.password_confirmation = ['كلمة المرور وتأكيدها غير متطابقتان'];
      }

      // إذا كانت هناك أخطاء، عرضها وإيقاف الإرسال
      if (Object.keys(validationErrors).length > 0) {
        errors.value = validationErrors;
        return false;
      }

      return true;
    };

    /**
     * استخراج البيانات من الرابط عند تحميل الصفحة
     * 
     * هذه الدالة تستخرج رمز إعادة التعيين والبريد الإلكتروني من رابط الصفحة
     */
    const extractDataFromUrl = () => {
      // استخراج الرمز من الرابط
      const token = route.params.token || route.query.token;
      if (!token) {
        error.value = 'رمز إعادة التعيين غير موجود في الرابط';
        return false;
      }

      // استخراج البريد الإلكتروني من الرابط
      const email = route.query.email;
      if (!email) {
        error.value = 'البريد الإلكتروني غير موجود في الرابط';
        return false;
      }

      // تعيين البيانات في النموذج
      form.token = token;
      form.email = email;

      return true;
    };

    // استخراج البيانات من الرابط عند تحميل المكون
    onMounted(() => {
      if (!extractDataFromUrl()) {
        // إذا فشل استخراج البيانات، التحويل إلى صفحة نسيان كلمة المرور
        setTimeout(() => {
          router.push('/forgot-password');
        }, 3000);
      }
    });

    // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
    return {
      form,
      loading,
      error,
      errors,
      success,
      passwordReset,
      showPassword,
      showConfirmPassword,
      passwordStrength,
      passwordsMatch,
      isFormValid,
      handleResetPassword
    };
  }
};
</script>

<style scoped>
/* أنماط مكون إعادة تعيين كلمة المرور */

/* الحاوي الرئيسي */
.auth-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  padding: 20px;
}

/* بطاقة المصادقة */
.auth-card {
  width: 100%;
  max-width: 450px;
  padding: 40px;
  background-color: white;
  border-radius: 16px;
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
  animation: slideUp 0.6s ease-out;
}

/* تأثير الانزلاق عند التحميل */
@keyframes slideUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* رأس البطاقة */
.auth-header {
  text-align: center;
  margin-bottom: 30px;
}

.auth-header h1 {
  margin: 0 0 10px 0;
  color: #2e7d32;
  font-size: 32px;
  font-weight: bold;
}

.auth-header h2 {
  margin: 0 0 10px 0;
  color: #333;
  font-size: 24px;
  font-weight: 600;
}

.auth-header p {
  margin: 0;
  color: #666;
  font-size: 16px;
}

.auth-description {
  color: #888 !important;
  font-size: 14px !important;
  line-height: 1.5;
}

/* مجموعات النماذج */
.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  margin-bottom: 8px;
  color: #333;
  font-weight: 600;
  font-size: 14px;
}

/* حقل كلمة المرور مع زر الإظهار/الإخفاء */
.password-input {
  position: relative;
}

.password-toggle {
  position: absolute;
  right: 12px;
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  color: #666;
  cursor: pointer;
  font-size: 16px;
  padding: 5px;
}

.password-toggle:hover {
  color: #2e7d32;
}

/* حقول الإدخال */
.form-control {
  width: 100%;
  padding: 12px 16px;
  border: 2px solid #e1e5e9;
  border-radius: 8px;
  font-size: 16px;
  transition: all 0.3s ease;
  background-color: #f8f9fa;
}

.form-control:focus {
  border-color: #2e7d32;
  box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.1);
  outline: none;
  background-color: white;
}

.form-control.is-invalid {
  border-color: #dc3545;
  background-color: #fff5f5;
}

/* رسائل الخطأ */
.invalid-feedback {
  display: block;
  width: 100%;
  margin-top: 5px;
  font-size: 12px;
  color: #dc3545;
  font-weight: 500;
}

/* مؤشر قوة كلمة المرور */
.password-strength {
  margin-top: 10px;
}

.strength-bar {
  width: 100%;
  height: 4px;
  background-color: #e9ecef;
  border-radius: 2px;
  overflow: hidden;
}

.strength-fill {
  height: 100%;
  transition: all 0.3s ease;
  border-radius: 2px;
}

.strength-fill.weak {
  background-color: #dc3545;
}

.strength-fill.medium {
  background-color: #ffc107;
}

.strength-fill.good {
  background-color: #17a2b8;
}

.strength-fill.strong {
  background-color: #28a745;
}

.strength-text {
  margin-top: 5px;
  font-size: 12px;
  font-weight: 500;
}

.strength-text.weak {
  color: #dc3545;
}

.strength-text.medium {
  color: #ffc107;
}

.strength-text.good {
  color: #17a2b8;
}

.strength-text.strong {
  color: #28a745;
}

/* مؤشر تطابق كلمة المرور */
.password-match {
  margin-top: 10px;
  display: flex;
  align-items: center;
  font-size: 12px;
  font-weight: 500;
}

.password-match i {
  margin-left: 5px;
  font-size: 14px;
}

.text-success {
  color: #28a745;
}

.text-danger {
  color: #dc3545;
}

/* الأزرار */
.btn {
  display: inline-block;
  padding: 14px 24px;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  text-align: center;
  transition: all 0.3s ease;
  text-decoration: none;
}

.btn-primary {
  background: linear-gradient(135deg, #2e7d32 0%, #4caf50 100%);
  color: white;
}

.btn-primary:hover:not(:disabled) {
  background: linear-gradient(135deg, #1b5e20 0%, #2e7d32 100%);
  transform: translateY(-2px);
  box-shadow: 0 8px 16px rgba(46, 125, 50, 0.3);
}

.btn-block {
  display: block;
  width: 100%;
}

.btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  transform: none;
}

/* روابط المصادقة */
.auth-links {
  text-align: center;
  margin-top: 20px;
}

.auth-links p {
  margin: 10px 0;
  color: #666;
  font-size: 14px;
}

.auth-links a {
  color: #2e7d32;
  text-decoration: none;
  font-weight: 600;
}

.auth-links a:hover {
  text-decoration: underline;
}

/* رسالة تأكيد إعادة التعيين */
.reset-success-message {
  text-align: center;
  padding: 20px 0;
}

.success-icon {
  margin-bottom: 20px;
}

.success-icon i {
  font-size: 64px;
  color: #28a745;
  animation: bounce 0.6s ease-out;
}

@keyframes bounce {
  0%, 20%, 53%, 80%, 100% {
    transform: translate3d(0, 0, 0);
  }
  40%, 43% {
    transform: translate3d(0, -30px, 0);
  }
  70% {
    transform: translate3d(0, -15px, 0);
  }
  90% {
    transform: translate3d(0, -4px, 0);
  }
}

.reset-success-message h3 {
  margin: 0 0 15px 0;
  color: #333;
  font-size: 24px;
  font-weight: 600;
}

.reset-success-message p {
  margin: 10px 0;
  color: #666;
  font-size: 16px;
  line-height: 1.5;
}

.action-buttons {
  margin: 30px 0;
}

/* التنبيهات */
.alert {
  padding: 12px 16px;
  margin-bottom: 20px;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
}

.alert-danger {
  background-color: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}

.alert-success {
  background-color: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

/* التجاوب مع الشاشات الصغيرة */
@media (max-width: 768px) {
  .auth-container {
    padding: 10px;
  }
  
  .auth-card {
    padding: 30px 20px;
  }
  
  .auth-header h1 {
    font-size: 28px;
  }
  
  .auth-header h2 {
    font-size: 20px;
  }
}

/* تحسينات إضافية للوصول */
.form-control:focus,
.btn:focus {
  outline: 2px solid #2e7d32;
  outline-offset: 2px;
}

/* تأثيرات الحركة */
.form-group {
  animation: fadeInUp 0.6s ease-out;
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>

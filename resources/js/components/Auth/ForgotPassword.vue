<template>
  <!-- مكون نسيان كلمة المرور -->
  <div class="auth-container">
    <div class="auth-card">
      <div class="auth-header">
        <h1>ثمور</h1>
        <p>منصة المزارعين الرقمية</p>
        <h2>نسيان كلمة المرور</h2>
        <p class="auth-description">
          أدخل بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور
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

      <!-- نموذج نسيان كلمة المرور -->
      <form @submit.prevent="handleForgotPassword" v-if="!emailSent">
        <!-- البريد الإلكتروني -->
        <div class="form-group">
          <label for="email">البريد الإلكتروني *</label>
          <div class="input-group">
            <div class="input-group-prepend">
              <span class="input-group-text">
                <i class="fas fa-envelope"></i>
              </span>
            </div>
            <input
              type="email"
              id="email"
              v-model="form.email"
              class="form-control"
              :class="{ 'is-invalid': errors.email }"
              placeholder="أدخل بريدك الإلكتروني"
              required
              autocomplete="email"
            />
          </div>
          <div v-if="errors.email" class="invalid-feedback">
            {{ errors.email[0] }}
          </div>
        </div>

        <!-- زر الإرسال -->
        <div class="form-group">
          <button type="submit" class="btn btn-primary btn-block" :disabled="loading">
            <span v-if="loading">
              <i class="fas fa-spinner fa-spin"></i> جاري الإرسال...
            </span>
            <span v-else>
              <i class="fas fa-paper-plane"></i> إرسال رابط إعادة التعيين
            </span>
          </button>
        </div>

        <!-- روابط إضافية -->
        <div class="auth-links">
          <p>
            تذكرت كلمة المرور؟ 
            <router-link to="/login">تسجيل الدخول</router-link>
          </p>
          <p>
            ليس لديك حساب؟ 
            <router-link to="/register">إنشاء حساب جديد</router-link>
          </p>
        </div>
      </form>

      <!-- رسالة تأكيد الإرسال -->
      <div v-if="emailSent" class="email-sent-message">
        <div class="success-icon">
          <i class="fas fa-check-circle"></i>
        </div>
        <h3>تم إرسال الرابط بنجاح!</h3>
        <p>
          تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني:
          <strong>{{ form.email }}</strong>
        </p>
        <p class="instructions">
          يرجى التحقق من صندوق الوارد الخاص بك واتباع التعليمات لإعادة تعيين كلمة المرور.
          إذا لم تجد الرسالة، تحقق من مجلد الرسائل المزعجة (Spam).
        </p>
        
        <div class="action-buttons">
          <button @click="resendEmail" class="btn btn-outline-primary" :disabled="resendLoading">
            <span v-if="resendLoading">
              <i class="fas fa-spinner fa-spin"></i> جاري الإعادة...
            </span>
            <span v-else>
              <i class="fas fa-redo"></i> إعادة الإرسال
            </span>
          </button>
          
          <button @click="backToLogin" class="btn btn-secondary">
            <i class="fas fa-arrow-right"></i> العودة لتسجيل الدخول
          </button>
        </div>

        <div class="help-text">
          <p>
            <i class="fas fa-info-circle"></i>
            لم تستلم الرسالة خلال 5 دقائق؟ تحقق من مجلد الرسائل المزعجة أو 
            <a href="#" @click.prevent="contactSupport">تواصل مع الدعم الفني</a>
          </p>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
/**
 * مكون نسيان كلمة المرور
 * 
 * هذا المكون مسؤول عن:
 * 1. عرض نموذج لإدخال البريد الإلكتروني
 * 2. إرسال طلب إعادة تعيين كلمة المرور إلى الخادم
 * 3. عرض رسالة تأكيد الإرسال
 * 4. إمكانية إعادة الإرسال
 * 5. معالجة الأخطاء وعرضها للمستخدم
 */

import { reactive, ref } from 'vue';
import { useRouter } from 'vue-router';
import axios from 'axios';

export default {
  name: 'ForgotPassword',

  setup() {
    const router = useRouter();

    // نموذج البيانات
    const form = reactive({
      email: ''  // البريد الإلكتروني المراد إرسال الرابط إليه
    });

    // حالة التطبيق
    const loading = ref(false);        // حالة التحميل أثناء إرسال الطلب
    const resendLoading = ref(false);  // حالة التحميل أثناء إعادة الإرسال
    const error = ref(null);           // رسائل الخطأ العامة
    const errors = ref({});            // أخطاء التحقق من صحة البيانات
    const success = ref(null);          // رسائل النجاح
    const emailSent = ref(false);      // حالة إرسال البريد الإلكتروني

    /**
     * معالجة عملية نسيان كلمة المرور
     * 
     * هذه الدالة تقوم بـ:
     * 1. التحقق من صحة البريد الإلكتروني
     * 2. إرسال طلب إعادة تعيين كلمة المرور إلى الخادم
     * 3. عرض رسالة تأكيد الإرسال
     * 4. معالجة الأخطاء في حالة الفشل
     */
    const handleForgotPassword = async () => {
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
        const response = await axios.post('/api/forgot-password', {
          email: form.email
        });

        // في حالة النجاح، عرض رسالة تأكيد الإرسال
        emailSent.value = true;
        success.value = 'تم إرسال رابط إعادة تعيين كلمة المرور بنجاح!';

      } catch (err) {
        // معالجة الأخطاء المختلفة
        if (err.response?.status === 422) {
          // أخطاء التحقق من صحة البيانات
          errors.value = err.response.data.errors;
        } else if (err.response?.status === 404) {
          // البريد الإلكتروني غير موجود
          error.value = 'البريد الإلكتروني غير مسجل في النظام';
        } else if (err.response?.status === 429) {
          // تجاوز الحد المسموح من الطلبات
          error.value = 'تم إرسال العديد من الطلبات. يرجى الانتظار قبل المحاولة مرة أخرى.';
        } else {
          // أخطاء عامة
          error.value = err.response?.data?.message || 'حدث خطأ أثناء إرسال الرابط. يرجى المحاولة مرة أخرى.';
        }
      } finally {
        loading.value = false;
      }
    };

    /**
     * إعادة إرسال رابط إعادة تعيين كلمة المرور
     * 
     * هذه الدالة تسمح للمستخدم بإعادة إرسال الرابط في حالة عدم وصوله
     */
    const resendEmail = async () => {
      resendLoading.value = true;
      error.value = null;

      try {
        // إرسال طلب إعادة الإرسال
        await axios.post('/api/forgot-password', {
          email: form.email,
          resend: true
        });

        success.value = 'تم إعادة إرسال الرابط بنجاح!';

      } catch (err) {
        if (err.response?.status === 429) {
          error.value = 'تم إرسال العديد من الطلبات. يرجى الانتظار قبل المحاولة مرة أخرى.';
        } else {
          error.value = 'حدث خطأ أثناء إعادة الإرسال. يرجى المحاولة مرة أخرى.';
        }
      } finally {
        resendLoading.value = false;
      }
    };

    /**
     * العودة إلى صفحة تسجيل الدخول
     */
    const backToLogin = () => {
      router.push('/login');
    };

    /**
     * التواصل مع الدعم الفني
     */
    const contactSupport = () => {
      // يمكن إضافة منطق التواصل مع الدعم الفني هنا
      // مثل فتح نافذة جديدة أو إرسال بريد إلكتروني
      window.open('mailto:support@thmour.com?subject=مشكلة في إعادة تعيين كلمة المرور', '_blank');
    };

    /**
     * التحقق من صحة البيانات محلياً
     * 
     * هذه الدالة تقوم بـ:
     * 1. التحقق من وجود البريد الإلكتروني
     * 2. التحقق من صحة تنسيق البريد الإلكتروني
     */
    const validateForm = () => {
      const validationErrors = {};

      // التحقق من البريد الإلكتروني
      if (!form.email.trim()) {
        validationErrors.email = ['البريد الإلكتروني مطلوب'];
      } else if (!isValidEmail(form.email)) {
        validationErrors.email = ['تنسيق البريد الإلكتروني غير صحيح'];
      }

      // إذا كانت هناك أخطاء، عرضها وإيقاف الإرسال
      if (Object.keys(validationErrors).length > 0) {
        errors.value = validationErrors;
        return false;
      }

      return true;
    };

    /**
     * التحقق من صحة تنسيق البريد الإلكتروني
     * 
     * @param {string} email - البريد الإلكتروني المراد التحقق منه
     * @returns {boolean} - true إذا كان التنسيق صحيح، false إذا كان غير صحيح
     */
    const isValidEmail = (email) => {
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      return emailRegex.test(email);
    };

    // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
    return {
      form,
      loading,
      resendLoading,
      error,
      errors,
      success,
      emailSent,
      handleForgotPassword,
      resendEmail,
      backToLogin,
      contactSupport
    };
  }
};
</script>

<style scoped>
/* أنماط مكون نسيان كلمة المرور */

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

/* مجموعة الإدخال */
.input-group {
  position: relative;
  display: flex;
  flex-wrap: wrap;
  align-items: stretch;
  width: 100%;
}

.input-group-prepend {
  display: flex;
}

.input-group-text {
  display: flex;
  align-items: center;
  padding: 12px 16px;
  margin-bottom: 0;
  font-size: 16px;
  font-weight: 400;
  line-height: 1.5;
  color: #495057;
  text-align: center;
  white-space: nowrap;
  background-color: #e9ecef;
  border: 2px solid #e1e5e9;
  border-left: none;
  border-radius: 8px 0 0 8px;
}

/* حقول الإدخال */
.form-control {
  flex: 1 1 auto;
  width: 1%;
  min-width: 0;
  padding: 12px 16px;
  border: 2px solid #e1e5e9;
  border-radius: 0 8px 8px 0;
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
  margin: 5px;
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

.btn-outline-primary {
  background-color: transparent;
  color: #2e7d32;
  border: 2px solid #2e7d32;
}

.btn-outline-primary:hover:not(:disabled) {
  background-color: #2e7d32;
  color: white;
  transform: translateY(-2px);
}

.btn-secondary {
  background-color: #6c757d;
  color: white;
}

.btn-secondary:hover:not(:disabled) {
  background-color: #5a6268;
  transform: translateY(-2px);
}

.btn-block {
  display: block;
  width: 100%;
  margin: 0;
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

/* رسالة تأكيد الإرسال */
.email-sent-message {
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

.email-sent-message h3 {
  margin: 0 0 15px 0;
  color: #333;
  font-size: 24px;
  font-weight: 600;
}

.email-sent-message p {
  margin: 10px 0;
  color: #666;
  font-size: 16px;
  line-height: 1.5;
}

.instructions {
  background-color: #f8f9fa;
  padding: 15px;
  border-radius: 8px;
  border-left: 4px solid #2e7d32;
  margin: 20px 0;
  font-size: 14px;
}

.action-buttons {
  margin: 30px 0;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.help-text {
  margin-top: 20px;
  padding: 15px;
  background-color: #e3f2fd;
  border-radius: 8px;
  border-left: 4px solid #2196f3;
}

.help-text p {
  margin: 0;
  color: #1976d2;
  font-size: 14px;
}

.help-text a {
  color: #1976d2;
  text-decoration: none;
  font-weight: 600;
}

.help-text a:hover {
  text-decoration: underline;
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

  .action-buttons {
    flex-direction: column;
  }

  .btn {
    margin: 5px 0;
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

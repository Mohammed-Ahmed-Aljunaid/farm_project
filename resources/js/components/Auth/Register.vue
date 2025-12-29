<template>
  <!-- مكون التسجيل -->
  <div class="auth-container">
    <div class="auth-card">
      <div class="auth-header">
        <h1>ثمور</h1>
        <p>منصة المزارعين الرقمية</p>
        <h2>إنشاء حساب جديد</h2>
      </div>

      <!-- عرض رسائل الخطأ -->
      <div v-if="error" class="alert alert-danger">
        {{ error }}
      </div>

      <!-- عرض رسائل النجاح -->
      <div v-if="success" class="alert alert-success">
        {{ success }}
      </div>

      <!-- نموذج التسجيل -->
      <form @submit.prevent="handleRegister">
        <!-- اسم المستخدم -->
        <div class="form-group">
          <label for="name">الاسم الكامل *</label>
          <input
            type="text"
            id="name"
            v-model="form.name"
            class="form-control"
            :class="{ 'is-invalid': errors.name }"
            placeholder="أدخل اسمك الكامل"
            required
          />
          <div v-if="errors.name" class="invalid-feedback">
            {{ errors.name[0] }}
          </div>
        </div>

        <!-- البريد الإلكتروني -->
        <div class="form-group">
          <label for="email">البريد الإلكتروني *</label>
          <input
            type="email"
            id="email"
            v-model="form.email"
            class="form-control"
            :class="{ 'is-invalid': errors.email }"
            placeholder="أدخل بريدك الإلكتروني"
            required
          />
          <div v-if="errors.email" class="invalid-feedback">
            {{ errors.email[0] }}
          </div>
        </div>

        <!-- رقم الهاتف -->
        <div class="form-group">
          <label for="phone">رقم الهاتف *</label>
          <input
            type="tel"
            id="phone"
            v-model="form.phone"
            class="form-control"
            :class="{ 'is-invalid': errors.phone }"
            placeholder="أدخل رقم هاتفك"
            required
          />
          <div v-if="errors.phone" class="invalid-feedback">
            {{ errors.phone[0] }}
          </div>
        </div>

        <!-- المدينة -->
        <div class="form-group">
          <label for="city">المدينة *</label>
          <select
            id="city"
            v-model="form.city"
            class="form-control"
            :class="{ 'is-invalid': errors.city }"
            required
          >
            <option value="">اختر المدينة</option>
            <option value="صنعاء">صنعاء</option>
            <option value="تعز">تعز</option>
            <option value="صعدة">صعدة</option>
            <option value="إب">إب</option>
            <option value="عمران">عمران</option>
            <option value="ذمار">ذمار</option>
            <option value="عدن">عدن</option>
            <option value="الحديدة">الحديدة</option>
            <option value="المحويت">المحويت</option>
            <option value="الجوف">الجوف</option>
            <option value="أخرى">أخرى</option>
          </select>
          <div v-if="errors.city" class="invalid-feedback">
            {{ errors.city[0] }}
          </div>
        </div>

        <!-- العنوان -->
        <div class="form-group">
          <label for="address">العنوان التفصيلي *</label>
          <textarea
            id="address"
            v-model="form.address"
            class="form-control"
            :class="{ 'is-invalid': errors.address }"
            placeholder="أدخل عنوانك التفصيلي"
            rows="3"
            required
          ></textarea>
          <div v-if="errors.address" class="invalid-feedback">
            {{ errors.address[0] }}
          </div>
        </div>

        <!-- الرقم الوطني (اختياري) -->
        <div class="form-group">
          <label for="national_id">الرقم الوطني</label>
          <input
            type="text"
            id="national_id"
            v-model="form.national_id"
            class="form-control"
            :class="{ 'is-invalid': errors.national_id }"
            placeholder="أدخل الرقم الوطني (اختياري)"
            maxlength="10"
          />
          <div v-if="errors.national_id" class="invalid-feedback">
            {{ errors.national_id[0] }}
          </div>
        </div>

        <!-- نوع المستخدم -->
        <div class="form-group">
          <label for="role">نوع المستخدم *</label>
          <select
            id="role"
            v-model="form.role"
            class="form-control"
            :class="{ 'is-invalid': errors.role }"
            required
          >
            <option value="farmer">مزارع/بائع</option>
            <option value="consultant">استشاري زراعي</option>
            <option value="buyer">مشتري</option>
          </select>
          <div v-if="errors.role" class="invalid-feedback">
            {{ errors.role[0] }}
          </div>
        </div>
        
        <!-- نوع البائع (يظهر فقط للمزارع/البائع) -->
        <div v-if="form.role === 'farmer'" class="form-group">
          <label for="user_type">نوع البائع *</label>
          <select
            id="user_type"
            v-model="form.user_type"
            class="form-control"
            :class="{ 'is-invalid': errors.user_type }"
          >
            <option value="">اختر النوع</option>
            <option value="individual">فرد</option>
            <option value="institution">مؤسسة</option>
          </select>
          <div v-if="errors.user_type" class="invalid-feedback">
            {{ errors.user_type[0] }}
          </div>
        </div>
        
        <!-- اسم المؤسسة (يظهر فقط إذا كان النوع مؤسسة) -->
        <div v-if="form.role === 'farmer' && form.user_type === 'institution'" class="form-group">
          <label for="institution_name">اسم المؤسسة *</label>
          <input
            type="text"
            id="institution_name"
            v-model="form.institution_name"
            class="form-control"
            :class="{ 'is-invalid': errors.institution_name }"
            placeholder="أدخل اسم المؤسسة"
          />
          <div v-if="errors.institution_name" class="invalid-feedback">
            {{ errors.institution_name[0] }}
          </div>
        </div>
        
        <!-- نوع المشتري (يظهر فقط للمشتري) -->
        <div v-if="form.role === 'buyer'" class="form-group">
          <label for="buyer_type">نوع المشتري *</label>
          <select
            id="buyer_type"
            v-model="form.buyer_type"
            class="form-control"
            :class="{ 'is-invalid': errors.buyer_type }"
          >
            <option value="">اختر النوع</option>
            <option value="domestic">داخلي</option>
            <option value="international">خارجي (مستورد)</option>
          </select>
          <div v-if="errors.buyer_type" class="invalid-feedback">
            {{ errors.buyer_type[0] }}
          </div>
        </div>

        <!-- كلمة المرور -->
        <div class="form-group">
          <label for="password">كلمة المرور *</label>
          <div class="password-input">
            <input
              :type="showPassword ? 'text' : 'password'"
              id="password"
              v-model="form.password"
              class="form-control password-field"
              :class="{ 'is-invalid': errors.password }"
              placeholder="أدخل كلمة المرور (8 أحرف على الأقل)"
              required
            />
            <button
              type="button"
              class="password-toggle"
              @click="showPassword = !showPassword"
              title="إظهار/إخفاء كلمة المرور"
            >
              <i :class="showPassword ? 'fas fa-eye-slash' : 'fas fa-eye'"></i>
            </button>
          </div>
          <div v-if="errors.password" class="invalid-feedback">
            {{ errors.password[0] }}
          </div>
        </div>

        <!-- تأكيد كلمة المرور -->
        <div class="form-group">
          <label for="password_confirmation">تأكيد كلمة المرور *</label>
          <div class="password-input">
            <input
              :type="showConfirmPassword ? 'text' : 'password'"
              id="password_confirmation"
              v-model="form.password_confirmation"
              class="form-control password-field"
              :class="{ 'is-invalid': errors.password_confirmation }"
              placeholder="أعد إدخال كلمة المرور"
              required
            />
            <button
              type="button"
              class="password-toggle"
              @click="showConfirmPassword = !showConfirmPassword"
              title="إظهار/إخفاء كلمة المرور"
            >
              <i :class="showConfirmPassword ? 'fas fa-eye-slash' : 'fas fa-eye'"></i>
            </button>
          </div>
          <div v-if="errors.password_confirmation" class="invalid-feedback">
            {{ errors.password_confirmation[0] }}
          </div>
        </div>

        <!-- شروط الاستخدام -->
        <div class="form-group">
          <div class="custom-control custom-checkbox">
            <input
              type="checkbox"
              class="custom-control-input"
              id="terms"
              v-model="form.terms_accepted"
              required
            />
            <label class="custom-control-label" for="terms">
              أوافق على
              <a href="/terms" target="_blank" @click.stop>شروط الاستخدام</a>
              و
              <a href="/privacy" target="_blank" @click.stop>سياسة الخصوصية</a>
            </label>
          </div>
          <div v-if="errors.terms_accepted" class="invalid-feedback d-block">
            {{ errors.terms_accepted[0] }}
          </div>
        </div>

        <!-- زر التسجيل -->
        <div class="form-group">
          <button type="submit" class="btn btn-primary btn-block" :disabled="loading">
            <span v-if="loading">
              <i class="fas fa-spinner fa-spin"></i> جاري إنشاء الحساب...
            </span>
            <span v-else>إنشاء الحساب</span>
          </button>
        </div>

        <!-- روابط إضافية -->
        <div class="auth-links">
          <p>هل لديك حساب بالفعل؟ <router-link to="/login">تسجيل الدخول</router-link></p>
        </div>
      </form>
    </div>
  </div>
</template>

<script>
/**
 * مكون التسجيل
 *
 * هذا المكون مسؤول عن:
 * 1. عرض نموذج التسجيل للمستخدمين الجدد
 * 2. التحقق من صحة البيانات المدخلة
 * 3. إرسال طلب التسجيل إلى الخادم
 * 4. معالجة الاستجابة والتحويل إلى صفحة تسجيل الدخول
 * 5. عرض رسائل الخطأ والنجاح
 */

import { reactive, ref } from 'vue';
import { useAuthStore } from '@/stores/auth';
import { useRouter } from 'vue-router';

export default {
  name: 'Register',

  setup() {
    // استخدام متجر المصادقة للتعامل مع حالة المستخدم
    const authStore = useAuthStore();
    const router = useRouter();

    // نموذج التسجيل - يحتوي على جميع الحقول المطلوبة
    const form = reactive({
      name: '',                    // اسم المستخدم الكامل
      email: '',                   // البريد الإلكتروني
      phone: '',                   // رقم الهاتف
      city: '',                    // المدينة
      address: '',                 // العنوان التفصيلي
      national_id: '',             // الرقم الوطني (اختياري)
      role: '',                    // نوع المستخدم (farmer, consultant, buyer)
      user_type: '',               // نوع البائع (individual, institution) - للمزارع فقط
      buyer_type: '',              // نوع المشتري (domestic, international) - للمشتري فقط
      institution_name: '',        // اسم المؤسسة - إذا كان البائع مؤسسة
      password: '',                // كلمة المرور
      password_confirmation: '',   // تأكيد كلمة المرور
      terms_accepted: false        // قبول شروط الاستخدام
    });

    // حالة التطبيق
    const loading = ref(false);        // حالة التحميل أثناء إرسال الطلب
    const error = ref(null);           // رسائل الخطأ العامة
    const errors = ref({});            // أخطاء التحقق من صحة البيانات
    const success = ref(null);         // رسائل النجاح
    const showPassword = ref(false);   // إظهار/إخفاء كلمة المرور (مخفية افتراضياً)
    const showConfirmPassword = ref(false); // إظهار/إخفاء تأكيد كلمة المرور (مخفية افتراضياً)

    /**
     * معالجة عملية التسجيل
     *
     * هذه الدالة تقوم بـ:
     * 1. التحقق من صحة البيانات المدخلة محلياً
     * 2. إرسال طلب التسجيل إلى الخادم
     * 3. معالجة الاستجابة والتحويل إلى صفحة تسجيل الدخول
     * 4. عرض رسائل الخطأ في حالة الفشل
     */
    const handleRegister = async () => {
      // إعادة تعيين رسائل الخطأ والنجاح
      error.value = null;
      errors.value = {};
      success.value = null;

      // التحقق من صحة البيانات محلياً قبل الإرسال
      if (!validateForm()) {
        return;
      }

      loading.value = true;

      try {
        // إرسال طلب التسجيل إلى الخادم
        const response = await authStore.register(form);

        // في حالة النجاح، عرض رسالة نجاح والتحويل إلى الصفحة المناسبة
        success.value = 'تم إنشاء الحساب بنجاح! جاري توجيهك...';

        // تحديد الصفحة المناسبة حسب نوع المستخدم
        let redirectPath = '/';
        
        switch (form.role) {
          case 'admin':
            redirectPath = '/';
            break;
          case 'farmer':
            redirectPath = '/farmers';
            break;
          case 'consultant':
            redirectPath = '/consultant-reports';
            break;
          case 'buyer': // تغيير من 'user'
            redirectPath = '/';
            break;
          default:
            redirectPath = '/';
        }

        // الانتظار قليلاً ثم التحويل إلى الصفحة المناسبة
        setTimeout(() => {
          router.push(redirectPath);
        }, 2000);

      } catch (err) {
        // معالجة الأخطاء المختلفة
        if (err.response?.status === 422) {
          // أخطاء التحقق من صحة البيانات
          errors.value = err.response.data.errors;
        } else if (err.response?.status === 409) {
          // خطأ في حالة وجود مستخدم بنفس البريد الإلكتروني أو الهاتف
          error.value = 'البريد الإلكتروني أو رقم الهاتف مستخدم بالفعل';
        } else {
          // أخطاء عامة
          error.value = err.message || 'حدث خطأ أثناء إنشاء الحساب. يرجى المحاولة مرة أخرى.';
        }
      } finally {
        loading.value = false;
      }
    };

    const validateForm = () => {
      const validationErrors = {};

      // التحقق من الاسم
      if (!form.name.trim()) {
        validationErrors.name = ['الاسم مطلوب'];
      }

      // التحقق من البريد الإلكتروني
      if (!form.email.trim()) {
        validationErrors.email = ['البريد الإلكتروني مطلوب'];
      } else if (!isValidEmail(form.email)) {
        validationErrors.email = ['تنسيق البريد الإلكتروني غير صحيح'];
      }

      // التحقق من رقم الهاتف
      if (!form.phone.trim()) {
        validationErrors.phone = ['رقم الهاتف مطلوب'];
      } else if (!isValidPhone(form.phone)) {
        validationErrors.phone = ['تنسيق رقم الهاتف غير صحيح'];
      }

      // التحقق من المدينة
      if (!form.city) {
        validationErrors.city = ['المدينة مطلوبة'];
      }

      // التحقق من العنوان
      if (!form.address.trim()) {
        validationErrors.address = ['العنوان مطلوب'];
      }

      // التحقق من نوع المستخدم
      if (!form.role) {
        validationErrors.role = ['نوع المستخدم مطلوب'];
      }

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

      // التحقق من قبول شروط الاستخدام
      if (!form.terms_accepted) {
        validationErrors.terms_accepted = ['يجب قبول شروط الاستخدام'];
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

    /**
     * التحقق من صحة تنسيق رقم الهاتف السعودي
     *
     * @param {string} phone - رقم الهاتف المراد التحقق منه
     * @returns {boolean} - true إذا كان التنسيق صحيح، false إذا كان غير صحيح
     */
    const isValidPhone = (phone) => {
      // إزالة المسافات والرموز
      const cleanPhone = phone.replace(/[\s\-\(\)]/g, '');
      // التحقق من أن الرقم يبدأ بـ07 أو 7 ويحتوي على 9 أو 10 أرقام
      const phoneRegex = /^(07|7)[0-9]{8,9}$/;
      return phoneRegex.test(cleanPhone);
    };

    // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
    return {
      form,
      loading,
      error,
      errors,
      success,
      showPassword,
      showConfirmPassword,
      handleRegister
    };
  }
};
</script>

<style scoped>
/* أنماط مكون التسجيل */

/* الحاوي الرئيسي */
.auth-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background: linear-gradient(135deg, #739483 0%, #117408 100%);
  padding: 20px;
}

/* بطاقة التسجيل  */
/* #667eea 0%, #764ba2 */
.auth-card {
  width: 100%;
  max-width: 500px;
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

/* حقل كلمة المرور مع زر الإظهار/الإخفاء */
.password-input {
  position: relative;
  display: flex;
  align-items: center;
}

.password-field {
  padding-left: 45px !important; /* مساحة للزر */
}

.password-toggle {
  position: absolute;
  left: 12px; /* تغيير من right إلى left */
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  color: #666;
  cursor: pointer;
  font-size: 18px;
  padding: 8px;
  transition: all 0.3s ease;
  z-index: 10;
}

.password-toggle:hover {
  color: #2e7d32;
  transform: translateY(-50%) scale(1.1);
}

.password-toggle:focus {
  outline: 2px solid #2e7d32;
  outline-offset: 2px;
  border-radius: 4px;
}

/* مربع الاختيار */
.custom-control {
  position: relative;
  display: block;
  padding-right: 28px;
  min-height: 24px;
}

.custom-control-input {
  position: absolute;
  z-index: -1;
  opacity: 0;
}

.custom-control-label {
  position: relative;
  margin-bottom: 0;
  color: #333;
  font-size: 14px;
  line-height: 1.8;
  cursor: pointer; /* جعل المؤشر pointer */
  user-select: none;
  padding-top: 2px;
}

.custom-control-label::before {
  content: "";
  position: absolute;
  top: 3px;
  right: -28px;
  display: block;
  width: 18px;
  height: 18px;
  pointer-events: all; /* تغيير من none */
  background-color: #fff;
  border: 2px solid #e1e5e9;
  border-radius: 0.25rem;
  transition: all 0.3s ease;
  cursor: pointer;
}

.custom-control-label::after {
  content: "";
  position: absolute;
  top: 3px;
  right: -28px;
  display: block;
  width: 18px;
  height: 18px;
  background-repeat: no-repeat;
  background-position: center;
  background-size: 50% 50%;
}

.custom-control-input:checked ~ .custom-control-label::before {
  color: #fff;
  border-color: #2e7d32;
  background-color: #2e7d32;
  box-shadow: 0 0 0 2px rgba(46, 125, 50, 0.1);
}

.custom-control-input:checked ~ .custom-control-label::after {
  background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 8 8'%3e%3cpath fill='%23fff' d='m6.564.75-3.59 3.612-1.538-1.55L0 4.26 2.974 7.25 8 2.193z'/%3e%3c/svg%3e");
}

.custom-control-label:hover::before {
  border-color: #2e7d32;
}

.custom-control-input:focus ~ .custom-control-label::before {
  box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.2);
}

.custom-control-label a {
  color: #2e7d32;
  text-decoration: none;
  font-weight: 600;
}

.custom-control-label a:hover {
  text-decoration: underline;
  color: #1b5e20;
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
  margin: 0;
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

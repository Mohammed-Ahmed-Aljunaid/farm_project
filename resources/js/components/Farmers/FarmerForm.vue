<template>
  <!-- مكون نموذج المزارع -->
  <div class="farmer-form-container">
    <!-- رسائل التنبيه -->
    <div v-if="error" class="alert alert-danger">
      <i class="fas fa-exclamation-triangle"></i>
      {{ error }}
    </div>

    <!-- نموذج البيانات -->
    <form @submit.prevent="handleSubmit" class="farmer-form">
      <div class="row">
        <!-- المعلومات الشخصية -->
        <div class="col-md-6">
          <div class="form-section">
            <h4 class="section-title">
              <i class="fas fa-user"></i>
              المعلومات الشخصية
            </h4>

            <!-- الاسم الكامل -->
            <div class="form-group">
              <label for="name" class="form-label">
                الاسم الكامل *
                <span class="required-indicator">*</span>
              </label>
              <input
                type="text"
                id="name"
                v-model="form.name"
                class="form-control"
                :class="{ 'is-invalid': errors.name }"
                placeholder="أدخل الاسم الكامل للمزارع"
                required
                maxlength="100"
              />
              <div v-if="errors.name" class="invalid-feedback">
                {{ errors.name[0] }}
              </div>
            </div>

            <!-- البريد الإلكتروني -->
            <div class="form-group">
              <label for="email" class="form-label">
                البريد الإلكتروني *
                <span class="required-indicator">*</span>
              </label>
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
                  placeholder="أدخل البريد الإلكتروني"
                  required
                  maxlength="100"
                />
              </div>
              <div v-if="errors.email" class="invalid-feedback">
                {{ errors.email[0] }}
              </div>
            </div>

            <!-- رقم الهاتف -->
            <div class="form-group">
              <label for="phone" class="form-label">
                رقم الهاتف *
                <span class="required-indicator">*</span>
              </label>
              <div class="input-group">
                <div class="input-group-prepend">
                  <span class="input-group-text">
                    <i class="fas fa-phone"></i>
                  </span>
                </div>
                <input
                  type="tel"
                  id="phone"
                  v-model="form.phone"
                  class="form-control"
                  :class="{ 'is-invalid': errors.phone }"
                  placeholder="05xxxxxxxx"
                  required
                  maxlength="10"
                />
              </div>
              <div v-if="errors.phone" class="invalid-feedback">
                {{ errors.phone[0] }}
              </div>
            </div>

            <!-- الرقم الوطني -->
            <div class="form-group">
              <label for="national_id" class="form-label">
                الرقم الوطني
                <span class="optional-indicator">(اختياري)</span>
              </label>
              <div class="input-group">
                <div class="input-group-prepend">
                  <span class="input-group-text">
                    <i class="fas fa-id-card"></i>
                  </span>
                </div>
                <input
                  type="text"
                  id="national_id"
                  v-model="form.national_id"
                  class="form-control"
                  :class="{ 'is-invalid': errors.national_id }"
                  placeholder="أدخل الرقم الوطني"
                  maxlength="10"
                />
              </div>
              <div v-if="errors.national_id" class="invalid-feedback">
                {{ errors.national_id[0] }}
              </div>
            </div>
          </div>
        </div>

        <!-- معلومات الموقع -->
        <div class="col-md-6">
          <div class="form-section">
            <h4 class="section-title">
              <i class="fas fa-map-marker-alt"></i>
              معلومات الموقع
            </h4>

            <!-- المدينة -->
            <div class="form-group">
              <label for="city" class="form-label">
                المدينة *
                <span class="required-indicator">*</span>
              </label>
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

            <!-- العنوان التفصيلي -->
            <div class="form-group">
              <label for="address" class="form-label">
                العنوان التفصيلي *
                <span class="required-indicator">*</span>
              </label>
              <textarea
                id="address"
                v-model="form.address"
                class="form-control"
                :class="{ 'is-invalid': errors.address }"
                placeholder="أدخل العنوان التفصيلي"
                rows="3"
                required
                maxlength="500"
              ></textarea>
              <div v-if="errors.address" class="invalid-feedback">
                {{ errors.address[0] }}
              </div>
              <small class="form-text text-muted">
                {{ form.address.length }}/500 حرف
              </small>
            </div>

            <!-- الإحداثيات (اختياري) -->
            <div class="row">
              <div class="col-md-6">
                <div class="form-group">
                  <label for="latitude" class="form-label">
                    خط العرض
                    <span class="optional-indicator">(اختياري)</span>
                  </label>
                  <input
                    type="number"
                    id="latitude"
                    v-model="form.latitude"
                    class="form-control"
                    :class="{ 'is-invalid': errors.latitude }"
                    placeholder="24.7136"
                    step="0.000001"
                    min="-90"
                    max="90"
                  />
                  <div v-if="errors.latitude" class="invalid-feedback">
                    {{ errors.latitude[0] }}
                  </div>
                </div>
              </div>
              <div class="col-md-6">
                <div class="form-group">
                  <label for="longitude" class="form-label">
                    خط الطول
                    <span class="optional-indicator">(اختياري)</span>
                  </label>
                  <input
                    type="number"
                    id="longitude"
                    v-model="form.longitude"
                    class="form-control"
                    :class="{ 'is-invalid': errors.longitude }"
                    placeholder="46.6753"
                    step="0.000001"
                    min="-180"
                    max="180"
                  />
                  <div v-if="errors.longitude" class="invalid-feedback">
                    {{ errors.longitude[0] }}
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- معلومات إضافية -->
      <div class="row">
        <div class="col-md-12">
          <div class="form-section">
            <h4 class="section-title">
              <i class="fas fa-info-circle"></i>
              معلومات إضافية
            </h4>

            <div class="row">
              <!-- سنوات الخبرة -->
              <div class="col-md-4">
                <div class="form-group">
                  <label for="experience_years" class="form-label">
                    سنوات الخبرة
                    <span class="optional-indicator">(اختياري)</span>
                  </label>
                  <input
                    type="number"
                    id="experience_years"
                    v-model="form.experience_years"
                    class="form-control"
                    :class="{ 'is-invalid': errors.experience_years }"
                    placeholder="0"
                    min="0"
                    max="50"
                  />
                  <div v-if="errors.experience_years" class="invalid-feedback">
                    {{ errors.experience_years[0] }}
                  </div>
                </div>
              </div>

              <!-- نوع الزراعة -->
              <div class="col-md-4">
                <div class="form-group">
                  <label for="farming_type" class="form-label">
                    نوع الزراعة
                    <span class="optional-indicator">(اختياري)</span>
                  </label>
                  <select
                    id="farming_type"
                    v-model="form.farming_type"
                    class="form-control"
                    :class="{ 'is-invalid': errors.farming_type }"
                  >
                    <option value="">اختر نوع الزراعة</option>
                    <option value="تقليدية">زراعة تقليدية</option>
                    <option value="عضوية">زراعة عضوية</option>
                    <option value="مائية">زراعة مائية</option>
                    <option value="دفيئة">زراعة دفيئة</option>
                    <option value="مختلطة">زراعة مختلطة</option>
                  </select>
                  <div v-if="errors.farming_type" class="invalid-feedback">
                    {{ errors.farming_type[0] }}
                  </div>
                </div>
              </div>

              <!-- الحالة -->
              <div class="col-md-4">
                <div class="form-group">
                  <label for="is_active" class="form-label">
                    الحالة
                    <span class="required-indicator">*</span>
                  </label>
                  <div class="custom-control custom-switch">
                    <input
                      type="checkbox"
                      class="custom-control-input"
                      id="is_active"
                      v-model="form.is_active"
                    />
                    <label class="custom-control-label" for="is_active">
                      {{ form.is_active ? 'نشط' : 'غير نشط' }}
                    </label>
                  </div>
                </div>
              </div>
            </div>

            <!-- ملاحظات -->
            <div class="form-group">
              <label for="notes" class="form-label">
                ملاحظات إضافية
                <span class="optional-indicator">(اختياري)</span>
              </label>
              <textarea
                id="notes"
                v-model="form.notes"
                class="form-control"
                :class="{ 'is-invalid': errors.notes }"
                placeholder="أي ملاحظات إضافية حول المزارع..."
                rows="3"
                maxlength="1000"
              ></textarea>
              <div v-if="errors.notes" class="invalid-feedback">
                {{ errors.notes[0] }}
              </div>
              <small class="form-text text-muted">
                {{ form.notes.length }}/1000 حرف
              </small>
            </div>
          </div>
        </div>
      </div>

      <!-- أزرار الإجراءات -->
      <div class="form-actions">
        <div class="row">
          <div class="col-md-6">
            <button
              type="button"
              class="btn btn-secondary btn-block"
              @click="cancelForm"
              :disabled="loading"
            >
              <i class="fas fa-times"></i>
              إلغاء
            </button>
          </div>
          <div class="col-md-6">
            <button
              type="submit"
              class="btn btn-primary btn-block"
              :disabled="loading || !isFormValid"
            >
              <span v-if="loading">
                <i class="fas fa-spinner fa-spin"></i>
                {{ isEditing ? 'جاري التحديث...' : 'جاري الحفظ...' }}
              </span>
              <span v-else>
                <i :class="isEditing ? 'fas fa-save' : 'fas fa-plus'"></i>
                {{ isEditing ? 'تحديث المزارع' : 'إضافة المزارع' }}
              </span>
            </button>
          </div>
        </div>
      </div>
    </form>
  </div>
</template>

<script>
/**
 * مكون نموذج المزارع
 *
 * هذا المكون مسؤول عن:
 * 1. عرض نموذج إضافة مزارع جديد
 * 2. عرض نموذج تعديل مزارع موجود
 * 3. التحقق من صحة البيانات المدخلة
 * 4. إرسال البيانات إلى الخادم
 * 5. معالجة الاستجابة والأخطاء
 * 6. إشعار المكون الأب بنجاح العملية أو فشلها
 */

import { reactive, ref, computed, watch, onMounted } from 'vue';
import { useFarmersStore } from '@/stores/farmers';

export default {
  name: 'FarmerForm',

  props: {
    // بيانات المزارع للتعديل (اختياري)
    farmer: {
      type: Object,
      default: null
    },
    // حالة التعديل
    isEditing: {
      type: Boolean,
      default: false
    }
  },

  emits: ['saved', 'error', 'cancel'],

  setup(props, { emit }) {
    // استخدام متجر المزارعين
    const farmersStore = useFarmersStore();

    // حالة التطبيق
    const loading = ref(false);       // حالة التحميل
    const error = ref(null);          // رسائل الخطأ
    const errors = ref({});           // أخطاء التحقق من صحة البيانات

    // نموذج البيانات
    const form = reactive({
      name: '',                    // الاسم الكامل
      email: '',                   // البريد الإلكتروني
      phone: '',                   // رقم الهاتف
      national_id: '',             // الرقم الوطني
      city: '',                    // المدينة
      address: '',                 // العنوان التفصيلي
      latitude: null,              // خط العرض
      longitude: null,             // خط الطول
      experience_years: null,      // سنوات الخبرة
      farming_type: '',           // نوع الزراعة
      is_active: true,            // الحالة (نشط/غير نشط)
      notes: ''                   // ملاحظات إضافية
    });

    /**
     * التحقق من صحة النموذج للسماح بالإرسال
     */
    const isFormValid = computed(() => {
      return form.name.trim() &&
             form.email.trim() &&
             form.phone.trim() &&
             form.city &&
             form.address.trim();
    });

    /**
     * ملء النموذج ببيانات المزارع المحدد للتعديل
     */
    const populateForm = () => {
      if (props.farmer) {
        Object.assign(form, {
          name: props.farmer.name || '',
          email: props.farmer.email || '',
          phone: props.farmer.phone || '',
          national_id: props.farmer.national_id || '',
          city: props.farmer.city || '',
          address: props.farmer.address || '',
          latitude: props.farmer.latitude || null,
          longitude: props.farmer.longitude || null,
          experience_years: props.farmer.experience_years || null,
          farming_type: props.farmer.farming_type || '',
          is_active: props.farmer.is_active !== undefined ? props.farmer.is_active : true,
          notes: props.farmer.notes || ''
        });
      }
    };

    /**
     * معالجة إرسال النموذج
     *
     * هذه الدالة تقوم بـ:
     * 1. التحقق من صحة البيانات محلياً
     * 2. إرسال البيانات إلى الخادم
     * 3. معالجة الاستجابة
     * 4. إشعار المكون الأب بالنتيجة
     */
    const handleSubmit = async () => {
      // إعادة تعيين رسائل الخطأ
      error.value = null;
      errors.value = {};

      // التحقق من صحة البيانات محلياً
      if (!validateForm()) {
        return;
      }

      loading.value = true;

      try {
        // إعداد البيانات للإرسال
        const farmerData = {
          name: form.name.trim(),
          email: form.email.trim(),
          phone: form.phone.trim(),
          national_id: form.national_id.trim() || null,
          city: form.city,
          address: form.address.trim(),
          latitude: form.latitude ? parseFloat(form.latitude) : null,
          longitude: form.longitude ? parseFloat(form.longitude) : null,
          experience_years: form.experience_years ? parseInt(form.experience_years) : null,
          farming_type: form.farming_type || null,
          is_active: form.is_active,
          notes: form.notes.trim() || null
        };

        // إرسال البيانات إلى الخادم
        if (props.isEditing) {
          await farmersStore.updateFarmer(props.farmer.id, farmerData);
        } else {
          await farmersStore.createFarmer(farmerData);
        }

        // إشعار المكون الأب بالنجاح
        emit('saved');

      } catch (err) {
        // معالجة الأخطاء
        if (err.response?.status === 422) {
          // أخطاء التحقق من صحة البيانات
          errors.value = err.response.data.errors;
        } else if (err.response?.status === 409) {
          // خطأ في حالة وجود مزارع بنفس البريد الإلكتروني أو الهاتف
          error.value = 'البريد الإلكتروني أو رقم الهاتف مستخدم بالفعل';
        } else {
          // أخطاء عامة
          error.value = farmersStore.getError || 'حدث خطأ أثناء حفظ بيانات المزارع';
        }

        // إشعار المكون الأب بالخطأ
        emit('error', error.value);

      } finally {
        loading.value = false;
      }
    };

    /**
     * التحقق من صحة البيانات محلياً
     *
     * هذه الدالة تقوم بـ:
     * 1. التحقق من أن جميع الحقول المطلوبة مملوءة
     * 2. التحقق من صحة تنسيق البريد الإلكتروني
     * 3. التحقق من صحة تنسيق رقم الهاتف
     * 4. التحقق من صحة الإحداثيات
     */
    const validateForm = () => {
      const validationErrors = {};

      // التحقق من الاسم
      if (!form.name.trim()) {
        validationErrors.name = ['الاسم مطلوب'];
      } else if (form.name.trim().length < 2) {
        validationErrors.name = ['الاسم يجب أن يكون حرفين على الأقل'];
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
      } else if (form.address.trim().length < 10) {
        validationErrors.address = ['العنوان يجب أن يكون 10 أحرف على الأقل'];
      }

      // التحقق من الإحداثيات
      if (form.latitude && (form.latitude < -90 || form.latitude > 90)) {
        validationErrors.latitude = ['خط العرض يجب أن يكون بين -90 و 90'];
      }

      if (form.longitude && (form.longitude < -180 || form.longitude > 180)) {
        validationErrors.longitude = ['خط الطول يجب أن يكون بين -180 و 180'];
      }

      // التحقق من سنوات الخبرة
      if (form.experience_years && (form.experience_years < 0 || form.experience_years > 50)) {
        validationErrors.experience_years = ['سنوات الخبرة يجب أن تكون بين 0 و 50'];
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
      // التحقق من أن الرقم يبدأ بـ 05 أو 5 ويحتوي على 9 أو 10 أرقام
      const phoneRegex = /^(05|5)[0-9]{8,9}$/;
      return phoneRegex.test(cleanPhone);
    };

    /**
     * إلغاء النموذج
     */
    const cancelForm = () => {
      emit('cancel');
    };

    // مراقبة تغيير بيانات المزارع المحدد
    watch(() => props.farmer, () => {
      populateForm();
    }, { immediate: true });

    // ملء النموذج عند تحميل المكون
    onMounted(() => {
      populateForm();
    });

    // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
    return {
      form,
      loading,
      error,
      errors,
      isFormValid,
      handleSubmit,
      cancelForm
    };
  }
};
</script>

<style scoped>
/* أنماط مكون نموذج المزارع */

.farmer-form-container {
  padding: 20px;
}

/* النموذج */
.farmer-form {
  background-color: white;
  border-radius: 12px;
  padding: 30px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

/* أقسام النموذج */
.form-section {
  margin-bottom: 30px;
  padding: 20px;
  background-color: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #2e7d32;
}

.section-title {
  margin: 0 0 20px 0;
  color: #2e7d32;
  font-size: 18px;
  font-weight: 600;
  display: flex;
  align-items: center;
}

.section-title i {
  margin-left: 10px;
  font-size: 16px;
}

/* مجموعات النماذج */
.form-group {
  margin-bottom: 20px;
}

.form-label {
  display: block;
  margin-bottom: 8px;
  color: #333;
  font-weight: 600;
  font-size: 14px;
}

.required-indicator {
  color: #dc3545;
  font-weight: bold;
}

.optional-indicator {
  color: #6c757d;
  font-weight: normal;
  font-size: 12px;
}

/* حقول الإدخال */
.form-control {
  width: 100%;
  padding: 12px 16px;
  border: 2px solid #e1e5e9;
  border-radius: 8px;
  font-size: 16px;
  transition: all 0.3s ease;
  background-color: white;
}

.form-control:focus {
  border-color: #2e7d32;
  box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.1);
  outline: none;
}

.form-control.is-invalid {
  border-color: #dc3545;
  background-color: #fff5f5;
}

/* مجموعة الإدخال */
.input-group-prepend .input-group-text {
  background-color: #f8f9fa;
  border-color: #e1e5e9;
  color: #666;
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

/* مربع الاختيار */
.custom-control {
  position: relative;
  display: block;
  padding-right: 25px;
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
  line-height: 1.5;
}

.custom-control-label::before {
  content: "";
  position: absolute;
  top: 0.25rem;
  right: -25px;
  display: block;
  width: 1rem;
  height: 1rem;
  pointer-events: none;
  background-color: #fff;
  border: 2px solid #e1e5e9;
  border-radius: 0.25rem;
}

.custom-control-input:checked ~ .custom-control-label::before {
  color: #fff;
  border-color: #2e7d32;
  background-color: #2e7d32;
}

.custom-control-input:checked ~ .custom-control-label::after {
  background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 8 8'%3e%3cpath fill='%23fff' d='m6.564.75-3.59 3.612-1.538-1.55L0 4.26 2.974 7.25 8 2.193z'/%3e%3c/svg%3e");
}

/* نص المساعدة */
.form-text {
  margin-top: 5px;
  font-size: 12px;
  color: #6c757d;
}

/* أزرار الإجراءات */
.form-actions {
  margin-top: 30px;
  padding-top: 20px;
  border-top: 1px solid #e9ecef;
}

.btn {
  display: inline-block;
  padding: 12px 24px;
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
}

.btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  transform: none;
}

/* التنبيهات */
.alert {
  margin-bottom: 20px;
  border-radius: 8px;
  border: none;
  padding: 15px 20px;
}

.alert-danger {
  background-color: #f8d7da;
  color: #721c24;
}

.alert i {
  margin-left: 8px;
}

/* التجاوب مع الشاشات الصغيرة */
@media (max-width: 768px) {
  .farmer-form {
    padding: 20px;
  }

  .form-section {
    padding: 15px;
  }

  .form-actions .row {
    flex-direction: column;
    gap: 10px;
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
  animation: fadeInUp 0.3s ease-out;
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>

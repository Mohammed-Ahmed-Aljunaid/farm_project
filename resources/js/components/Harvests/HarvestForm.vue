<template>
    <div class="agricultural-form-container">
      <!-- رسائل التنبيه -->
      <div v-if="error" class="error-container">
        <i class="fas fa-exclamation-triangle error-icon"></i>
        <p class="error-text">{{ error }}</p>
      </div>

      <!-- نموذج البيانات -->
      <form @submit.prevent="handleSubmit" class="agricultural-form">
        <div class="form-grid">
          <!-- المعلومات الأساسية -->
          <div class="form-section">
            <div class="section-header">
              <i class="fas fa-leaf section-icon"></i>
              <h3 class="section-title">المعلومات الأساسية</h3>
            </div>

            <!-- اسم المحصول -->
            <div class="form-group">
              <label for="name" class="form-label">
                اسم المحصول *
                <span class="required-indicator">*</span>
              </label>
              <div class="input-container">
                <i class="fas fa-leaf input-icon"></i>
                <input
                  type="text"
                  id="name"
                  v-model="form.name"
                  class="form-input"
                  :class="{ 'is-invalid': errors.name }"
                  placeholder="أدخل اسم المحصول"
                  required
                  maxlength="100"
                />
              </div>
              <div v-if="errors.name" class="invalid-feedback">
                {{ errors.name[0] }}
              </div>
            </div>

            <!-- وصف المحصول -->
            <div class="form-group">
              <label for="description" class="form-label">
                وصف المحصول
                <span class="optional-indicator">(اختياري)</span>
              </label>
              <div class="input-container">
                <i class="fas fa-align-left input-icon"></i>
                <textarea
                  id="description"
                  v-model="form.description"
                  class="form-input"
                  :class="{ 'is-invalid': errors.description }"
                  placeholder="أدخل وصف المحصول..."
                  rows="3"
                  maxlength="500"
                ></textarea>
              </div>
              <div v-if="errors.description" class="invalid-feedback">
                {{ errors.description[0] }}
              </div>
              <small class="form-text">
                {{ form.description.length }}/500 حرف
              </small>
            </div>

            <!-- نوع المحصول -->
            <div class="form-group">
              <label for="type" class="form-label">
                نوع المحصول *
                <span class="required-indicator">*</span>
              </label>
              <div class="input-container">
                <i class="fas fa-tags input-icon"></i>
                <select
                  id="type"
                  v-model="form.type"
                  class="form-input"
                  :class="{ 'is-invalid': errors.type }"
                  required
                >
                  <option value="">اختر نوع المحصول</option>
                  <option value="خضروات">خضروات</option>
                  <option value="فواكه">فواكه</option>
                  <option value="حبوب">حبوب</option>
                  <option value="أعشاب">أعشاب</option>
                  <option value="أخرى">أخرى</option>
                </select>
              </div>
              <div v-if="errors.type" class="invalid-feedback">
                {{ errors.type[0] }}
              </div>
            </div>

            <!-- المزرعة -->
            <div class="form-group">
              <label for="farm_id" class="form-label">
                المزرعة *
                <span class="required-indicator">*</span>
              </label>
              <div class="input-container">
                <i class="fas fa-seedling input-icon"></i>
                <select
                  id="farm_id"
                  v-model="form.farm_id"
                  class="form-input"
                  :class="{ 'is-invalid': errors.farm_id }"
                  required
                >
                  <option value="">اختر المزرعة</option>
                  <option v-for="farm in farms" :key="farm.id" :value="farm.id">
                    {{ farm.crop }} - {{ farm.farmer.name }}
                  </option>
                </select>
              </div>
              <div v-if="errors.farm_id" class="invalid-feedback">
                {{ errors.farm_id[0] }}
              </div>
            </div>
          </div>

          <!-- معلومات الكمية والتاريخ -->
          <div class="form-section">
            <div class="section-header">
              <i class="fas fa-chart-bar section-icon"></i>
              <h3 class="section-title">معلومات الكمية والتاريخ</h3>
            </div>

            <!-- الكمية -->
            <div class="form-group">
              <label for="quantity" class="form-label">
                الكمية *
                <span class="required-indicator">*</span>
              </label>
              <div class="quantity-container">
                <div class="input-container">
                  <i class="fas fa-weight input-icon"></i>
                  <input
                    type="number"
                    id="quantity"
                    v-model="form.quantity"
                    class="form-input"
                    :class="{ 'is-invalid': errors.quantity }"
                    placeholder="0"
                    min="0"
                    step="0.01"
                    required
                  />
                </div>
                <div class="input-container">
                  <select
                    v-model="form.unit"
                    class="form-input"
                    :class="{ 'is-invalid': errors.unit }"
                    required
                  >
                    <option value="">الوحدة</option>
                    <option value="كيلوغرام">كيلوغرام</option>
                    <option value="طن">طن</option>
                    <option value="صندوق">صندوق</option>
                    <option value="كيس">كيس</option>
                    <option value="قطعة">قطعة</option>
                    <option value="لتر">لتر</option>
                    <option value="متر مكعب">متر مكعب</option>
                  </select>
                </div>
              </div>
              <div v-if="errors.quantity" class="invalid-feedback">
                {{ errors.quantity[0] }}
              </div>
              <div v-if="errors.unit" class="invalid-feedback">
                {{ errors.unit[0] }}
              </div>
            </div>

            <!-- تاريخ الحصاد -->
            <div class="form-group">
              <label for="harvest_date" class="form-label">
                تاريخ الحصاد *
                <span class="required-indicator">*</span>
              </label>
              <div class="input-container">
                <i class="fas fa-calendar input-icon"></i>
                <input
                  type="date"
                  id="harvest_date"
                  v-model="form.harvest_date"
                  class="form-input"
                  :class="{ 'is-invalid': errors.harvest_date }"
                  required
                />
              </div>
              <div v-if="errors.harvest_date" class="invalid-feedback">
                {{ errors.harvest_date[0] }}
              </div>
            </div>

            <!-- تاريخ انتهاء الصلاحية -->
            <div class="form-group">
              <label for="expiry_date" class="form-label">
                تاريخ انتهاء الصلاحية
                <span class="optional-indicator">(اختياري)</span>
              </label>
              <div class="input-container">
                <i class="fas fa-calendar-times input-icon"></i>
                <input
                  type="date"
                  id="expiry_date"
                  v-model="form.expiry_date"
                  class="form-input"
                  :class="{ 'is-invalid': errors.expiry_date }"
                />
              </div>
              <div v-if="errors.expiry_date" class="invalid-feedback">
                {{ errors.expiry_date[0] }}
              </div>
            </div>

            <!-- السعر المتوقع -->
            <div class="form-group">
              <label for="expected_price" class="form-label">
                السعر المتوقع (ريال)
                <span class="optional-indicator">(اختياري)</span>
              </label>
              <div class="input-container">
                <i class="fas fa-money-bill-wave input-icon"></i>
                <input
                  type="number"
                  id="expected_price"
                  v-model="form.expected_price"
                  class="form-input"
                  :class="{ 'is-invalid': errors.expected_price }"
                  placeholder="0.00"
                  min="0"
                  step="0.01"
                />
              </div>
              <div v-if="errors.expected_price" class="invalid-feedback">
                {{ errors.expected_price[0] }}
              </div>
            </div>
          </div>
        </div>

        <!-- معلومات إضافية -->
        <div class="form-section full-width">
          <div class="section-header">
            <i class="fas fa-info-circle section-icon"></i>
            <h3 class="section-title">معلومات إضافية</h3>
          </div>

          <div class="form-row">
            <!-- جودة المحصول -->
            <div class="form-group">
              <label for="quality" class="form-label">
                جودة المحصول
                <span class="optional-indicator">(اختياري)</span>
              </label>
              <div class="input-container">
                <i class="fas fa-star input-icon"></i>
                <select
                  id="quality"
                  v-model="form.quality"
                  class="form-input"
                  :class="{ 'is-invalid': errors.quality }"
                >
                  <option value="">اختر الجودة</option>
                  <option value="ممتاز">ممتاز</option>
                  <option value="جيد">جيد</option>
                  <option value="متوسط">متوسط</option>
                  <option value="ضعيف">ضعيف</option>
                </select>
              </div>
              <div v-if="errors.quality" class="invalid-feedback">
                {{ errors.quality[0] }}
              </div>
            </div>

            <!-- طريقة الزراعة -->
            <div class="form-group">
              <label for="farming_method" class="form-label">
                طريقة الزراعة
                <span class="optional-indicator">(اختياري)</span>
              </label>
              <div class="input-container">
                <i class="fas fa-tractor input-icon"></i>
                <select
                  id="farming_method"
                  v-model="form.farming_method"
                  class="form-input"
                  :class="{ 'is-invalid': errors.farming_method }"
                >
                  <option value="">اختر طريقة الزراعة</option>
                  <option value="تقليدية">زراعة تقليدية</option>
                  <option value="عضوية">زراعة عضوية</option>
                  <option value="مائية">زراعة مائية</option>
                  <option value="دفيئة">زراعة دفيئة</option>
                </select>
              </div>
              <div v-if="errors.farming_method" class="invalid-feedback">
                {{ errors.farming_method[0] }}
              </div>
            </div>

            <!-- الحالة -->
            <div class="form-group">
              <label class="switch-label">
                <span>الحالة</span>
                <div class="switch-container">
                  <label class="switch">
                    <input type="checkbox" v-model="form.is_active">
                    <span class="slider round"></span>
                  </label>
                  <span class="switch-text">{{ form.is_active ? 'نشط' : 'غير نشط' }}</span>
                </div>
              </label>
            </div>
          </div>

          <!-- ملاحظات -->
          <div class="form-group">
            <label for="notes" class="form-label">
              ملاحظات إضافية
              <span class="optional-indicator">(اختياري)</span>
            </label>
            <div class="input-container">
              <i class="fas fa-sticky-note input-icon"></i>
              <textarea
                id="notes"
                v-model="form.notes"
                class="form-input"
                :class="{ 'is-invalid': errors.notes }"
                placeholder="أي ملاحظات إضافية حول المحصول..."
                rows="3"
                maxlength="1000"
              ></textarea>
            </div>
            <div v-if="errors.notes" class="invalid-feedback">
              {{ errors.notes[0] }}
            </div>
            <small class="form-text">
              {{ form.notes.length }}/1000 حرف
            </small>
          </div>
        </div>

        <!-- أزرار الإجراءات -->
        <div class="form-actions">
          <button
            type="button"
            class="agricultural-btn secondary-btn"
            @click="cancelForm"
            :disabled="loading"
          >
            <i class="fas fa-times"></i> إلغاء
          </button>
          <button
            type="submit"
            class="agricultural-btn primary-btn"
            :disabled="loading || !isFormValid"
          >
            <span v-if="loading">
              <i class="fas fa-spinner fa-spin"></i>
              {{ isEditing ? 'جاري التحديث...' : 'جاري الحفظ...' }}
            </span>
            <span v-else>
              <i :class="isEditing ? 'fas fa-save' : 'fas fa-plus'"></i>
              {{ isEditing ? 'تحديث المحصول' : 'إضافة المحصول' }}
            </span>
          </button>
        </div>
      </form>
    </div>
  </template>

  <script>
  /**
   * مكون نموذج المحصول
   *
   * هذا المكون مسؤول عن:
   * 1. عرض نموذج إضافة محصول جديد
   * 2. عرض نموذج تعديل محصول موجود
   * 3. التحقق من صحة البيانات المدخلة
   * 4. إرسال البيانات إلى الخادم
   * 5. معالجة الاستجابة والأخطاء
   * 6. إشعار المكون الأب بنجاح العملية أو فشلها
   */

  import { reactive, ref, computed, watch, onMounted } from 'vue';
  import { useHarvestsStore } from '@/stores/harvests';
  import { useFarmsStore } from '@/stores/farms';

  export default {
    name: 'HarvestForm',

    props: {
      // بيانات المحصول للتعديل (اختياري)
      harvest: {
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
      // استخدام المتاجر
      const harvestsStore = useHarvestsStore();
      const farmsStore = useFarmsStore();

      // حالة التطبيق
      const loading = ref(false);       // حالة التحميل
      const error = ref(null);          // رسائل الخطأ
      const errors = ref({});           // أخطاء التحقق من صحة البيانات
      const farms = ref([]);            // قائمة المزارع

      // نموذج البيانات
      const form = reactive({
        name: '',                    // اسم المحصول
        description: '',            // وصف المحصول
        type: '',                   // نوع المحصول
        farm_id: null,              // معرف المزرعة
        quantity: null,             // الكمية
        unit: '',                   // وحدة القياس
        harvest_date: '',           // تاريخ الحصاد
        expiry_date: '',            // تاريخ انتهاء الصلاحية
        expected_price: null,       // السعر المتوقع
        quality: '',                // جودة المحصول
        farming_method: '',         // طريقة الزراعة
        is_active: true,            // الحالة (نشط/غير نشط)
        notes: ''                   // ملاحظات إضافية
      });

      /**
       * التحقق من صحة النموذج للسماح بالإرسال
       */
      const isFormValid = computed(() => {
        return form.name.trim() &&
               form.type &&
               form.farm_id &&
               form.quantity &&
               form.unit &&
               form.harvest_date;
      });

      /**
       * ملء النموذج ببيانات المحصول المحدد للتعديل
       */
      const populateForm = () => {
        if (props.harvest) {
          Object.assign(form, {
            name: props.harvest.name || '',
            description: props.harvest.description || '',
            type: props.harvest.type || '',
            farm_id: props.harvest.farm_id || null,
            quantity: props.harvest.quantity || null,
            unit: props.harvest.unit || '',
            harvest_date: props.harvest.harvest_date || '',
            expiry_date: props.harvest.expiry_date || '',
            expected_price: props.harvest.expected_price || null,
            quality: props.harvest.quality || '',
            farming_method: props.harvest.farming_method || '',
            is_active: props.harvest.is_active !== undefined ? props.harvest.is_active : true,
            notes: props.harvest.notes || ''
          });
        }
      };

      /**
       * جلب قائمة المزارع
       */
      const fetchFarms = async () => {
        try {
          const response = await farmsStore.fetchFarms();
          farms.value = response.data || [];
        } catch (err) {
          console.error('Error fetching farms:', err);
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
          const harvestData = {
            name: form.name.trim(),
            description: form.description.trim() || null,
            type: form.type,
            farm_id: form.farm_id,
            quantity: parseFloat(form.quantity),
            unit: form.unit,
            harvest_date: form.harvest_date,
            expiry_date: form.expiry_date || null,
            expected_price: form.expected_price ? parseFloat(form.expected_price) : null,
            quality: form.quality || null,
            farming_method: form.farming_method || null,
            is_active: form.is_active,
            notes: form.notes.trim() || null
          };

          // إرسال البيانات إلى الخادم
          if (props.isEditing) {
            await harvestsStore.updateHarvest(props.harvest.id, harvestData);
          } else {
            await harvestsStore.createHarvest(harvestData);
          }

          // إشعار المكون الأب بالنجاح
          emit('saved');

        } catch (err) {
          // معالجة الأخطاء
          if (err.response?.status === 422) {
            // أخطاء التحقق من صحة البيانات
            errors.value = err.response.data.errors;
          } else if (err.response?.status === 409) {
            // خطأ في حالة وجود محصول بنفس الاسم
            error.value = 'يوجد محصول بنفس الاسم في هذه المزرعة';
          } else {
            // أخطاء عامة
            error.value = harvestsStore.getError || 'حدث خطأ أثناء حفظ بيانات المحصول';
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
       * 2. التحقق من صحة البيانات المدخلة
       * 3. التحقق من التواريخ
       */
      const validateForm = () => {
        const validationErrors = {};

        // التحقق من اسم المحصول
        if (!form.name.trim()) {
          validationErrors.name = ['اسم المحصول مطلوب'];
        } else if (form.name.trim().length < 2) {
          validationErrors.name = ['اسم المحصول يجب أن يكون حرفين على الأقل'];
        }

        // التحقق من نوع المحصول
        if (!form.type) {
          validationErrors.type = ['نوع المحصول مطلوب'];
        }

        // التحقق من المزرعة
        if (!form.farm_id) {
          validationErrors.farm_id = ['المزرعة مطلوبة'];
        }

        // التحقق من الكمية
        if (!form.quantity) {
          validationErrors.quantity = ['الكمية مطلوبة'];
        } else if (form.quantity <= 0) {
          validationErrors.quantity = ['الكمية يجب أن تكون أكبر من صفر'];
        }

        // التحقق من وحدة القياس
        if (!form.unit) {
          validationErrors.unit = ['وحدة القياس مطلوبة'];
        }

        // التحقق من تاريخ الحصاد
        if (!form.harvest_date) {
          validationErrors.harvest_date = ['تاريخ الحصاد مطلوب'];
        } else if (new Date(form.harvest_date) > new Date()) {
          validationErrors.harvest_date = ['تاريخ الحصاد لا يمكن أن يكون في المستقبل'];
        }

        // التحقق من تاريخ انتهاء الصلاحية
        if (form.expiry_date && form.harvest_date) {
          if (new Date(form.expiry_date) <= new Date(form.harvest_date)) {
            validationErrors.expiry_date = ['تاريخ انتهاء الصلاحية يجب أن يكون بعد تاريخ الحصاد'];
          }
        }

        // التحقق من السعر المتوقع
        if (form.expected_price && form.expected_price < 0) {
          validationErrors.expected_price = ['السعر المتوقع لا يمكن أن يكون سالباً'];
        }

        // إذا كانت هناك أخطاء، عرضها وإيقاف الإرسال
        if (Object.keys(validationErrors).length > 0) {
          errors.value = validationErrors;
          return false;
        }

        return true;
      };

      /**
       * إلغاء النموذج
       */
      const cancelForm = () => {
        emit('cancel');
      };

      // مراقبة تغيير بيانات المحصول المحدد
      watch(() => props.harvest, () => {
        populateForm();
      }, { immediate: true });

      // ملء النموذج وجلب المزارع عند تحميل المكون
      onMounted(() => {
        populateForm();
        fetchFarms();
      });

      // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
      return {
        form,
        farms,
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
  /* تصميم زراعي احترافي للنموذج */
  .agricultural-form-container {
    padding: 0;
  }

  .agricultural-form {
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
    overflow: hidden;
    border: 1px solid #e8f5e9;
  }

  .form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 30px;
    padding: 30px;
  }

  .form-section {
    background: #f8f9fa;
    border-radius: 12px;
    padding: 25px;
    border-left: 4px solid #4caf50;
    margin-bottom: 0;
  }

  .form-section.full-width {
    grid-column: span 2;
  }

  .section-header {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 25px;
  }

  .section-icon {
    font-size: 24px;
    color: #4caf50;
  }

  .section-title {
    margin: 0;
    color: #2e7d32;
    font-size: 1.2rem;
    font-weight: 600;
  }

  .form-group {
    margin-bottom: 20px;
  }

  .form-label {
    display: block;
    margin-bottom: 8px;
    color: #424242;
    font-weight: 600;
    font-size: 0.9rem;
  }

  .required-indicator {
    color: #f44336;
    font-weight: bold;
  }

  .optional-indicator {
    color: #9e9e9e;
    font-weight: normal;
    font-size: 0.8rem;
  }

  .input-container {
    position: relative;
  }

  .input-icon {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #9e9e9e;
    font-size: 18px;
  }

  .form-input {
    width: 100%;
    padding: 12px 15px 12px 45px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
    background: white;
  }

  .form-input:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
  }

  .form-input.is-invalid {
    border-color: #f44336;
    background-color: #fff5f5;
  }

  .invalid-feedback {
    display: block;
    width: 100%;
    margin-top: 5px;
    font-size: 0.8rem;
    color: #f44336;
    font-weight: 500;
  }

  .form-text {
    margin-top: 5px;
    font-size: 0.8rem;
    color: #9e9e9e;
  }

  /* حقل الكمية والوحدة */
  .quantity-container {
    display: grid;
    grid-template-columns: 2fr 1fr;
    gap: 15px;
  }

  /* صف المعلومات الإضافية */
  .form-row {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
  }

  /* مفتاح التبديل */
  .switch-label {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-weight: 600;
    color: #424242;
    font-size: 0.9rem;
  }

  .switch-container {
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .switch {
    position: relative;
    display: inline-block;
    width: 50px;
    height: 24px;
  }

  .switch input {
    opacity: 0;
    width: 0;
    height: 0;
  }

  .slider {
    position: absolute;
    cursor: pointer;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background-color: #ccc;
    transition: .4s;
    border-radius: 24px;
  }

  .slider:before {
    position: absolute;
    content: "";
    height: 16px;
    width: 16px;
    left: 4px;
    bottom: 4px;
    background-color: white;
    transition: .4s;
    border-radius: 50%;
  }

  input:checked + .slider {
    background-color: #4caf50;
  }

  input:checked + .slider:before {
    transform: translateX(26px);
  }

  .switch-text {
    font-weight: 500;
    color: #616161;
  }

  /* أزرار الإجراءات */
  .form-actions {
    display: flex;
    justify-content: flex-end;
    gap: 15px;
    padding: 25px 30px;
    background: #f8f9fa;
    border-top: 1px solid #e0e0e0;
  }

  .agricultural-btn {
    border-radius: 8px;
    padding: 12px 24px;
    font-weight: 600;
    border: none;
    transition: all 0.3s ease;
    cursor: pointer;
    display: inline-flex;
    align-items: center;
    gap: 8px;
    font-size: 0.95rem;
  }

  .primary-btn {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    color: white;
    box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
  }

  .primary-btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(76, 175, 80, 0.4);
  }

  .secondary-btn {
    background: #f5f5f5;
    color: #616161;
  }

  .secondary-btn:hover:not(:disabled) {
    background: #eeeeee;
  }

  .agricultural-btn:disabled {
    opacity: 0.7;
    cursor: not-allowed;
    transform: none;
  }

  /* رسائل الخطأ */
  .error-container {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
    background: #ffebee;
    border-radius: 10px;
    gap: 15px;
    margin-bottom: 20px;
  }

  .error-icon {
    font-size: 24px;
    color: #f44336;
  }

  .error-text {
    color: #d32f2f;
    font-weight: 500;
  }

  /* تأثيرات حركية */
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

  .form-group {
    animation: fadeInUp 0.3s ease-out;
  }

  /* تصميم متجاوب */
  @media (max-width: 992px) {
    .form-grid {
      grid-template-columns: 1fr;
    }

    .form-section.full-width {
      grid-column: span 1;
    }
  }

  @media (max-width: 768px) {
    .form-grid {
      padding: 20px;
      gap: 20px;
    }

    .form-section {
      padding: 20px;
    }

    .form-row {
      grid-template-columns: 1fr;
    }

    .quantity-container {
      grid-template-columns: 1fr;
    }

    .form-actions {
      flex-direction: column;
    }

    .agricultural-btn {
      width: 100%;
      justify-content: center;
    }
  }
  </style>

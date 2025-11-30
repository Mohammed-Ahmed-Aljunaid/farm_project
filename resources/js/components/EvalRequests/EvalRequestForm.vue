<template>
  <div class="eval-request-form-container">
    <div class="form-header">
      <h2 v-if="isEditMode">تعديل طلب التقييم</h2>
      <h2 v-else>إنشاء طلب تقييم جديد</h2>
    </div>

    <form @submit.prevent="submitForm" class="eval-request-form">
      <!-- معلومات أساسية -->
      <div class="form-section">
        <h3>معلومات طلب التقييم</h3>

        <div class="form-row">
          <div class="form-group">
            <label for="farm_id">المزرعة *</label>
            <select
              id="farm_id"
              v-model="form.farm_id"
              required
              :class="{ 'error': errors.farm_id }"
            >
              <option value="">اختر المزرعة</option>
              <option
                v-for="farm in farms"
                :key="farm.id"
                :value="farm.id"
              >
                {{ farm.name }}
              </option>
            </select>
            <span v-if="errors.farm_id" class="error-message">{{ errors.farm_id }}</span>
          </div>

          <div class="form-group">
            <label for="consultant_id">الاستشاري المطلوب</label>
            <select
              id="consultant_id"
              v-model="form.consultant_id"
              :class="{ 'error': errors.consultant_id }"
            >
              <option value="">اختر الاستشاري (اختياري)</option>
              <option
                v-for="consultant in consultants"
                :key="consultant.id"
                :value="consultant.id"
              >
                {{ consultant.name }}
              </option>
            </select>
            <span v-if="errors.consultant_id" class="error-message">{{ errors.consultant_id }}</span>
          </div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="evaluation_type">نوع التقييم *</label>
            <select
              id="evaluation_type"
              v-model="form.evaluation_type"
              required
              :class="{ 'error': errors.evaluation_type }"
            >
              <option value="">اختر نوع التقييم</option>
              <option value="soil_analysis">تحليل التربة</option>
              <option value="crop_assessment">تقييم المحصول</option>
              <option value="pest_control">مكافحة الآفات</option>
              <option value="irrigation_system">نظام الري</option>
              <option value="general_consultation">استشارة عامة</option>
            </select>
            <span v-if="errors.evaluation_type" class="error-message">{{ errors.evaluation_type }}</span>
          </div>

          <div class="form-group">
            <label for="priority">الأولوية *</label>
            <select
              id="priority"
              v-model="form.priority"
              required
              :class="{ 'error': errors.priority }"
            >
              <option value="">اختر الأولوية</option>
              <option value="low">منخفضة</option>
              <option value="medium">متوسطة</option>
              <option value="high">عالية</option>
              <option value="urgent">عاجلة</option>
            </select>
            <span v-if="errors.priority" class="error-message">{{ errors.priority }}</span>
          </div>
        </div>

        <div class="form-group">
          <label for="description">وصف المشكلة أو التقييم المطلوب *</label>
          <textarea
            id="description"
            v-model="form.description"
            required
            rows="5"
            :class="{ 'error': errors.description }"
            placeholder="اشرح تفصيلياً المشكلة أو نوع التقييم المطلوب..."
          ></textarea>
          <span v-if="errors.description" class="error-message">{{ errors.description }}</span>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="preferred_date">التاريخ المفضل للزيارة</label>
            <input
              type="date"
              id="preferred_date"
              v-model="form.preferred_date"
              :class="{ 'error': errors.preferred_date }"
              :min="minDate"
            />
            <span v-if="errors.preferred_date" class="error-message">{{ errors.preferred_date }}</span>
          </div>

          <div class="form-group">
            <label for="budget">الميزانية المتوقعة (ريال)</label>
            <input
              type="number"
              id="budget"
              v-model="form.budget"
              min="0"
              step="50"
              :class="{ 'error': errors.budget }"
              placeholder="0.00"
            />
            <span v-if="errors.budget" class="error-message">{{ errors.budget }}</span>
          </div>
        </div>

        <!-- معلومات الاتصال -->
        <div class="form-row">
          <div class="form-group">
            <label for="contact_phone">رقم الهاتف للتواصل *</label>
            <input
              type="tel"
              id="contact_phone"
              v-model="form.contact_phone"
              required
              :class="{ 'error': errors.contact_phone }"
              placeholder="+966xxxxxxxxx"
            />
            <span v-if="errors.contact_phone" class="error-message">{{ errors.contact_phone }}</span>
          </div>

          <div class="form-group">
            <label for="best_time_to_call">أفضل وقت للاتصال</label>
            <select
              id="best_time_to_call"
              v-model="form.best_time_to_call"
              :class="{ 'error': errors.best_time_to_call }"
            >
              <option value="">اختر الوقت</option>
              <option value="morning">الصباح (6-12)</option>
              <option value="afternoon">بعد الظهر (12-6)</option>
              <option value="evening">المساء (6-10)</option>
              <option value="anytime">أي وقت</option>
            </select>
            <span v-if="errors.best_time_to_call" class="error-message">{{ errors.best_time_to_call }}</span>
          </div>
        </div>
      </div>

      <!-- أزرار العمليات -->
      <div class="form-actions">
        <button type="submit" :disabled="loading" class="btn btn-primary">
          <i v-if="loading" class="fas fa-spinner fa-spin"></i>
          {{ isEditMode ? 'تحديث الطلب' : 'إرسال الطلب' }}
        </button>
        <router-link to="/eval-requests" class="btn btn-secondary">إلغاء</router-link>
      </div>
    </form>
  </div>
</template>

<script>
import { ref, reactive, computed, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useEvalRequestsStore } from '@/stores/evalRequests';
import { useFarmsStore } from '@/stores/farms';
import { useFarmersStore } from '@/stores/farmers';

export default {
  name: 'EvalRequestForm',

  setup() {
    const route = useRoute();
    const router = useRouter();
    const evalRequestsStore = useEvalRequestsStore();
    const farmsStore = useFarmsStore();
    const farmersStore = useFarmersStore();

    const loading = ref(false);
    const errors = ref({});
    const farms = ref([]);
    const consultants = ref([]);

    const isEditMode = computed(() => !!route.params.id);
    const minDate = computed(() => {
      const today = new Date();
      return today.toISOString().split('T')[0];
    });

    const form = reactive({
      farm_id: '',
      consultant_id: '',
      evaluation_type: '',
      priority: 'medium',
      description: '',
      preferred_date: '',
      budget: '',
      contact_phone: '',
      best_time_to_call: ''
    });

    // تحميل البيانات المطلوبة
    const loadData = async () => {
      try {
        // تحميل المزارع
        await farmsStore.fetchFarms();
        farms.value = farmsStore.farms;

        // تحميل الاستشاريين
        await farmersStore.fetchConsultants();
        consultants.value = farmersStore.consultants;

        // تحميل بيانات الطلب للتعديل
        if (isEditMode.value) {
          const request = await evalRequestsStore.getEvalRequest(route.params.id);
          Object.assign(form, {
            farm_id: request.farm_id,
            consultant_id: request.consultant_id || '',
            evaluation_type: request.evaluation_type,
            priority: request.priority,
            description: request.description,
            preferred_date: request.preferred_date || '',
            budget: request.budget || '',
            contact_phone: request.contact_phone,
            best_time_to_call: request.best_time_to_call || ''
          });
        }
      } catch (error) {
        console.error('خطأ في تحميل البيانات:', error);
      }
    };

    // إرسال النموذج
    const submitForm = async () => {
      loading.value = true;
      errors.value = {};

      try {
        if (isEditMode.value) {
          await evalRequestsStore.updateEvalRequest(route.params.id, form);
        } else {
          await evalRequestsStore.createEvalRequest(form);
        }

        router.push('/eval-requests');
      } catch (error) {
        if (error.response?.data?.errors) {
          errors.value = error.response.data.errors;
        }
        console.error('خطأ في حفظ طلب التقييم:', error);
      } finally {
        loading.value = false;
      }
    };

    onMounted(() => {
      loadData();
    });

    return {
      form,
      errors,
      loading,
      farms,
      consultants,
      isEditMode,
      minDate,
      submitForm
    };
  }
};
</script>

<style scoped>
.eval-request-form-container {
  max-width: 900px;
  margin: 0 auto;
  padding: 20px;
}

.form-header {
  margin-bottom: 30px;
}

.form-header h2 {
  color: #2c3e50;
  font-size: 24px;
  font-weight: 600;
}

.eval-request-form {
  background: #fff;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.form-section {
  margin-bottom: 30px;
}

.form-section h3 {
  color: #34495e;
  font-size: 18px;
  margin-bottom: 20px;
  border-bottom: 2px solid #27ae60;
  padding-bottom: 10px;
}

.form-row {
  display: flex;
  gap: 20px;
  margin-bottom: 20px;
}

.form-group {
  flex: 1;
}

.form-group label {
  display: block;
  margin-bottom: 5px;
  color: #2c3e50;
  font-weight: 500;
}

.form-group input,
.form-group select,
.form-group textarea {
  width: 100%;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 14px;
  transition: border-color 0.3s;
  font-family: inherit;
}

.form-group textarea {
  resize: vertical;
  min-height: 100px;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #27ae60;
}

.form-group input.error,
.form-group select.error,
.form-group textarea.error {
  border-color: #e74c3c;
}

.error-message {
  color: #e74c3c;
  font-size: 12px;
  margin-top: 5px;
  display: block;
}

.form-actions {
  display: flex;
  gap: 10px;
  justify-content: flex-end;
  margin-top: 30px;
  border-top: 1px solid #eee;
  padding-top: 20px;
}

.btn {
  padding: 12px 25px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  text-decoration: none;
  font-weight: 500;
  transition: background-color 0.3s;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.btn-primary {
  background-color: #27ae60;
  color: white;
}

.btn-primary:hover:not(:disabled) {
  background-color: #219a52;
}

.btn-primary:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.btn-secondary {
  background-color: #95a5a6;
  color: white;
}

.btn-secondary:hover {
  background-color: #7f8c8d;
}

/* تخطيط متجاوب */
@media (max-width: 768px) {
  .form-row {
    flex-direction: column;
    gap: 10px;
  }

  .form-actions {
    flex-direction: column;
  }

  .btn {
    width: 100%;
    justify-content: center;
  }
}
</style>

<template>
  <div class="report-form-container">
    <div class="form-header">
      <h2 v-if="isEditMode">تعديل التقرير الاستشاري</h2>
      <h2 v-else>إنشاء تقرير استشاري جديد</h2>
    </div>

    <form @submit.prevent="submitForm" class="report-form">
      <!-- معلومات أساسية -->
      <div class="form-section">
        <h3>معلومات التقرير</h3>

        <div class="form-row">
          <div class="form-group">
            <label for="eval_request_id">طلب التقييم *</label>
            <select
              id="eval_request_id"
              v-model="form.eval_request_id"
              required
              :class="{ 'error': errors.eval_request_id }"
            >
              <option value="">اختر طلب التقييم</option>
              <option
                v-for="request in evalRequests"
                :key="request.id"
                :value="request.id"
              >
                {{ request.farm_name }} - {{ request.evaluation_type }}
              </option>
            </select>
            <span v-if="errors.eval_request_id" class="error-message">{{ errors.eval_request_id }}</span>
          </div>

          <div class="form-group">
            <label for="report_date">تاريخ التقرير *</label>
            <input
              type="date"
              id="report_date"
              v-model="form.report_date"
              required
              :class="{ 'error': errors.report_date }"
              :max="todayDate"
            />
            <span v-if="errors.report_date" class="error-message">{{ errors.report_date }}</span>
          </div>
        </div>

        <div class="form-group">
          <label for="title">عنوان التقرير *</label>
          <input
            type="text"
            id="title"
            v-model="form.title"
            required
            :class="{ 'error': errors.title }"
            placeholder="عنوان مختصر للتقرير"
          />
          <span v-if="errors.title" class="error-message">{{ errors.title }}</span>
        </div>
      </div>

      <!-- محتوى التقرير -->
      <div class="form-section">
        <h3>تفاصيل التقرير</h3>

        <div class="form-group">
          <label for="summary">ملخص التقرير *</label>
          <textarea
            id="summary"
            v-model="form.summary"
            required
            rows="4"
            :class="{ 'error': errors.summary }"
            placeholder="ملخص موجز لأهم النقاط في التقرير..."
          ></textarea>
          <span v-if="errors.summary" class="error-message">{{ errors.summary }}</span>
        </div>

        <div class="form-group">
          <label for="findings">النتائج والملاحظات *</label>
          <textarea
            id="findings"
            v-model="form.findings"
            required
            rows="6"
            :class="{ 'error': errors.findings }"
            placeholder="تفصيل النتائج والملاحظات التي تم التوصل إليها..."
          ></textarea>
          <span v-if="errors.findings" class="error-message">{{ errors.findings }}</span>
        </div>

        <div class="form-group">
          <label for="recommendations">التوصيات *</label>
          <textarea
            id="recommendations"
            v-model="form.recommendations"
            required
            rows="6"
            :class="{ 'error': errors.recommendations }"
            placeholder="التوصيات والحلول المقترحة..."
          ></textarea>
          <span v-if="errors.recommendations" class="error-message">{{ errors.recommendations }}</span>
        </div>

        <div class="form-group">
          <label for="additional_notes">ملاحظات إضافية</label>
          <textarea
            id="additional_notes"
            v-model="form.additional_notes"
            rows="4"
            :class="{ 'error': errors.additional_notes }"
            placeholder="أي ملاحظات أو معلومات إضافية..."
          ></textarea>
          <span v-if="errors.additional_notes" class="error-message">{{ errors.additional_notes }}</span>
        </div>
      </div>

      <!-- تقييم وحالة -->
      <div class="form-section">
        <h3>تقييم وحالة التقرير</h3>

        <div class="form-row">
          <div class="form-group">
            <label for="overall_assessment">التقييم العام *</label>
            <select
              id="overall_assessment"
              v-model="form.overall_assessment"
              required
              :class="{ 'error': errors.overall_assessment }"
            >
              <option value="">اختر التقييم</option>
              <option value="excellent">ممتاز</option>
              <option value="good">جيد</option>
              <option value="average">متوسط</option>
              <option value="poor">ضعيف</option>
              <option value="critical">حرج</option>
            </select>
            <span v-if="errors.overall_assessment" class="error-message">{{ errors.overall_assessment }}</span>
          </div>

          <div class="form-group">
            <label for="priority_level">مستوى الأولوية *</label>
            <select
              id="priority_level"
              v-model="form.priority_level"
              required
              :class="{ 'error': errors.priority_level }"
            >
              <option value="">اختر الأولوية</option>
              <option value="low">منخفضة</option>
              <option value="medium">متوسطة</option>
              <option value="high">عالية</option>
              <option value="urgent">عاجلة</option>
            </select>
            <span v-if="errors.priority_level" class="error-message">{{ errors.priority_level }}</span>
          </div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="estimated_cost">التكلفة المقدرة للتوصيات (ريال)</label>
            <input
              type="number"
              id="estimated_cost"
              v-model="form.estimated_cost"
              min="0"
              step="100"
              :class="{ 'error': errors.estimated_cost }"
              placeholder="0.00"
            />
            <span v-if="errors.estimated_cost" class="error-message">{{ errors.estimated_cost }}</span>
          </div>

          <div class="form-group">
            <label for="implementation_timeline">الإطار الزمني للتنفيذ</label>
            <select
              id="implementation_timeline"
              v-model="form.implementation_timeline"
              :class="{ 'error': errors.implementation_timeline }"
            >
              <option value="">اختر الإطار الزمني</option>
              <option value="immediate">فوري (خلال أسبوع)</option>
              <option value="short_term">قصير المدى (1-4 أسابيع)</option>
              <option value="medium_term">متوسط المدى (1-3 أشهر)</option>
              <option value="long_term">طويل المدى (أكثر من 3 أشهر)</option>
            </select>
            <span v-if="errors.implementation_timeline" class="error-message">{{ errors.implementation_timeline }}</span>
          </div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label class="checkbox-label">
              <input
                type="checkbox"
                v-model="form.requires_followup"
              />
              <span class="checkmark"></span>
              يتطلب متابعة
            </label>
          </div>

          <div class="form-group" v-if="form.requires_followup">
            <label for="followup_date">تاريخ المتابعة المقترح</label>
            <input
              type="date"
              id="followup_date"
              v-model="form.followup_date"
              :class="{ 'error': errors.followup_date }"
              :min="minFollowupDate"
            />
            <span v-if="errors.followup_date" class="error-message">{{ errors.followup_date }}</span>
          </div>
        </div>
      </div>

      <!-- أزرار العمليات -->
      <div class="form-actions">
        <button type="submit" :disabled="loading" class="btn btn-primary">
          <i v-if="loading" class="fas fa-spinner fa-spin"></i>
          {{ isEditMode ? 'تحديث التقرير' : 'حفظ التقرير' }}
        </button>
        <router-link to="/consultant-reports" class="btn btn-secondary">إلغاء</router-link>
      </div>
    </form>
  </div>
</template>

<script>
import { ref, reactive, computed, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useConsultantReportsStore } from '@/stores/consultantReports';
import { useEvalRequestsStore } from '@/stores/evalRequests';

export default {
  name: 'ReportForm',

  setup() {
    const route = useRoute();
    const router = useRouter();
    const reportsStore = useConsultantReportsStore();
    const evalRequestsStore = useEvalRequestsStore();

    const loading = ref(false);
    const errors = ref({});
    const evalRequests = ref([]);

    const isEditMode = computed(() => !!route.params.id);
    const todayDate = computed(() => {
      return new Date().toISOString().split('T')[0];
    });
    const minFollowupDate = computed(() => {
      const tomorrow = new Date();
      tomorrow.setDate(tomorrow.getDate() + 1);
      return tomorrow.toISOString().split('T')[0];
    });

    const form = reactive({
      eval_request_id: '',
      title: '',
      summary: '',
      findings: '',
      recommendations: '',
      additional_notes: '',
      overall_assessment: '',
      priority_level: 'medium',
      estimated_cost: '',
      implementation_timeline: '',
      report_date: todayDate.value,
      requires_followup: false,
      followup_date: ''
    });

    // تحميل البيانات المطلوبة
    const loadData = async () => {
  try {
    // تحميل طلبات التقييم المتاحة
    await evalRequestsStore.fetchEvalRequests();

    // التحقق من هيكلة evalRequests وضمان أننا نتعامل مع مصفوفة
    let requests = evalRequestsStore.evalRequests;
    // إذا كان كائنًا يحتوي على data كمصفوفة
    if (requests && requests.data && Array.isArray(requests.data)) {
      requests = requests.data;
    } else if (!Array.isArray(requests)) {
      // إذا لم يكن مصفوفة ولا كائنًا به data، نستخدم مصفوفة فارغة
      console.error('evalRequests is not an array:', requests);
      requests = [];
    }

    // الآن requests إما مصفوفة أو مصفوفة فارغة
    evalRequests.value = requests.filter(req =>
      req.status === 'approved' || req.status === 'in_progress'
    );

    // تحميل بيانات التقرير للتعديل
    if (isEditMode.value) {
      const report = await reportsStore.getReport(route.params.id);
      Object.assign(form, {
        eval_request_id: report.eval_request_id,
        title: report.title,
        summary: report.summary,
        findings: report.findings,
        recommendations: report.recommendations,
        additional_notes: report.additional_notes || '',
        overall_assessment: report.overall_assessment,
        priority_level: report.priority_level,
        estimated_cost: report.estimated_cost || '',
        implementation_timeline: report.implementation_timeline || '',
        report_date: report.report_date,
        requires_followup: report.requires_followup || false,
        followup_date: report.followup_date || ''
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
          await reportsStore.updateReport(route.params.id, form);
        } else {
          await reportsStore.createReport(form);
        }

        router.push('/consultant-reports');
      } catch (error) {
        if (error.response?.data?.errors) {
          errors.value = error.response.data.errors;
        }
        console.error('خطأ في حفظ التقرير:', error);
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
      evalRequests,
      isEditMode,
      todayDate,
      minFollowupDate,
      submitForm
    };
  }
};
</script>

<style scoped>
.report-form-container {
  max-width: 1000px;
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

.report-form {
  background: #fff;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.form-section {
  margin-bottom: 40px;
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
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 14px;
  transition: border-color 0.3s;
  font-family: inherit;
}

.form-group textarea {
  resize: vertical;
  line-height: 1.5;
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

.checkbox-label {
  display: flex;
  align-items: center;
  cursor: pointer;
  font-weight: 500;
  margin-top: 25px;
}

.checkbox-label input[type="checkbox"] {
  margin-left: 10px;
  width: auto;
}

.form-actions {
  display: flex;
  gap: 10px;
  justify-content: flex-end;
  margin-top: 40px;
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

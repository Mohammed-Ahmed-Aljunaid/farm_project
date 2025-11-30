<template>
  <!-- مكون قائمة التقارير -->
  <div class="reports-container">
    <!-- رأس الصفحة -->
    <div class="page-header">
      <div class="header-content">
        <h1 class="page-title">
          <i class="fas fa-file-medical-alt"></i>
          تقارير الاستشاريين
        </h1>
        <p class="page-description">
          إدارة تقارير التقييم المقدمة من الاستشاريين
        </p>
      </div>
      <div class="header-actions">
        <button
          v-if="userRole === 'consultant'"
          class="btn btn-primary"
          @click="showCreateForm"
          :disabled="loading"
        >
          <i class="fas fa-plus"></i>
          إضافة تقرير جديد
        </button>
      </div>
    </div>

    <!-- أدوات البحث والتصفية -->
    <div class="filters-section">
      <div class="row">
        <!-- شريط البحث -->
        <div class="col-md-6">
          <div class="search-box">
            <div class="input-group">
              <div class="input-group-prepend">
                <span class="input-group-text">
                  <i class="fas fa-search"></i>
                </span>
              </div>
              <input
                type="text"
                class="form-control"
                v-model="searchQuery"
                @keyup.enter="searchReports"
                placeholder="البحث في التقارير..."
              />
              <div class="input-group-append">
                <button
                  class="btn btn-outline-secondary"
                  @click="searchReports"
                  :disabled="loading"
                >
                  <i class="fas fa-search"></i>
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- تصفية حسب الحالة -->
        <div class="col-md-3">
          <select
            class="form-control"
            v-model="statusFilter"
            @change="filterReports"
          >
            <option value="">جميع التقارير</option>
            <option value="1">مقبولة</option>
            <option value="0">مرفوضة</option>
          </select>
        </div>

        <!-- تصفية حسب الاستشاري -->
        <div class="col-md-3" v-if="userRole !== 'consultant'">
          <select
            class="form-control"
            v-model="consultantFilter"
            @change="filterReports"
          >
            <option value="">جميع الاستشاريين</option>
            <!-- يتم تحميلها ديناميكيا -->
          </select>
        </div>
      </div>
    </div>

    <!-- رسائل التنبيه -->
    <div v-if="error" class="alert alert-danger">
      <i class="fas fa-exclamation-triangle"></i>
      {{ error }}
    </div>

    <div v-if="success" class="alert alert-success">
      <i class="fas fa-check-circle"></i>
      {{ success }}
    </div>

    <!-- حالة التحميل -->
    <div v-if="loading" class="loading-container">
      <div class="spinner-border text-primary" role="status">
        <span class="sr-only">جاري التحميل...</span>
      </div>
      <p>جاري تحميل التقارير...</p>
    </div>

    <!-- جدول التقارير -->
    <div v-else-if="reports.length > 0" class="reports-table-container">
      <div class="table-responsive">
        <table class="table table-hover reports-table">
          <thead class="table-header">
            <tr>
              <th>#</th>
              <th>الاستشاري</th>
              <th>المزرعة</th>
              <th>نوع التقييم</th>
              <th>تاريخ التقييم</th>
              <th>التقييم</th>
              <th>الحالة</th>
              <th>الإجراءات</th>
            </tr>
          </thead>
          <tbody>
            <tr
              v-for="(report, index) in reports"
              :key="report.id"
              class="report-row"
            >
              <td>{{ (currentPage - 1) * perPage + index + 1 }}</td>
              <td>
                <div class="consultant-info">
                  <div class="consultant-avatar">
                    <i class="fas fa-user-md"></i>
                  </div>
                  <div class="consultant-details">
                    <div class="consultant-name">{{ report.consultant?.name }}</div>
                    <div class="consultant-email">{{ report.consultant?.email }}</div>
                  </div>
                </div>
              </td>
              <td>
                <div class="farm-info">
                  <div class="farm-name">{{ report.eval_request?.farm?.name }}</div>
                  <div class="farm-location">
                    <i class="fas fa-map-marker-alt"></i>
                    {{ report.eval_request?.farm?.location }}
                  </div>
                </div>
              </td>
              <td>
                <span class="badge badge-info">
                  {{ getRequestTypeText(report.eval_request?.request_type) }}
                </span>
              </td>
              <td>
                <div class="date-info">
                  <i class="fas fa-calendar"></i>
                  {{ formatDate(report.evaluation_date) }}
                </div>
              </td>
              <td>
                <div v-if="report.quality_score" class="rating-stars">
                  <span v-for="i in 5" :key="i"
                        :class="i <= report.quality_score ? 'star filled' : 'star'">
                    ★
                  </span>
                  <span class="rating-text">({{ report.quality_score }}/5)</span>
                </div>
                <span v-else class="no-rating">لا يوجد تقييم</span>
              </td>
              <td>
                <span
                  :class="['status-badge', report.is_accepted ? 'accepted' : 'rejected']"
                >
                  <i :class="report.is_accepted ? 'fas fa-check-circle' : 'fas fa-times-circle'"></i>
                  {{ report.is_accepted ? 'مقبول' : 'مرفوض' }}
                </span>
              </td>
              <td>
                <div class="action-buttons">
                  <!-- زر عرض التفاصيل -->
                  <button
                    class="btn btn-sm btn-info"
                    @click="viewReport(report)"
                    title="عرض التفاصيل"
                  >
                    <i class="fas fa-eye"></i>
                  </button>

                  <!-- زر التعديل -->
                  <button
                    v-if="canEdit(report)"
                    class="btn btn-sm btn-warning"
                    @click="editReport(report)"
                    title="تعديل"
                  >
                    <i class="fas fa-edit"></i>
                  </button>

                  <!-- زر الحذف -->
                  <button
                    v-if="canDelete(report)"
                    class="btn btn-sm btn-danger"
                    @click="deleteReport(report)"
                    title="حذف"
                  >
                    <i class="fas fa-trash"></i>
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- التصفح -->
      <div class="pagination-container" v-if="totalPages > 1">
        <nav aria-label="تصفح التقارير">
          <ul class="pagination">
            <li class="page-item" :class="{ disabled: currentPage === 1 }">
              <button
                class="page-link"
                @click="goToPage(currentPage - 1)"
                :disabled="currentPage === 1"
              >
                <i class="fas fa-chevron-right"></i>
              </button>
            </li>

            <li
              v-for="page in visiblePages"
              :key="page"
              class="page-item"
              :class="{ active: page === currentPage }"
            >
              <button class="page-link" @click="goToPage(page)">
                {{ page }}
              </button>
            </li>

            <li class="page-item" :class="{ disabled: currentPage === totalPages }">
              <button
                class="page-link"
                @click="goToPage(currentPage + 1)"
                :disabled="currentPage === totalPages"
              >
                <i class="fas fa-chevron-left"></i>
              </button>
            </li>
          </ul>
        </nav>
      </div>
    </div>

    <!-- رسالة عدم وجود بيانات -->
    <div v-else class="no-data-container">
      <div class="no-data-icon">
        <i class="fas fa-file-slash"></i>
      </div>
      <h3>لا توجد تقارير</h3>
      <p>لم يتم العثور على أي تقارير في النظام</p>
      <button
        v-if="userRole === 'consultant'"
        class="btn btn-primary"
        @click="showCreateForm"
      >
        <i class="fas fa-plus"></i>
        إضافة أول تقرير
      </button>
    </div>

    <!-- نافذة إضافة/تعديل التقرير -->
    <div
      class="modal fade"
      id="reportModal"
      tabindex="-1"
      role="dialog"
      aria-labelledby="reportModalLabel"
      aria-hidden="true"
    >
      <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="reportModalLabel">
              {{ isEditing ? 'تعديل التقرير' : 'إضافة تقرير جديد' }}
            </h5>
            <button
              type="button"
              class="close"
              data-dismiss="modal"
              aria-label="إغلاق"
            >
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body">
            <ReportForm
              :report="currentReport"
              :is-editing="isEditing"
              @saved="onReportSaved"
              @error="onReportError"
            />
          </div>
        </div>
      </div>
    </div>

    <!-- نافذة عرض تفاصيل التقرير -->
    <div
      class="modal fade"
      id="reportDetailsModal"
      tabindex="-1"
      role="dialog"
      aria-labelledby="reportDetailsModalLabel"
      aria-hidden="true"
    >
      <div class="modal-dialog modal-xl" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="reportDetailsModalLabel">
              تفاصيل التقرير
            </h5>
            <button
              type="button"
              class="close"
              data-dismiss="modal"
              aria-label="إغلاق"
            >
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body">
            <div v-if="selectedReport" class="report-details">
              <div class="row mb-4">
                <div class="col-md-6">
                  <h6 class="text-muted">معلومات الاستشاري</h6>
                  <p><strong>الاسم:</strong> {{ selectedReport.consultant?.name }}</p>
                  <p><strong>البريد:</strong> {{ selectedReport.consultant?.email }}</p>
                </div>
                <div class="col-md-6">
                  <h6 class="text-muted">معلومات المزرعة</h6>
                  <p><strong>اسم المزرعة:</strong> {{ selectedReport.eval_request?.farm?.name }}</p>
                  <p><strong>الموقع:</strong> {{ selectedReport.eval_request?.farm?.location }}</p>
                </div>
              </div>

              <div class="row mb-4">
                <div class="col-md-12">
                  <h6 class="text-muted">تفاصيل التقييم</h6>
                  <p><strong>نوع الطلب:</strong> {{ getRequestTypeText(selectedReport.eval_request?.request_type) }}</p>
                  <p><strong>تاريخ التقييم:</strong> {{ formatDate(selectedReport.evaluation_date) }}</p>
                  <p><strong>الحالة:</strong>
                    <span :class="['badge', selectedReport.is_accepted ? 'badge-success' : 'badge-danger']">
                      {{ selectedReport.is_accepted ? 'مقبول' : 'مرفوض' }}
                    </span>
                  </p>
                  <div v-if="selectedReport.quality_score">
                    <strong>التقييم:</strong>
                    <div class="rating-stars">
                      <span v-for="i in 5" :key="i"
                            :class="i <= selectedReport.quality_score ? 'star filled' : 'star'">
                        ★
                      </span>
                      <span class="rating-text">({{ selectedReport.quality_score }}/5)</span>
                    </div>
                  </div>
                </div>
              </div>

              <div class="row mb-4">
                <div class="col-md-12">
                  <h6 class="text-muted">نص التقرير</h6>
                  <div class="report-content">
                    {{ selectedReport.report }}
                  </div>
                </div>
              </div>

              <div v-if="selectedReport.notes" class="row">
                <div class="col-md-12">
                  <h6 class="text-muted">ملاحظات إضافية</h6>
                  <div class="notes-content">
                    {{ selectedReport.notes }}
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, reactive, computed, onMounted, watch } from 'vue';
import { useConsultantReportsStore } from '@/stores/consultantReports';
import { useAuthStore } from '@/stores/auth';
import ReportForm from './ReportForm.vue';

export default {
  name: 'ReportList',

  components: {
    ReportForm
  },

  setup() {
    // استخدام المتاجر
    const reportsStore = useConsultantReportsStore();
    const authStore = useAuthStore();

    // البيانات التفاعلية
    const reports = ref([]);
    const loading = ref(false);
    const error = ref(null);
    const success = ref(null);

    // بيانات البحث والتصفية
    const searchQuery = ref('');
    const statusFilter = ref('');
    const consultantFilter = ref('');

    // بيانات التصفح
    const currentPage = ref(1);
    const perPage = ref(10);
    const totalPages = ref(1);

    // بيانات النوافذ المنبثقة
    const isEditing = ref(false);
    const currentReport = ref(null);
    const selectedReport = ref(null);

    // الحصول على دور المستخدم
    const userRole = computed(() => authStore.user?.role || '');

    // حساب الصفحات المرئية للتصفح
    const visiblePages = computed(() => {
      const pages = [];
      const start = Math.max(1, currentPage.value - 2);
      const end = Math.min(totalPages.value, start + 4);

      for (let i = start; i <= end; i++) {
        pages.push(i);
      }

      return pages;
    });

    // جلب بيانات التقارير من الخادم
    const fetchReports = async () => {
      loading.value = true;
      error.value = null;

      try {
        const params = {
          page: currentPage.value,
          per_page: perPage.value
        };

        if (searchQuery.value) {
          params.search = searchQuery.value;
        }

        if (statusFilter.value) {
          params.is_accepted = statusFilter.value;
        }

        if (consultantFilter.value) {
          params.consultant_id = consultantFilter.value;
        }

        const response = await reportsStore.fetchConsultantReports(params);
        reports.value = response.data || [];
        totalPages.value = Math.ceil((response.total || 0) / perPage.value);

      } catch (err) {
        error.value = reportsStore.getError || 'حدث خطأ أثناء جلب التقارير';
        console.error('Error fetching reports:', err);
      } finally {
        loading.value = false;
      }
    };

    // البحث في التقارير
    const searchReports = () => {
      currentPage.value = 1;
      fetchReports();
    };

    // تصفية التقارير
    const filterReports = () => {
      currentPage.value = 1;
      fetchReports();
    };

    // الانتقال إلى صفحة محددة
    const goToPage = (page) => {
      if (page >= 1 && page <= totalPages.value) {
        currentPage.value = page;
        fetchReports();
      }
    };

    // عرض نموذج إضافة تقرير جديد
    const showCreateForm = () => {
      isEditing.value = false;
      currentReport.value = null;
      $('#reportModal').modal('show');
    };

    // عرض نموذج تعديل تقرير موجود
    const editReport = (report) => {
      isEditing.value = true;
      currentReport.value = { ...report };
      $('#reportModal').modal('show');
    };

    // عرض تفاصيل تقرير محدد
    const viewReport = async (report) => {
      try {
        const reportDetails = await reportsStore.fetchConsultantReport(report.id);
        selectedReport.value = reportDetails;
        $('#reportDetailsModal').modal('show');
      } catch (err) {
        error.value = 'حدث خطأ أثناء جلب تفاصيل التقرير';
        console.error('Error fetching report details:', err);
      }
    };

    // حذف تقرير محدد
    const deleteReport = async (report) => {
      if (!confirm(`هل أنت متأكد من حذف هذا التقرير؟\n\nهذا الإجراء لا يمكن التراجع عنه.`)) {
        return;
      }

      try {
        await reportsStore.deleteConsultantReport(report.id);
        success.value = 'تم حذف التقرير بنجاح';
        setTimeout(() => { success.value = null; }, 3000);
        fetchReports();
      } catch (err) {
        error.value = reportsStore.getError || 'حدث خطأ أثناء حذف التقرير';
        console.error('Error deleting report:', err);
      }
    };

    // التحقق من إمكانية التعديل
    const canEdit = (report) => {
      return userRole.value === 'consultant' &&
             report.consultant_id === authStore.user?.id;
    };

    // التحقق من إمكانية الحذف
    const canDelete = (report) => {
      return userRole.value === 'admin' ||
             (userRole.value === 'consultant' && report.consultant_id === authStore.user?.id);
    };

    // معالجة حدث حفظ التقرير بنجاح
    const onReportSaved = () => {
      $('#reportModal').modal('hide');
      success.value = isEditing.value ? 'تم تحديث التقرير بنجاح' : 'تم إضافة التقرير بنجاح';
      setTimeout(() => { success.value = null; }, 3000);
      fetchReports();
    };

    // معالجة حدث خطأ في حفظ التقرير
    const onReportError = (errorMessage) => {
      error.value = errorMessage;
    };

    // الحصول على نص نوع الطلب
    const getRequestTypeText = (type) => {
      const types = {
        'pest_control': 'مكافحة الآفات',
        'disease_diagnosis': 'تشخيص الأمراض',
        'soil_analysis': 'تحليل التربة',
        'crop_consultation': 'استشارة محاصيل',
        'irrigation_advice': 'نصائح الري',
        'fertilizer_recommendation': 'توصيات الأسمدة'
      };
      return types[type] || type || 'غير محدد';
    };

    // تنسيق التاريخ للعرض
    const formatDate = (dateString) => {
      if (!dateString) return '-';
      const date = new Date(dateString);
      return date.toLocaleDateString('ar-SA', {
        year: 'numeric',
        month: 'long',
        day: 'numeric'
      });
    };

    // مراقبة تغيير الصفحة الحالية
    watch(currentPage, () => {
      fetchReports();
    });

    // جلب البيانات عند تحميل المكون
    onMounted(() => {
      fetchReports();
    });

    // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
    return {
      reports,
      loading,
      error,
      success,
      searchQuery,
      statusFilter,
      consultantFilter,
      currentPage,
      perPage,
      totalPages,
      visiblePages,
      isEditing,
      currentReport,
      selectedReport,
      userRole,
      fetchReports,
      searchReports,
      filterReports,
      goToPage,
      showCreateForm,
      editReport,
      viewReport,
      deleteReport,
      canEdit,
      canDelete,
      onReportSaved,
      onReportError,
      getRequestTypeText,
      formatDate
    };
  }
};
</script>

<style scoped>
/* نفس أنماط FarmerList مع تعديلات للتقارير */

.reports-container {
  padding: 20px;
  background-color: #f8f9fa;
  min-height: 100vh;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
  padding: 20px;
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.header-content h1 {
  margin: 0 0 5px 0;
  color: #1976d2;
  font-size: 28px;
  font-weight: bold;
}

.header-content p {
  margin: 0;
  color: #666;
  font-size: 16px;
}

.filters-section {
  margin-bottom: 30px;
  padding: 20px;
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.reports-table-container {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.consultant-info {
  display: flex;
  align-items: center;
}

.consultant-avatar {
  margin-left: 10px;
  font-size: 32px;
  color: #1976d2;
}

.consultant-details {
  flex: 1;
}

.consultant-name {
  font-weight: 600;
  color: #333;
  margin-bottom: 2px;
}

.consultant-email {
  font-size: 12px;
  color: #666;
}

.farm-info .farm-name {
  font-weight: 600;
  color: #333;
  margin-bottom: 2px;
}

.farm-info .farm-location {
  font-size: 12px;
  color: #666;
}

.rating-stars {
  display: flex;
  align-items: center;
}

.star {
  color: #ddd;
  font-size: 16px;
  margin-right: 2px;
}

.star.filled {
  color: #ffc107;
}

.rating-text {
  margin-right: 8px;
  font-size: 12px;
  color: #666;
}

.no-rating {
  color: #999;
  font-style: italic;
}

.status-badge {
  display: inline-flex;
  align-items: center;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
}

.status-badge.accepted {
  background-color: #d4edda;
  color: #155724;
}

.status-badge.rejected {
  background-color: #f8d7da;
  color: #721c24;
}

.status-badge i {
  margin-left: 4px;
  font-size: 10px;
}

.report-content,
.notes-content {
  background-color: #f8f9fa;
  padding: 15px;
  border-radius: 8px;
  border-left: 4px solid #1976d2;
  white-space: pre-wrap;
  line-height: 1.6;
}

.notes-content {
  border-left-color: #ffc107;
}

/* باقي الأنماط مثل FarmerList */
.search-box .input-group-text {
  background-color: #f8f9fa;
  border-color: #e1e5e9;
  color: #666;
}

.search-box .form-control {
  border-color: #e1e5e9;
}

.search-box .form-control:focus {
  border-color: #1976d2;
  box-shadow: 0 0 0 0.2rem rgba(25, 118, 210, 0.25);
}

.table-header {
  background-color: #f8f9fa;
}

.table-header th {
  border: none;
  padding: 15px;
  font-weight: 600;
  color: #333;
  text-align: center;
}

.report-row {
  transition: background-color 0.3s ease;
}

.report-row:hover {
  background-color: #f8f9fa;
}

.report-row td {
  padding: 15px;
  vertical-align: middle;
  border-top: 1px solid #e9ecef;
}

.action-buttons {
  display: flex;
  gap: 5px;
  justify-content: center;
}

.action-buttons .btn {
  padding: 6px 8px;
  font-size: 12px;
}

.loading-container,
.no-data-container {
  text-align: center;
  padding: 60px 20px;
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.no-data-icon {
  font-size: 64px;
  color: #ccc;
  margin-bottom: 20px;
}

.alert {
  margin-bottom: 20px;
  border-radius: 8px;
  border: none;
  padding: 15px 20px;
}

.alert i {
  margin-left: 8px;
}
</style>

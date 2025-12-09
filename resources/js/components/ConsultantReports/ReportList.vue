<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-file-medical-alt agricultural-icon"></i>
            <h3 class="card-title">تقارير الاستشاريين</h3>
            <p class="card-subtitle">إدارة تقارير التقييم المقدمة من الاستشاريين</p>
          </div>
          <div class="header-actions">
            <button
              v-if="userRole === 'consultant'"
              class="agricultural-btn primary-btn"
              @click="showCreateForm"
              :disabled="loading"
            >
              <i class="fas fa-plus"></i>
              إضافة تقرير جديد
            </button>
          </div>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <div class="filters-container">
          <div class="search-section">
            <div class="search-box">
              <input
                type="text"
                class="search-input"
                v-model="searchQuery"
                @keyup.enter="searchReports"
                placeholder="البحث في التقارير..."
              >
              <button class="search-btn" @click="searchReports" :disabled="loading">
                <i class="fas fa-search"></i>
              </button>
            </div>
          </div>

          <div class="filter-section">
            <div class="filter-group">
              <label class="filter-label">الحالة</label>
              <select class="filter-select" v-model="statusFilter" @change="filterReports">
                <option value="">جميع التقارير</option>
                <option value="1">مقبولة</option>
                <option value="0">مرفوضة</option>
              </select>
            </div>

            <div class="filter-group" v-if="userRole !== 'consultant'">
              <label class="filter-label">الاستشاري</label>
              <select class="filter-select" v-model="consultantFilter" @change="filterReports">
                <option value="">جميع الاستشاريين</option>
                <!-- يتم تحميلها ديناميكيا -->
              </select>
            </div>
          </div>
        </div>

        <!-- رسائل التنبيه -->
        <div v-if="error" class="alert-container error">
          <i class="fas fa-exclamation-triangle alert-icon"></i>
          <span class="alert-text">{{ error }}</span>
        </div>

        <div v-if="success" class="alert-container success">
          <i class="fas fa-check-circle alert-icon"></i>
          <span class="alert-text">{{ success }}</span>
        </div>

        <!-- حالة التحميل -->
        <div v-if="loading" class="loading-container">
          <div class="spinner">
            <div class="spinner-circle"></div>
          </div>
          <p class="loading-text">جاري تحميل التقارير...</p>
        </div>

        <!-- جدول التقارير -->
        <div v-else-if="reports.length > 0" class="table-container">
          <table class="agricultural-table">
            <thead>
              <tr>
                <th>#</th>
                <th>الاستشاري</th>
                <th>المزرعة</th>
                <th>نوع التقييم</th>
                <th>تاريخ التقييم</th>
                <th>التقييم</th>
                <th>الحالة</th>
                <th>العمليات</th>
              </tr>
            </thead>
            <tbody>
              <tr
                v-for="(report, index) in reports"
                :key="report.id"
                class="report-row"
              >
                <td class="index-cell">{{ (currentPage - 1) * perPage + index + 1 }}</td>
                <td class="user-cell">
                  <div class="user-info">
                    <div class="user-avatar consultant-avatar">
                      <i class="fas fa-user-md"></i>
                    </div>
                    <div class="user-details">
                      <div class="user-name">{{ report.consultant?.name }}</div>
                      <div class="user-meta">{{ report.consultant?.email }}</div>
                    </div>
                  </div>
                </td>
                <td class="farm-cell">
                  <div class="farm-info">
                    <div class="farm-name">{{ report.eval_request?.farm?.name }}</div>
                    <div class="farm-location">
                      <i class="fas fa-map-marker-alt location-icon"></i>
                      {{ report.eval_request?.farm?.location }}
                    </div>
                  </div>
                </td>
                <td class="type-cell">
                  <div class="type-container">
                    <span class="type-badge">{{ getRequestTypeText(report.eval_request?.request_type) }}</span>
                  </div>
                </td>
                <td class="date-cell">
                  <div class="date-info">
                    <i class="fas fa-calendar-alt date-icon"></i>
                    <span class="date-text">{{ formatDate(report.evaluation_date) }}</span>
                  </div>
                </td>
                <td class="rating-cell">
                  <div v-if="report.quality_score" class="rating-stars">
                    <span v-for="i in 5" :key="i"
                          :class="i <= report.quality_score ? 'star filled' : 'star'">
                      ★
                    </span>
                    <span class="rating-text">({{ report.quality_score }}/5)</span>
                  </div>
                  <span v-else class="no-rating">لا يوجد تقييم</span>
                </td>
                <td class="status-cell">
                  <div class="status-indicator">
                    <div class="status-dot" :class="report.is_accepted ? 'accepted' : 'rejected'"></div>
                    <span class="status-text">{{ report.is_accepted ? 'مقبول' : 'مرفوض' }}</span>
                  </div>
                </td>
                <td class="actions-cell">
                  <div class="actions-menu">
                    <button
                      class="action-btn view-btn"
                      @click="viewReport(report)"
                      title="عرض التفاصيل"
                    >
                      <i class="fas fa-eye"></i>
                    </button>

                    <button
                      v-if="canEdit(report)"
                      class="action-btn edit-btn"
                      @click="editReport(report)"
                      title="تعديل"
                    >
                      <i class="fas fa-edit"></i>
                    </button>

                    <button
                      v-if="canDelete(report)"
                      class="action-btn delete-btn"
                      @click="deleteReport(report)"
                      title="حذف"
                    >
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>

          <!-- التصفح -->
          <div class="pagination-container" v-if="totalPages > 1">
            <div class="pagination">
              <button
                class="pagination-btn"
                @click="goToPage(currentPage - 1)"
                :disabled="currentPage === 1"
              >
                <i class="fas fa-chevron-right"></i>
              </button>

              <button
                v-for="page in visiblePages"
                :key="page"
                class="pagination-btn"
                :class="{ active: page === currentPage }"
                @click="goToPage(page)"
              >
                {{ page }}
              </button>

              <button
                class="pagination-btn"
                @click="goToPage(currentPage + 1)"
                :disabled="currentPage === totalPages"
              >
                <i class="fas fa-chevron-left"></i>
              </button>
            </div>
          </div>
        </div>

        <!-- رسالة عدم وجود بيانات -->
        <div v-else class="no-data-container">
          <div class="no-data-icon">
            <i class="fas fa-file-slash"></i>
          </div>
          <h3 class="no-data-title">لا توجد تقارير</h3>
          <p class="no-data-text">لم يتم العثور على أي تقارير في النظام</p>
          <button
            v-if="userRole === 'consultant'"
            class="agricultural-btn primary-btn"
            @click="showCreateForm"
          >
            <i class="fas fa-plus"></i>
            إضافة أول تقرير
          </button>
        </div>
      </div>

      <!-- نافذة إضافة/تعديل التقرير -->
      <div class="modal fade agricultural-modal" id="reportModal" tabindex="-1" role="dialog" aria-labelledby="reportModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
          <div class="modal-content">
            <div class="modal-header agricultural-modal-header">
              <div class="modal-title-container">
                <i class="fas fa-file-medical-alt modal-icon"></i>
                <h5 class="modal-title" id="reportModalLabel">
                  {{ isEditing ? 'تعديل التقرير' : 'إضافة تقرير جديد' }}
                </h5>
              </div>
              <button type="button" class="close" data-dismiss="modal" aria-label="إغلاق">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body agricultural-modal-body">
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
      <div class="modal fade agricultural-modal" id="reportDetailsModal" tabindex="-1" role="dialog" aria-labelledby="reportDetailsModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-xl" role="document">
          <div class="modal-content">
            <div class="modal-header agricultural-modal-header">
              <div class="modal-title-container">
                <i class="fas fa-file-alt modal-icon"></i>
                <h5 class="modal-title" id="reportDetailsModalLabel">
                  تفاصيل التقرير
                </h5>
              </div>
              <button type="button" class="close" data-dismiss="modal" aria-label="إغلاق">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body agricultural-modal-body">
              <div v-if="selectedReport" class="report-details">
                <div class="details-grid">
                  <div class="details-section">
                    <h6 class="section-title">معلومات الاستشاري</h6>
                    <div class="detail-item">
                      <i class="fas fa-user detail-icon"></i>
                      <div class="detail-content">
                        <span class="detail-label">الاسم:</span>
                        <span class="detail-value">{{ selectedReport.consultant?.name }}</span>
                      </div>
                    </div>
                    <div class="detail-item">
                      <i class="fas fa-envelope detail-icon"></i>
                      <div class="detail-content">
                        <span class="detail-label">البريد:</span>
                        <span class="detail-value">{{ selectedReport.consultant?.email }}</span>
                      </div>
                    </div>
                  </div>

                  <div class="details-section">
                    <h6 class="section-title">معلومات المزرعة</h6>
                    <div class="detail-item">
                      <i class="fas fa-leaf detail-icon"></i>
                      <div class="detail-content">
                        <span class="detail-label">اسم المزرعة:</span>
                        <span class="detail-value">{{ selectedReport.eval_request?.farm?.name }}</span>
                      </div>
                    </div>
                    <div class="detail-item">
                      <i class="fas fa-map-marker-alt detail-icon"></i>
                      <div class="detail-content">
                        <span class="detail-label">الموقع:</span>
                        <span class="detail-value">{{ selectedReport.eval_request?.farm?.location }}</span>
                      </div>
                    </div>
                  </div>

                  <div class="details-section full-width">
                    <h6 class="section-title">تفاصيل التقييم</h6>
                    <div class="detail-row">
                      <div class="detail-item">
                        <i class="fas fa-tasks detail-icon"></i>
                        <div class="detail-content">
                          <span class="detail-label">نوع الطلب:</span>
                          <span class="detail-value">{{ getRequestTypeText(selectedReport.eval_request?.request_type) }}</span>
                        </div>
                      </div>
                      <div class="detail-item">
                        <i class="fas fa-calendar-alt detail-icon"></i>
                        <div class="detail-content">
                          <span class="detail-label">تاريخ التقييم:</span>
                          <span class="detail-value">{{ formatDate(selectedReport.evaluation_date) }}</span>
                        </div>
                      </div>
                      <div class="detail-item">
                        <i class="fas fa-info-circle detail-icon"></i>
                        <div class="detail-content">
                          <span class="detail-label">الحالة:</span>
                          <span class="status-badge" :class="selectedReport.is_accepted ? 'accepted' : 'rejected'">
                            {{ selectedReport.is_accepted ? 'مقبول' : 'مرفوض' }}
                          </span>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="details-section full-width" v-if="selectedReport.quality_score">
                    <h6 class="section-title">التقييم</h6>
                    <div class="rating-display">
                      <div class="rating-stars large">
                        <span v-for="i in 5" :key="i"
                              :class="i <= selectedReport.quality_score ? 'star filled' : 'star'">
                          ★
                        </span>
                        <span class="rating-text">({{ selectedReport.quality_score }}/5)</span>
                      </div>
                    </div>
                  </div>

                  <div class="details-section full-width">
                    <h6 class="section-title">نص التقرير</h6>
                    <div class="report-content">
                      {{ selectedReport.report }}
                    </div>
                  </div>

                  <div class="details-section full-width" v-if="selectedReport.notes">
                    <h6 class="section-title">ملاحظات إضافية</h6>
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
  import { Modal } from 'bootstrap';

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
        const modal = new Modal(document.getElementById('reportModal'));
        modal.show();
      };

      // عرض نموذج تعديل تقرير موجود
      const editReport = (report) => {
        isEditing.value = true;
        currentReport.value = { ...report };
        const modal = new Modal(document.getElementById('reportModal'));
        modal.show();
      };

      // عرض تفاصيل تقرير محدد
      const viewReport = async (report) => {
        try {
          const reportDetails = await reportsStore.fetchConsultantReport(report.id);
          selectedReport.value = reportDetails;
          const modal = new Modal(document.getElementById('reportDetailsModal'));
          modal.show();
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
        const modal = Modal.getInstance(document.getElementById('reportModal'));
        modal.hide();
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
  /* تصميم زراعي موحد */
  .agricultural-card {
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
    overflow: hidden;
    background: #ffffff;
    border: 1px solid #e8f5e9;
  }

  .agricultural-header {
    background: linear-gradient(135deg, #4caf50 0%, #4caf50 100%);
    padding: 0;
  }

  .header-content {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 25px;
  }

  .title-section {
    display: flex;
    flex-direction: column;
    gap: 5px;
  }

  .agricultural-icon {
    font-size: 28px;
    color: #bbdefb;
    margin-bottom: 10px;
  }

  .card-title {
    color: white;
    font-weight: 700;
    font-size: 1.5rem;
    margin: 0;
  }

  .card-subtitle {
    color: #e3f2fd;
    font-size: 0.9rem;
    margin: 0;
  }

  .agricultural-body {
    padding: 25px;
  }

  /* أزرار زراعية */
  .agricultural-btn {
    border-radius: 8px;
    padding: 10px 20px;
    font-weight: 600;
    border: none;
    transition: all 0.3s ease;
    cursor: pointer;
    display: inline-flex;
    align-items: center;
    gap: 8px;
  }

  .primary-btn {
    background: linear-gradient(135deg, #4caf50 0%, #4caf50 100%);
    color: white;
    box-shadow: 0 4px 12px rgba(33, 150, 243, 0.3);
  }

  .primary-btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(33, 150, 243, 0.4);
  }

  .primary-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
  }

  /* فلترات البحث */
  .filters-container {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    margin-bottom: 25px;
    gap: 20px;
  }

  .search-section {
    flex: 1;
  }

  .search-box {
    position: relative;
    display: flex;
    align-items: center;
  }

  .search-input {
    width: 100%;
    padding: 12px 45px 12px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 10px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
  }

  .search-input:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(33, 150, 243, 0.2);
  }

  .search-btn {
    position: absolute;
    right: 10px;
    background: #4caf50;
    color: white;
    border: none;
    border-radius: 6px;
    width: 32px;
    height: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
  }

  .search-btn:hover:not(:disabled) {
    background: #4caf50;
  }

  .search-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
  }

  .filter-section {
    display: flex;
    gap: 15px;
  }

  .filter-group {
    display: flex;
    flex-direction: column;
    gap: 5px;
  }

  .filter-label {
    font-size: 0.85rem;
    color: #616161;
    font-weight: 500;
  }

  .filter-select {
    padding: 10px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    background: white;
    font-size: 0.9rem;
    min-width: 150px;
    transition: all 0.3s ease;
  }

  .filter-select:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(33, 150, 243, 0.2);
  }

  /* رسائل التنبيه */
  .alert-container {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 15px 20px;
    border-radius: 10px;
    margin-bottom: 20px;
    animation: fadeIn 0.5s ease-out;
  }

  .alert-container.error {
    background: #ffebee;
    border: 1px solid #ffcdd2;
  }

  .alert-container.success {
    background: #e8f5e9;
    border: 1px solid #c8e6c9;
  }

  .alert-icon {
    font-size: 18px;
    flex-shrink: 0;
  }

  .alert-container.error .alert-icon {
    color: #f44336;
  }

  .alert-container.success .alert-icon {
    color: #4caf50;
  }

  .alert-text {
    font-weight: 500;
  }

  .alert-container.error .alert-text {
    color: #d32f2f;
  }

  .alert-container.success .alert-text {
    color: #388e3c;
  }

  /* تحميل */
  .loading-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
  }

  .spinner {
    width: 50px;
    height: 50px;
    position: relative;
  }

  .spinner-circle {
    width: 100%;
    height: 100%;
    border: 4px solid #e0e0e0;
    border-top: 4px solid #4caf50;
    border-radius: 50%;
    animation: spin 1s linear infinite;
  }

  @keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
  }

  .loading-text {
    margin-top: 15px;
    color: #616161;
    font-weight: 500;
  }

  /* جدول زراعي */
  .table-container {
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  }

  .agricultural-table {
    width: 100%;
    border-collapse: collapse;
  }

  .agricultural-table thead th {
    background: linear-gradient(135deg, #4caf50 0%, #4caf50 100%);
    color: white;
    padding: 16px 20px;
    text-align: right;
    font-weight: 600;
    font-size: 0.95rem;
    border: none;
  }

  .agricultural-table tbody tr {
    border-bottom: 1px solid #f0f0f0;
    transition: all 0.3s ease;
  }

  .agricultural-table tbody tr:hover {
    background-color: #f5f8fd;
  }

  .agricultural-table tbody td {
    padding: 16px 20px;
    vertical-align: middle;
  }

  .index-cell {
    font-weight: 600;
    color: #616161;
    width: 50px;
    text-align: center;
  }

  /* خلية المستشار */
  .user-cell {
    width: 220px;
  }

  .user-info {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .user-avatar {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 18px;
  }

  .consultant-avatar {
    background: linear-gradient(135deg, #4caf50 0%, #4caf50 100%);
  }

  .user-details {
    display: flex;
    flex-direction: column;
  }

  .user-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .user-meta {
    font-size: 0.8rem;
    color: #757575;
  }

  /* خلية المزرعة */
  .farm-cell {
    width: 220px;
  }

  .farm-info {
    display: flex;
    flex-direction: column;
  }

  .farm-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
    margin-bottom: 4px;
  }

  .farm-location {
    display: flex;
    align-items: center;
    gap: 6px;
    font-size: 0.8rem;
    color: #757575;
  }

  .location-icon {
    font-size: 0.8rem;
    color: #4caf50;
  }

  /* خلية نوع الطلب */
  .type-cell {
    width: 120px;
  }

  .type-container {
    display: flex;
    justify-content: center;
  }

  .type-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 8px;
    font-size: 0.85rem;
    font-weight: 600;
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
    color: white;
    text-align: center;
  }

  /* خلية التاريخ */
  .date-cell {
    width: 150px;
  }

  .date-info {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .date-icon {
    color: #4caf50;
    font-size: 0.9rem;
  }

  .date-text {
    font-size: 0.9rem;
    color: #424242;
    font-weight: 500;
  }

  /* خلية التقييم */
  .rating-cell {
    width: 150px;
  }

  .rating-stars {
    display: flex;
    align-items: center;
    gap: 2px;
  }

  .star {
    color: #e0e0e0;
    font-size: 16px;
  }

  .star.filled {
    color: #ffc107;
  }

  .rating-text {
    margin-right: 8px;
    font-size: 0.8rem;
    color: #616161;
  }

  .no-rating {
    color: #9e9e9e;
    font-style: italic;
    font-size: 0.85rem;
  }

  /* خلية الحالة */
  .status-cell {
    width: 100px;
  }

  .status-indicator {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .status-dot {
    width: 10px;
    height: 10px;
    border-radius: 50%;
  }

  .status-dot.accepted {
    background: #4caf50;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.3);
  }

  .status-dot.rejected {
    background: #f44336;
    box-shadow: 0 0 0 3px rgba(244, 67, 54, 0.3);
  }

  .status-text {
    font-size: 0.9rem;
    color: #616161;
  }

  /* خلية العمليات */
  .actions-cell {
    width: 130px;
  }

  .actions-menu {
    display: flex;
    gap: 6px;
    justify-content: center;
  }

  .action-btn {
    width: 36px;
    height: 36px;
    border-radius: 8px;
    border: none;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    font-size: 14px;
  }

  .action-btn::after {
    content: attr(title);
    position: absolute;
    bottom: -30px;
    left: 50%;
    transform: translateX(-50%);
    background: #333;
    color: white;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 0.75rem;
    white-space: nowrap;
    opacity: 0;
    pointer-events: none;
    transition: opacity 0.3s ease;
  }

  .action-btn:hover::after {
    opacity: 1;
  }

  .view-btn {
    background: #e3f2fd;
    color: #4caf50;
  }

  .view-btn:hover {
    background: #bbdefb;
    transform: translateY(-2px);
  }

  .edit-btn {
    background: #fff8e1;
    color: #ff8f00;
  }

  .edit-btn:hover {
    background: #ffecb3;
    transform: translateY(-2px);
  }

  .delete-btn {
    background: #ffebee;
    color: #d32f2f;
  }

  .delete-btn:hover {
    background: #ffcdd2;
    transform: translateY(-2px);
  }

  /* التصفح */
  .pagination-container {
    display: flex;
    justify-content: center;
    padding: 20px;
    border-top: 1px solid #f0f0f0;
  }

  .pagination {
    display: flex;
    gap: 6px;
    align-items: center;
  }

  .pagination-btn {
    min-width: 36px;
    height: 36px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    background: white;
    color: #616161;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .pagination-btn:hover:not(:disabled) {
    border-color: #4caf50;
    color: #4caf50;
  }

  .pagination-btn.active {
    background: #4caf50;
    border-color: #4caf50;
    color: white;
  }

  .pagination-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
  }

  /* رسالة عدم وجود بيانات */
  .no-data-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
  }

  .no-data-icon {
    font-size: 64px;
    color: #e0e0e0;
    margin-bottom: 20px;
  }

  .no-data-title {
    color: #616161;
    font-weight: 600;
    margin-bottom: 10px;
  }

  .no-data-text {
    color: #9e9e9e;
    margin-bottom: 20px;
  }

  /* النافذة المنبثقة */
  .agricultural-modal {
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .agricultural-modal .modal-content {
    border-radius: 16px;
    border: none;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    overflow: hidden;
  }

  .agricultural-modal-header {
    background: linear-gradient(135deg, #4caf50 0%, #43a047 100%);
    color: white;
    border: none;
    padding: 20px 25px;
    display: flex;
    justify-content: space-between;
    align-items: center;
  }

  .modal-title-container {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .modal-icon {
    font-size: 24px;
    color: #bbdefb;
  }

  .agricultural-modal-title {
    font-weight: 700;
    font-size: 1.3rem;
    margin: 0;
  }

  .agricultural-modal-body {
    padding: 25px;
  }

  /* تفاصيل التقرير */
  .report-details {
    padding: 10px;
  }

  .details-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
  }

  .details-section {
    padding: 20px;
    background: #f8f9fa;
    border-radius: 10px;
    border: 1px solid #e9ecef;
  }

  .details-section.full-width {
    grid-column: 1 / -1;
  }

  .section-title {
    color: #4caf50;
    font-weight: 600;
    margin-bottom: 15px;
    padding-bottom: 10px;
    border-bottom: 2px solid #e3f2fd;
  }

  .detail-row {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 15px;
  }

  .detail-item {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .detail-icon {
    color: #2196f3;
    font-size: 18px;
    width: 24px;
    text-align: center;
  }

  .detail-content {
    display: flex;
    flex-direction: column;
  }

  .detail-label {
    font-size: 0.85rem;
    color: #616161;
    margin-bottom: 2px;
  }

  .detail-value {
    font-weight: 500;
    color: #212121;
  }

  .status-badge {
    display: inline-block;
    padding: 4px 12px;
    border-radius: 20px;
    font-size: 0.85rem;
    font-weight: 500;
  }

  .status-badge.accepted {
    background: #e8f5e9;
    color: #388e3c;
  }

  .status-badge.rejected {
    background: #ffebee;
    color: #d32f2f;
  }

  .rating-display {
    display: flex;
    justify-content: center;
    padding: 15px;
    background: white;
    border-radius: 10px;
    border: 1px solid #ffecb3;
  }

  .rating-stars.large .star {
    font-size: 24px;
    margin: 0 4px;
  }

  .report-content,
  .notes-content {
    background: white;
    padding: 20px;
    border-radius: 10px;
    border: 1px solid #e9ecef;
    line-height: 1.6;
    white-space: pre-wrap;
    font-size: 0.95rem;
  }

  .notes-content {
    border-left: 4px solid #ffc107;
  }

  /* تأثيرات حركية */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .agricultural-card {
    animation: fadeIn 0.6s ease-out;
  }

  .agricultural-table tbody tr {
    animation: fadeIn 0.5s ease-out;
  }

  /* تصميم متجاوب */
  @media (max-width: 768px) {
    .header-content {
      flex-direction: column;
      align-items: flex-start;
      gap: 15px;
    }

    .filters-container {
      flex-direction: column;
      align-items: stretch;
    }

    .filter-section {
      flex-direction: column;
    }

    .filter-select {
      min-width: 100%;
    }

    .details-grid {
      grid-template-columns: 1fr;
    }

    .detail-row {
      grid-template-columns: 1fr;
    }

    .agricultural-table {
      font-size: 0.85rem;
    }

    .agricultural-table thead th,
    .agricultural-table tbody td {
      padding: 12px 15px;
    }

    .user-cell,
    .farm-cell {
      width: auto;
    }

    .actions-menu {
      flex-wrap: wrap;
    }
  }
  </style>

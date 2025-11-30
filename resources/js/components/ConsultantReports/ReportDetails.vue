<template>
  <div class="report-details">
    <!-- رأس الصفحة -->
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h2 class="h3 mb-1">تفاصيل التقرير الاستشاري</h2>
        <p class="text-muted">عرض وإدارة تفاصيل التقرير الاستشاري</p>
      </div>
      <div class="d-flex gap-2">
        <button
          v-if="canEditReport"
          @click="editReport"
          class="btn btn-outline-primary"
        >
          <i class="fas fa-edit"></i>
          تعديل التقرير
        </button>
        <button
          @click="$router.go(-1)"
          class="btn btn-outline-secondary"
        >
          <i class="fas fa-arrow-right"></i>
          رجوع
        </button>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="text-center py-5">
      <div class="spinner-border text-primary" role="status">
        <span class="visually-hidden">جاري التحميل...</span>
      </div>
      <p class="mt-2 text-muted">جاري تحميل بيانات التقرير...</p>
    </div>

    <!-- محتوى التقرير -->
    <div v-else-if="report" class="row">
      <div class="col-lg-8">
        <!-- معلومات التقرير الرئيسية -->
        <div class="card mb-4">
          <div class="card-header">
            <div class="d-flex justify-content-between align-items-start">
              <div>
                <h5 class="card-title mb-1">
                  <i class="fas fa-file-alt text-primary"></i>
                  {{ report.title }}
                </h5>
                <p class="text-muted small mb-0">
                  تقرير رقم: {{ report.id }}
                </p>
              </div>
              <span
                class="badge fs-6"
                :class="getStatusBadgeClass(report.status)"
              >
                {{ getStatusLabel(report.status) }}
              </span>
            </div>
          </div>
          <div class="card-body">
            <!-- نوع التقرير -->
            <div class="row mb-3">
              <div class="col-sm-3">
                <strong>نوع التقرير:</strong>
              </div>
              <div class="col-sm-9">
                <span class="badge bg-info">{{ getReportTypeLabel(report.report_type) }}</span>
              </div>
            </div>

            <!-- محتوى التقرير -->
            <div class="row mb-3">
              <div class="col-sm-3">
                <strong>محتوى التقرير:</strong>
              </div>
              <div class="col-sm-9">
                <div class="content-box p-3 bg-light rounded">
                  <div v-html="formatContent(report.content)"></div>
                </div>
              </div>
            </div>

            <!-- التوصيات -->
            <div v-if="report.recommendations" class="row mb-3">
              <div class="col-sm-3">
                <strong>التوصيات:</strong>
              </div>
              <div class="col-sm-9">
                <div class="recommendations-box p-3 bg-success bg-opacity-10 border border-success rounded">
                  <i class="fas fa-lightbulb text-success"></i>
                  <div v-html="formatContent(report.recommendations)" class="mt-2"></div>
                </div>
              </div>
            </div>

            <!-- تاريخ الإنشاء -->
            <div class="row mb-3">
              <div class="col-sm-3">
                <strong>تاريخ الإنشاء:</strong>
              </div>
              <div class="col-sm-9">
                <i class="fas fa-calendar-alt text-muted"></i>
                {{ formatDate(report.created_at) }}
              </div>
            </div>

            <!-- تاريخ آخر تحديث -->
            <div v-if="report.updated_at !== report.created_at" class="row">
              <div class="col-sm-3">
                <strong>آخر تحديث:</strong>
              </div>
              <div class="col-sm-9">
                <i class="fas fa-sync-alt text-muted"></i>
                {{ formatDate(report.updated_at) }}
              </div>
            </div>
          </div>
        </div>

        <!-- معلومات الاستشاري -->
        <div class="card mb-4">
          <div class="card-header">
            <h6 class="card-title mb-0">
              <i class="fas fa-user-tie text-success"></i>
              معلومات الاستشاري
            </h6>
          </div>
          <div class="card-body">
            <div class="row">
              <div class="col-md-6">
                <div class="consultant-info">
                  <div class="fw-bold">{{ report.consultant?.name || 'غير محدد' }}</div>
                  <div class="text-muted small">{{ report.consultant?.email || 'غير محدد' }}</div>
                </div>
              </div>
              <div class="col-md-6">
                <div class="text-md-end">
                  <span class="badge bg-success">استشاري</span>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- معلومات طلب التقييم المرتبط -->
        <div v-if="report.eval_request" class="card">
          <div class="card-header">
            <h6 class="card-title mb-0">
              <i class="fas fa-clipboard-list text-warning"></i>
              طلب التقييم المرتبط
            </h6>
          </div>
          <div class="card-body">
            <div class="row">
              <div class="col-md-6">
                <div class="mb-2">
                  <strong>نوع الطلب:</strong>
                  <span class="badge bg-warning ms-2">{{ getRequestTypeLabel(report.eval_request.request_type) }}</span>
                </div>
                <div class="mb-2">
                  <strong>وصف الطلب:</strong>
                  <p class="text-muted small mb-0">{{ report.eval_request.description }}</p>
                </div>
              </div>
              <div class="col-md-6">
                <div class="mb-2">
                  <strong>تاريخ الطلب:</strong>
                  <div class="text-muted small">{{ formatDate(report.eval_request.requested_date) }}</div>
                </div>
                <div class="mb-2">
                  <strong>حالة الطلب:</strong>
                  <span
                    class="badge"
                    :class="getRequestStatusBadgeClass(report.eval_request.status)"
                  >
                    {{ getRequestStatusLabel(report.eval_request.status) }}
                  </span>
                </div>
              </div>
            </div>

            <!-- معلومات المزارع والمزرعة -->
            <hr />
            <div class="row">
              <div class="col-md-6">
                <div v-if="report.eval_request.farmer">
                  <strong>المزارع:</strong>
                  <div class="text-muted">{{ report.eval_request.farmer.name }}</div>
                </div>
              </div>
              <div class="col-md-6">
                <div v-if="report.eval_request.farm">
                  <strong>المزرعة:</strong>
                  <div class="text-muted">{{ report.eval_request.farm.name }}</div>
                  <div class="text-muted small">{{ report.eval_request.farm.location }}</div>
                </div>
              </div>
            </div>

            <!-- رابط لعرض طلب التقييم -->
            <div class="mt-3">
              <button
                @click="viewEvalRequest(report.eval_request.id)"
                class="btn btn-outline-primary btn-sm"
              >
                <i class="fas fa-eye"></i>
                عرض طلب التقييم
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- الشريط الجانبي -->
      <div class="col-lg-4">
        <!-- إجراءات سريعة -->
        <div class="card mb-4">
          <div class="card-header">
            <h6 class="card-title mb-0">
              <i class="fas fa-bolt text-warning"></i>
              إجراءات سريعة
            </h6>
          </div>
          <div class="card-body">
            <div class="d-grid gap-2">
              <button
                v-if="canEditReport"
                @click="editReport"
                class="btn btn-primary btn-sm"
              >
                <i class="fas fa-edit"></i>
                تعديل التقرير
              </button>
              <button
                v-if="canDeleteReport"
                @click="deleteReport"
                class="btn btn-danger btn-sm"
              >
                <i class="fas fa-trash"></i>
                حذف التقرير
              </button>
              <button
                @click="printReport"
                class="btn btn-info btn-sm"
              >
                <i class="fas fa-print"></i>
                طباعة التقرير
              </button>
              <button
                @click="exportReport"
                class="btn btn-success btn-sm"
              >
                <i class="fas fa-download"></i>
                تصدير PDF
              </button>
            </div>
          </div>
        </div>

        <!-- إحصائيات التقرير -->
        <div class="card mb-4">
          <div class="card-header">
            <h6 class="card-title mb-0">
              <i class="fas fa-chart-line text-info"></i>
              إحصائيات التقرير
            </h6>
          </div>
          <div class="card-body">
            <div class="row g-2">
              <div class="col-6 text-center">
                <div class="stat-box p-2 bg-light rounded">
                  <div class="h6 mb-1">{{ getContentWordCount() }}</div>
                  <div class="small text-muted">عدد الكلمات</div>
                </div>
              </div>
              <div class="col-6 text-center">
                <div class="stat-box p-2 bg-light rounded">
                  <div class="h6 mb-1">{{ getDaysOld() }}</div>
                  <div class="small text-muted">عمر التقرير (يوم)</div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- معلومات إضافية -->
        <div class="card">
          <div class="card-header">
            <h6 class="card-title mb-0">
              <i class="fas fa-info-circle text-primary"></i>
              معلومات إضافية
            </h6>
          </div>
          <div class="card-body">
            <div class="small text-muted">
              <div class="mb-2">
                <strong>معرف التقرير:</strong> {{ report.id }}
              </div>
              <div class="mb-2">
                <strong>معرف طلب التقييم:</strong> {{ report.eval_request_id || 'غير محدد' }}
              </div>
              <div class="mb-2">
                <strong>معرف الاستشاري:</strong> {{ report.consultant_id }}
              </div>
              <div>
                <strong>آخر تحديث:</strong> {{ formatDate(report.updated_at) }}
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- رسالة عدم العثور على التقرير -->
    <div v-else-if="!loading" class="text-center py-5">
      <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
      <h5 class="text-muted">لم يتم العثور على التقرير</h5>
      <p class="text-muted">التقرير المطلوب غير موجود أو تم حذفه.</p>
      <button
        @click="$router.push({ name: 'consultant-reports.index' })"
        class="btn btn-primary"
      >
        <i class="fas fa-list"></i>
        العودة لقائمة التقارير
      </button>
    </div>

    <!-- Modal تأكيد الحذف -->
    <div class="modal fade" id="deleteModal" tabindex="-1" ref="deleteModal">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">تأكيد الحذف</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body">
            <div class="text-center">
              <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
              <p>هل أنت متأكد من حذف التقرير "{{ report?.title }}"؟</p>
              <p class="text-danger small">هذا الإجراء لا يمكن التراجع عنه.</p>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
              إلغاء
            </button>
            <button type="button" class="btn btn-danger" @click="confirmDelete">
              <i class="fas fa-trash"></i>
              حذف
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, computed, onMounted, nextTick } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useConsultantReportsStore } from '../../stores/consultantReports'
import { useAuthStore } from '../../stores/auth'
import { Modal } from 'bootstrap'

export default {
  name: 'ReportDetails',
  setup() {
    const router = useRouter()
    const route = useRoute()
    const consultantReportsStore = useConsultantReportsStore()
    const authStore = useAuthStore()

    // المتغيرات المتفاعلة
    const loading = ref(false)
    const report = ref(null)
    const deleteModal = ref(null)

    // البيانات المحسوبة
    const reportId = computed(() => route.params.id)

    const canEditReport = computed(() => {
      if (!report.value) return false
      return authStore.user?.role === 'admin' ||
             (authStore.user?.role === 'consultant' && report.value.consultant_id === authStore.user?.id)
    })

    const canDeleteReport = computed(() => {
      if (!report.value) return false
      return authStore.user?.role === 'admin' ||
             (authStore.user?.role === 'consultant' && report.value.consultant_id === authStore.user?.id)
    })

    // الوظائف
    const loadReport = async () => {
      loading.value = true
      try {
        report.value = await consultantReportsStore.fetchReport(reportId.value)
      } catch (error) {
        console.error('خطأ في تحميل التقرير:', error)
        if (error.response?.status === 404) {
          report.value = null
        }
      } finally {
        loading.value = false
      }
    }

    const editReport = () => {
      router.push({
        name: 'consultant-reports.edit',
        params: { id: reportId.value }
      })
    }

    const deleteReport = () => {
      const modal = new Modal(deleteModal.value)
      modal.show()
    }

    const confirmDelete = async () => {
      try {
        await consultantReportsStore.deleteReport(reportId.value)
        const modal = Modal.getInstance(deleteModal.value)
        modal.hide()
        router.push({ name: 'consultant-reports.index' })
      } catch (error) {
        console.error('خطأ في حذف التقرير:', error)
      }
    }

    const viewEvalRequest = (id) => {
      router.push({ name: 'eval-requests.show', params: { id } })
    }

    const printReport = () => {
      window.print()
    }

    const exportReport = async () => {
      try {
        // يمكن إضافة منطق تصدير PDF هنا
        alert('سيتم تطبيق ميزة التصدير قريباً')
      } catch (error) {
        console.error('خطأ في تصدير التقرير:', error)
      }
    }

    const getContentWordCount = () => {
      if (!report.value?.content) return 0
      return report.value.content.split(/\s+/).length
    }

    const getDaysOld = () => {
      if (!report.value?.created_at) return 0
      const createdDate = new Date(report.value.created_at)
      const now = new Date()
      const diffTime = Math.abs(now - createdDate)
      return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
    }

    // وظائف التنسيق
    const formatDate = (date) => {
      if (!date) return 'غير محدد'
      return new Intl.DateTimeFormat('ar-YE', {
        year: 'numeric',
        month: 'long',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
      }).format(new Date(date))
    }

    const formatContent = (content) => {
      if (!content) return ''
      // تحويل النص المكتوب بسطور جديدة إلى HTML
      return content.replace(/\n/g, '<br>')
    }

    const getStatusLabel = (status) => {
      const statuses = {
        draft: 'مسودة',
        completed: 'مكتمل',
        published: 'منشور',
        archived: 'مؤرشف'
      }
      return statuses[status] || status
    }

    const getStatusBadgeClass = (status) => {
      const classes = {
        draft: 'bg-warning',
        completed: 'bg-success',
        published: 'bg-primary',
        archived: 'bg-secondary'
      }
      return classes[status] || 'bg-secondary'
    }

    const getReportTypeLabel = (type) => {
      const types = {
        soil_analysis: 'تحليل التربة',
        crop_assessment: 'تقييم المحاصيل',
        irrigation_review: 'مراجعة الري',
        pest_control: 'مكافحة الآفات',
        general_consultation: 'استشارة عامة',
        other: 'أخرى'
      }
      return types[type] || type
    }

    const getRequestTypeLabel = (type) => {
      const types = {
        soil_analysis: 'تحليل التربة',
        crop_consultation: 'استشارة المحاصيل',
        irrigation_assessment: 'تقييم الري',
        pest_control: 'مكافحة الآفات',
        general_inspection: 'فحص عام',
        other: 'أخرى'
      }
      return types[type] || type
    }

    const getRequestStatusLabel = (status) => {
      const statuses = {
        pending: 'معلق',
        assigned: 'مُعين',
        in_progress: 'جاري التنفيذ',
        completed: 'مكتمل',
        cancelled: 'ملغي'
      }
      return statuses[status] || status
    }

    const getRequestStatusBadgeClass = (status) => {
      const classes = {
        pending: 'bg-warning',
        assigned: 'bg-info',
        in_progress: 'bg-primary',
        completed: 'bg-success',
        cancelled: 'bg-danger'
      }
      return classes[status] || 'bg-secondary'
    }

    // دورة حياة المكون
    onMounted(async () => {
      await nextTick()
      await loadReport()
    })

    return {
      // المتغيرات
      loading,
      report,
      deleteModal,
      canEditReport,
      canDeleteReport,

      // الوظائف
      editReport,
      deleteReport,
      confirmDelete,
      viewEvalRequest,
      printReport,
      exportReport,
      getContentWordCount,
      getDaysOld,

      // وظائف التنسيق
      formatDate,
      formatContent,
      getStatusLabel,
      getStatusBadgeClass,
      getReportTypeLabel,
      getRequestTypeLabel,
      getRequestStatusLabel,
      getRequestStatusBadgeClass
    }
  }
}
</script>

<style scoped>
.report-details {
  padding: 1rem 0;
}

.content-box {
  max-height: 400px;
  overflow-y: auto;
  white-space: pre-wrap;
  word-wrap: break-word;
}

.recommendations-box {
  border-left: 4px solid var(--bs-success);
}

.consultant-info {
  display: flex;
  flex-direction: column;
}

.stat-box {
  transition: all 0.3s ease;
}

.stat-box:hover {
  background-color: #e9ecef !important;
  transform: translateY(-2px);
}

.card {
  box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
  border: 1px solid rgba(0, 0, 0, 0.125);
}

.spinner-border {
  width: 3rem;
  height: 3rem;
}

@media print {
  .card {
    border: none !important;
    box-shadow: none !important;
  }

  .btn, .modal, .sidebar {
    display: none !important;
  }
}

@media (max-width: 768px) {
  .d-flex.justify-content-between {
    flex-direction: column;
    gap: 1rem;
  }

  .content-box {
    max-height: 300px;
  }
}
</style>

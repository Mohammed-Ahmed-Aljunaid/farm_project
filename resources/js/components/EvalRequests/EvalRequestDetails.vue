<template>
  <div class="container-fluid">
    <div class="card">
      <div class="card-header d-flex justify-content-between align-items-center">
        <h4 class="card-title mb-0">
          <i class="fas fa-clipboard-list"></i>
          تفاصيل طلب التقييم
        </h4>
        <div class="btn-group">
          <router-link
            :to="{ name: 'eval-requests.edit', params: { id: evalRequest.id } }"
            class="btn btn-primary btn-sm"
            v-if="canEdit"
          >
            <i class="fas fa-edit"></i>
            تعديل
            
          </router-link>
          <router-link
            to="/app/eval-requests"
            class="btn btn-secondary btn-sm"
          >
            <i class="fas fa-arrow-right"></i>
            العودة للقائمة
          </router-link>
        </div>
      </div>

      <div class="card-body">
        <div v-if="loading" class="text-center">
          <div class="spinner-border text-primary" role="status">
            <span class="visually-hidden">جاري التحميل...</span>
          </div>
        </div>

        <div v-else-if="error" class="alert alert-danger">
          <i class="fas fa-exclamation-triangle"></i>
          {{ error }}
        </div>

        <div v-else-if="evalRequest" class="row">
          <!-- المعلومات الأساسية -->
          <div class="col-md-6">
            <div class="card h-100">
              <div class="card-header">
                <h5 class="card-title mb-0">
                  <i class="fas fa-info-circle"></i>
                  المعلومات الأساسية
                </h5>
              </div>
              <div class="card-body">
                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>رقم الطلب:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ evalRequest.id }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>نوع الطلب:</strong>
                  </div>
                  <div class="col-sm-8">
                    <span class="badge bg-info">{{ getRequestTypeLabel(evalRequest.request_type) }}</span>
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>الحالة:</strong>
                  </div>
                  <div class="col-sm-8">
                    <span class="badge" :class="getStatusBadgeClass(evalRequest.status)">
                      {{ getStatusLabel(evalRequest.status) }}
                    </span>
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>تاريخ الطلب:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ formatDate(evalRequest.requested_date) }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>تاريخ الإنشاء:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ formatDate(evalRequest.created_at) }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>آخر تحديث:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ formatDate(evalRequest.updated_at) }}
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- معلومات المزارع والمزرعة -->
          <div class="col-md-6">
            <div class="card h-100">
              <div class="card-header">
                <h5 class="card-title mb-0">
                  <i class="fas fa-user-tie"></i>
                  معلومات المزارع والمزرعة
                </h5>
              </div>
              <div class="card-body">
                <div v-if="evalRequest.farmer">
                  <h6 class="text-primary">بيانات المزارع:</h6>
                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>الاسم:</strong>
                    </div>
                    <div class="col-sm-8">
                      <router-link
                        :to="{ name: 'farmers.show', params: { id: evalRequest.farmer.id } }"
                        class="text-decoration-none"
                      >
                        {{ evalRequest.farmer.name }}
                      </router-link>
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>البريد الإلكتروني:</strong>
                    </div>
                    <div class="col-sm-8">
                      {{ evalRequest.farmer.email }}
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>الهاتف:</strong>
                    </div>
                    <div class="col-sm-8">
                      {{ evalRequest.farmer.phone }}
                    </div>
                  </div>
                </div>

                <div v-if="evalRequest.farm" class="mt-3">
                  <h6 class="text-success">بيانات المزرعة:</h6>
                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>اسم المزرعة:</strong>
                    </div>
                    <div class="col-sm-8">
                      <router-link
                        :to="{ name: 'farms.show', params: { id: evalRequest.farm.id } }"
                        class="text-decoration-none"
                      >
                        {{ evalRequest.farm.name }}
                      </router-link>
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>الموقع:</strong>
                    </div>
                    <div class="col-sm-8">
                      {{ evalRequest.farm.location }}
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>المساحة:</strong>
                    </div>
                    <div class="col-sm-8">
                      {{ evalRequest.farm.size }} متر مربع
                    </div>
                  </div>
                </div>

                <div v-if="!evalRequest.farmer && !evalRequest.farm" class="text-muted">
                  <p>لا توجد معلومات متاحة</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- وصف الطلب -->
        <div v-if="evalRequest && evalRequest.description" class="row mt-4">
          <div class="col-12">
            <div class="card">
              <div class="card-header">
                <h5 class="card-title mb-0">
                  <i class="fas fa-file-alt"></i>
                  وصف الطلب
                </h5>
              </div>
              <div class="card-body">
                <div class="alert alert-light">
                  <p class="mb-0">{{ evalRequest.description }}</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- التقرير الاستشاري -->
        <div v-if="evalRequest && evalRequest.consultant_report" class="row mt-4">
          <div class="col-12">
            <div class="card">
              <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="card-title mb-0">
                  <i class="fas fa-file-medical"></i>
                  التقرير الاستشاري
                </h5>
                <router-link
                  :to="{ name: 'consultant-reports.show', params: { id: evalRequest.consultant_report.id } }"
                  class="btn btn-primary btn-sm"
                >
                  <i class="fas fa-eye"></i>
                  عرض التقرير كاملاً
                </router-link>
              </div>
              <div class="card-body">
                <div class="row">
                  <div class="col-md-6">
                    <div class="row mb-3">
                      <div class="col-sm-4">
                        <strong>عنوان التقرير:</strong>
                      </div>
                      <div class="col-sm-8">
                        {{ evalRequest.consultant_report.title }}
                      </div>
                    </div>

                    <div class="row mb-3">
                      <div class="col-sm-4">
                        <strong>نوع التقرير:</strong>
                      </div>
                      <div class="col-sm-8">
                        <span class="badge bg-warning">
                          {{ getReportTypeLabel(evalRequest.consultant_report.report_type) }}
                        </span>
                      </div>
                    </div>

                    <div class="row mb-3">
                      <div class="col-sm-4">
                        <strong>حالة التقرير:</strong>
                      </div>
                      <div class="col-sm-8">
                        <span class="badge" :class="getReportStatusBadgeClass(evalRequest.consultant_report.status)">
                          {{ getReportStatusLabel(evalRequest.consultant_report.status) }}
                        </span>
                      </div>
                    </div>

                    <div class="row mb-3">
                      <div class="col-sm-4">
                        <strong>تاريخ التقرير:</strong>
                      </div>
                      <div class="col-sm-8">
                        {{ formatDate(evalRequest.consultant_report.created_at) }}
                      </div>
                    </div>
                  </div>

                  <div class="col-md-6">
                    <div v-if="evalRequest.consultant_report.content" class="alert alert-info">
                      <h6><strong>ملخص التقرير:</strong></h6>
                      <p>{{ truncateText(evalRequest.consultant_report.content, 200) }}</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- التحكم في الحالة -->
        <div v-if="evalRequest && canUpdateStatus" class="row mt-4">
          <div class="col-12">
            <div class="card">
              <div class="card-header">
                <h5 class="card-title mb-0">
                  <i class="fas fa-cogs"></i>
                  إدارة الطلب
                </h5>
              </div>
              <div class="card-body">
                <div class="row">
                  <div class="col-md-6">
                    <div class="form-group">
                      <label for="status" class="form-label">تحديث حالة الطلب:</label>
                      <select
                        id="status"
                        v-model="selectedStatus"
                        class="form-select"
                        :disabled="statusLoading"
                      >
                        <option value="pending">في انتظار المراجعة</option>
                        <option value="in_progress">قيد المراجعة</option>
                        <option value="completed">مكتمل</option>
                        <option value="rejected">مرفوض</option>
                        <option value="cancelled">ملغي</option>
                      </select>
                    </div>
                  </div>
                  <div class="col-md-6 d-flex align-items-end">
                    <button
                      @click="updateStatus"
                      class="btn btn-primary"
                      :disabled="statusLoading || selectedStatus === evalRequest.status"
                    >
                      <i class="fas fa-save"></i>
                      {{ statusLoading ? 'جاري التحديث...' : 'تحديث الحالة' }}
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- الأعمال السريعة -->
        <div v-if="evalRequest && canEdit" class="row mt-4">
          <div class="col-12">
            <div class="card">
              <div class="card-header">
                <h5 class="card-title mb-0">
                  <i class="fas fa-tools"></i>
                  الأعمال السريعة
                </h5>
              </div>
              <div class="card-body">
                <div class="btn-group" role="group">
                  <router-link
                    :to="{ name: 'eval-requests.edit', params: { id: evalRequest.id } }"
                    class="btn btn-primary btn-sm"
                  >
                    <i class="fas fa-edit"></i>
                    تعديل الطلب
                  </router-link>

                  <button
                    v-if="!evalRequest.consultant_report && currentUser.role === 'consultant'"
                    @click="createReport"
                    class="btn btn-success btn-sm"
                  >
                    <i class="fas fa-plus"></i>
                    إنشاء تقرير استشاري
                  </button>

                  <button
                    @click="deleteRequest"
                    class="btn btn-danger btn-sm"
                    :disabled="deleteLoading"
                  >
                    <i class="fas fa-trash"></i>
                    حذف الطلب
                  </button>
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
import { mapActions, mapState } from 'pinia'
import { useEvalRequestsStore } from '@/stores/evalRequests'
import { useAuthStore } from '@/stores/auth'

export default {
  name: 'EvalRequestDetails',

  data() {
    return {
      loading: false,
      error: null,
      statusLoading: false,
      deleteLoading: false,
      selectedStatus: null
    }
  },

  computed: {
    ...mapState(useEvalRequestsStore, ['evalRequest']),
    ...mapState(useAuthStore, ['currentUser']),

    evalRequestId() {
      return this.$route.params.id
    },

    canEdit() {
      return this.currentUser?.role === 'admin' ||
             (this.currentUser?.role === 'farmer' && this.evalRequest?.farmer_id === this.currentUser?.farmer?.id)
    },

    canUpdateStatus() {
      return this.currentUser?.role === 'admin' || this.currentUser?.role === 'consultant'
    }
  },

  async mounted() {
    await this.loadEvalRequestDetails()
  },

  methods: {
    ...mapActions(useEvalRequestsStore, ['fetchEvalRequest', 'updateStatus', 'deleteEvalRequest']),

    async loadEvalRequestDetails() {
      this.loading = true
      this.error = null

      try {
        await this.fetchEvalRequest(this.evalRequestId)
        this.selectedStatus = this.evalRequest?.status
      } catch (error) {
        console.error('Error loading eval request details:', error)
        this.error = 'حدث خطأ في تحميل بيانات طلب التقييم'
      } finally {
        this.loading = false
      }
    },

    async updateStatus() {
      if (!this.selectedStatus || this.selectedStatus === this.evalRequest.status) {
        return
      }

      this.statusLoading = true
      try {
        await this.updateStatus({
          id: this.evalRequest.id,
          status: this.selectedStatus
        })
        this.$toast.success('تم تحديث حالة الطلب بنجاح')
      } catch (error) {
        console.error('Error updating status:', error)
        this.$toast.error('حدث خطأ في تحديث حالة الطلب')
        this.selectedStatus = this.evalRequest.status
      } finally {
        this.statusLoading = false
      }
    },

    createReport() {
      this.$router.push({
        name: 'consultant-reports.create',
        query: { eval_request_id: this.evalRequest.id }
      })
    },

    async deleteRequest() {
      if (!confirm('هل أنت متأكد من حذف هذا الطلب؟ هذا الإجراء لا يمكن التراجع عنه.')) {
        return
      }

      this.deleteLoading = true
      try {
        await this.deleteEvalRequest(this.evalRequest.id)
        this.$toast.success('تم حذف الطلب بنجاح')
        this.$router.push('/app/eval-requests')
      } catch (error) {
        console.error('Error deleting request:', error)
        this.$toast.error('حدث خطأ في حذف الطلب')
      } finally {
        this.deleteLoading = false
      }
    },

    getRequestTypeLabel(type) {
      const types = {
        'soil_analysis': 'تحليل التربة',
        'crop_evaluation': 'تقييم المحاصيل',
        'irrigation_assessment': 'تقييم نظام الري',
        'pest_control': 'مكافحة الآفات',
        'general_consultation': 'استشارة عامة',
        'farm_management': 'إدارة المزرعة'
      }
      return types[type] || type
    },

    getStatusLabel(status) {
      const statuses = {
        'pending': 'في انتظار المراجعة',
        'in_progress': 'قيد المراجعة',
        'completed': 'مكتمل',
        'rejected': 'مرفوض',
        'cancelled': 'ملغي'
      }
      return statuses[status] || status
    },

    getStatusBadgeClass(status) {
      const classes = {
        'pending': 'bg-warning',
        'in_progress': 'bg-info',
        'completed': 'bg-success',
        'rejected': 'bg-danger',
        'cancelled': 'bg-secondary'
      }
      return classes[status] || 'bg-secondary'
    },

    getReportTypeLabel(type) {
      const types = {
        'soil_analysis': 'تحليل التربة',
        'crop_evaluation': 'تقييم المحاصيل',
        'irrigation_assessment': 'تقييم نظام الري',
        'pest_control': 'مكافحة الآفات',
        'general_consultation': 'استشارة عامة'
      }
      return types[type] || type
    },

    getReportStatusLabel(status) {
      const statuses = {
        'draft': 'مسودة',
        'completed': 'مكتمل',
        'reviewed': 'تم المراجعة',
        'approved': 'معتمد'
      }
      return statuses[status] || status
    },

    getReportStatusBadgeClass(status) {
      const classes = {
        'draft': 'bg-secondary',
        'completed': 'bg-success',
        'reviewed': 'bg-info',
        'approved': 'bg-primary'
      }
      return classes[status] || 'bg-secondary'
    },

    truncateText(text, length) {
      if (!text) return ''
      return text.length > length ? text.substring(0, length) + '...' : text
    },

    formatDate(date) {
      if (!date) return '-'
      return new Date(date).toLocaleDateString('ar-SA', {
        year: 'numeric',
        month: 'long',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
      })
    }
  }
}
</script>

<style scoped>
.card {
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.badge {
  font-size: 0.875em;
}

.btn-group .btn {
  margin-left: 5px;
}

.row.mb-3 {
  border-bottom: 1px solid #eee;
  padding-bottom: 10px;
}

.row.mb-3:last-child {
  border-bottom: none;
}

.alert-light {
  background-color: #f8f9fa;
  border: 1px solid #dee2e6;
}

h6.text-primary, h6.text-success {
  margin-bottom: 15px;
  padding-bottom: 8px;
  border-bottom: 1px solid #eee;
}
</style>

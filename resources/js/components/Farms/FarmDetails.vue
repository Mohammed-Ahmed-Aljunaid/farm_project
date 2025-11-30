<template>
  <div class="container-fluid">
    <div class="card">
      <div class="card-header d-flex justify-content-between align-items-center">
        <h4 class="card-title mb-0">
          <i class="fas fa-seedling"></i>
          تفاصيل المزرعة
        </h4>
        <div class="btn-group">
          <router-link
            :to="{ name: 'farms.edit', params: { id: farm.id } }"
            class="btn btn-primary btn-sm"
            v-if="canEdit"
          >
            <i class="fas fa-edit"></i>
            تعديل
          </router-link>
          <router-link
            to="/app/farms"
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

        <div v-else-if="farm" class="row">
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
                    <strong>رقم المزرعة:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ farm.id }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>اسم المزرعة:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ farm.name }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>الموقع:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ farm.location }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>المساحة:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ farm.area }} هكتار
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>نوع التربة:</strong>
                  </div>
                  <div class="col-sm-8">
                    <span class="badge bg-info">{{ getSoilTypeLabel(farm.soil_type) }}</span>
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>مصدر المياه:</strong>
                  </div>
                  <div class="col-sm-8">
                    <span class="badge bg-success">{{ farm.water_source || 'غير محدد' }}</span>
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>المحصول الرئيسي:</strong>
                  </div>
                  <div class="col-sm-8">
                    <span class="badge bg-primary">{{ farm.crop }}</span>
                  </div>
                </div>

                <div class="row mb-3" v-if="farm.crops_grown">
                  <div class="col-sm-4">
                    <strong>المحاصيل المنزرعة:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ farm.crops_grown }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>الحالة:</strong>
                  </div>
                  <div class="col-sm-8">
                    <span class="badge" :class="getStatusBadgeClass(farm.status)">
                      {{ getStatusLabel(farm.status) }}
                    </span>
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>تاريخ الإنشاء:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ formatDate(farm.created_at) }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>آخر تحديث:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ formatDate(farm.updated_at) }}
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- معلومات المزارع -->
          <div class="col-md-6">
            <div class="card h-100">
              <div class="card-header">
                <h5 class="card-title mb-0">
                  <i class="fas fa-user-tie"></i>
                  معلومات المزارع
                </h5>
              </div>
              <div class="card-body">
                <div v-if="farm.farmer">
                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>الاسم:</strong>
                    </div>
                    <div class="col-sm-8">
                      <router-link
                        :to="{ name: 'farmers.show', params: { id: farm.farmer.id } }"
                        class="text-decoration-none"
                      >
                        {{ farm.farmer.name }}
                      </router-link>
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>البريد الإلكتروني:</strong>
                    </div>
                    <div class="col-sm-8">
                      {{ farm.farmer.email }}
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>الهاتف:</strong>
                    </div>
                    <div class="col-sm-8">
                      {{ farm.farmer.phone }}
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>سنوات الخبرة:</strong>
                    </div>
                    <div class="col-sm-8">
                      {{ farm.farmer.experience_years }} سنة
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-4">
                      <strong>التخصص:</strong>
                    </div>
                    <div class="col-sm-8">
                      {{ farm.farmer.specialization }}
                    </div>
                  </div>
                </div>
                <div v-else class="text-muted">
                  <p>لا توجد معلومات المزارع متاحة</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- إحصائيات المزرعة -->
        <div v-if="farm" class="row mt-4">
          <div class="col-12">
            <div class="card">
              <div class="card-header">
                <h5 class="card-title mb-0">
                  <i class="fas fa-chart-bar"></i>
                  إحصائيات المزرعة
                </h5>
              </div>
              <div class="card-body">
                <div class="row">
                  <div class="col-md-4">
                    <div class="card bg-primary text-white h-100">
                      <div class="card-body text-center">
                        <i class="fas fa-wheat fa-2x mb-2"></i>
                        <h4>{{ harvestsCount }}</h4>
                        <p class="mb-0">المحاصيل</p>
                      </div>
                    </div>
                  </div>
                  <div class="col-md-4">
                    <div class="card bg-success text-white h-100">
                      <div class="card-body text-center">
                        <i class="fas fa-clipboard-list fa-2x mb-2"></i>
                        <h4>{{ evalRequestsCount }}</h4>
                        <p class="mb-0">طلبات التقييم</p>
                      </div>
                    </div>
                  </div>
                  <div class="col-md-4">
                    <div class="card bg-info text-white h-100">
                      <div class="card-body text-center">
                        <i class="fas fa-dollar-sign fa-2x mb-2"></i>
                        <h4>{{ totalRevenue.toLocaleString() }}</h4>
                        <p class="mb-0">الإيراد الإجمالي (ريال)</p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- الأعمال السريعة -->
        <div v-if="farm && canEdit" class="row mt-4">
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
                  <button
                    @click="toggleFarmStatus"
                    class="btn btn-sm"
                    :class="farm.status === 'active' ? 'btn-warning' : 'btn-success'"
                    :disabled="statusLoading"
                  >
                    <i class="fas fa-power-off"></i>
                    {{ farm.status === 'active' ? 'إلغاء التنشيط' : 'تنشيط' }}
                  </button>

                  <router-link
                    :to="{ name: 'farms.edit', params: { id: farm.id } }"
                    class="btn btn-primary btn-sm"
                  >
                    <i class="fas fa-edit"></i>
                    تعديل المعلومات
                  </router-link>

                  <router-link
                    :to="{ name: 'farms.harvests', params: { id: farm.id } }"
                    class="btn btn-info btn-sm"
                  >
                    <i class="fas fa-wheat"></i>
                    عرض المحاصيل
                  </router-link>

                  <button
                    @click="deleteFarm"
                    class="btn btn-danger btn-sm"
                    :disabled="deleteLoading"
                  >
                    <i class="fas fa-trash"></i>
                    حذف المزرعة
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
import { useFarmsStore } from '@/stores/farms'
import { useAuthStore } from '@/stores/auth'

export default {
  name: 'FarmDetails',

  data() {
    return {
      loading: false,
      error: null,
      statusLoading: false,
      deleteLoading: false,
      harvestsCount: 0,
      evalRequestsCount: 0,
      totalRevenue: 0
    }
  },

  computed: {
    ...mapState(useFarmsStore, ['farm']),
    ...mapState(useAuthStore, ['currentUser']),

    farmId() {
      return this.$route.params.id
    },

    canEdit() {
      return this.currentUser?.role === 'admin' ||
             (this.currentUser?.role === 'farmer' && this.farm?.farmer_id === this.currentUser?.farmer?.id)
    }
  },

  async mounted() {
    await this.loadFarmDetails()
  },

  methods: {
    ...mapActions(useFarmsStore, ['fetchFarm', 'toggleStatus', 'deleteFarm']),

    async loadFarmDetails() {
      this.loading = true
      this.error = null

      try {
        await this.fetchFarm(this.farmId)
        await this.loadStatistics()
      } catch (error) {
        console.error('Error loading farm details:', error)
        this.error = 'حدث خطأ في تحميل بيانات المزرعة'
      } finally {
        this.loading = false
      }
    },

    async loadStatistics() {
      // يمكن إضافة استدعاءات API إضافية هنا لتحميل الإحصائيات
      // مثال:
      try {
        // const harvestsResponse = await this.$axios.get(`/api/farms/${this.farmId}/harvests`)
        // this.harvestsCount = harvestsResponse.data.length

        // const evalRequestsResponse = await this.$axios.get(`/api/farms/${this.farmId}/eval-requests`)
        // this.evalRequestsCount = evalRequestsResponse.data.length

        // حساب الإيراد الإجمالي من المحاصيل
        // this.totalRevenue = harvestsResponse.data.reduce((total, harvest) => {
        //   return total + (harvest.quantity * harvest.price_per_unit)
        // }, 0)
      } catch (error) {
        console.error('Error loading statistics:', error)
      }
    },

    async toggleFarmStatus() {
      if (!confirm(`هل أنت متأكد من ${this.farm.status === 'active' ? 'إلغاء تنشيط' : 'تنشيط'} هذه المزرعة؟`)) {
        return
      }

      this.statusLoading = true
      try {
        await this.toggleStatus(this.farm.id)
        this.$toast.success('تم تحديث حالة المزرعة بنجاح')
      } catch (error) {
        console.error('Error toggling farm status:', error)
        this.$toast.error('حدث خطأ في تحديث حالة المزرعة')
      } finally {
        this.statusLoading = false
      }
    },

    async deleteFarm() {
      if (!confirm('هل أنت متأكد من حذف هذه المزرعة؟ هذا الإجراء لا يمكن التراجع عنه.')) {
        return
      }

      this.deleteLoading = true
      try {
        await this.deleteFarm(this.farm.id)
        this.$toast.success('تم حذف المزرعة بنجاح')
        this.$router.push('/app/farms')
      } catch (error) {
        console.error('Error deleting farm:', error)
        this.$toast.error('حدث خطأ في حذف المزرعة')
      } finally {
        this.deleteLoading = false
      }
    },

    getSoilTypeLabel(soilType) {
      const types = {
        'clay': 'طينية',
        'sandy': 'رملية',
        'loamy': 'طميية',
        'rocky': 'صخرية',
        'mixed': 'مختلطة'
      }
      return types[soilType] || soilType
    },

    getIrrigationSystemLabel(system) {
      const systems = {
        'drip': 'الري بالتنقيط',
        'sprinkler': 'الري بالرش',
        'flood': 'الري بالغمر',
        'manual': 'الري اليدوي',
        'automated': 'الري الآلي'
      }
      return systems[system] || system
    },

    getStatusLabel(status) {
      const statuses = {
        'active': 'نشطة',
        'inactive': 'غير نشطة',
        'maintenance': 'قيد الصيانة',
        'suspended': 'معلقة'
      }
      return statuses[status] || status
    },

    getStatusBadgeClass(status) {
      const classes = {
        'active': 'bg-success',
        'inactive': 'bg-secondary',
        'maintenance': 'bg-warning',
        'suspended': 'bg-danger'
      }
      return classes[status] || 'bg-secondary'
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

.bg-primary, .bg-success, .bg-info {
  background-color: var(--bs-primary) !important;
}
</style>

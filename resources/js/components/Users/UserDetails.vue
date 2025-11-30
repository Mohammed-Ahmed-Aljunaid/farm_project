<template>
  <div class="container-fluid">
    <div class="card">
      <div class="card-header d-flex justify-content-between align-items-center">
        <h4 class="card-title mb-0">
          <i class="fas fa-user"></i>
          تفاصيل المستخدم
        </h4>
        <div class="btn-group">
          <router-link  :to="{ name: 'users.edit', params: { id: user.id } }"
            class="btn btn-primary btn-sm"
            v-if="canEdit"
          >
            <i class="fas fa-edit"></i>
            تعديل
          </router-link>
          <router-link
            to="/app/users"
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

        <div v-else-if="user" class="row">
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
                    <strong>الرقم:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ user.id }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>الاسم:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ user.name }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>البريد الإلكتروني:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ user.email }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>الدور:</strong>
                  </div>
                  <div class="col-sm-8">
                    <span class="badge" :class="getRoleBadgeClass(user.role)">
                      {{ getRoleLabel(user.role) }}
                    </span>
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>الحالة:</strong>
                  </div>
                  <div class="col-sm-8">
                    <span class="badge" :class="user.is_active ? 'bg-success' : 'bg-danger'">
                      {{ user.is_active ? 'نشط' : 'غير نشط' }}
                    </span>
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>تاريخ التسجيل:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ formatDate(user.created_at) }}
                  </div>
                </div>

                <div class="row mb-3">
                  <div class="col-sm-4">
                    <strong>آخر تحديث:</strong>
                  </div>
                  <div class="col-sm-8">
                    {{ formatDate(user.updated_at) }}
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- المعلومات الإضافية -->
          <div class="col-md-6">
            <div class="card h-100">
              <div class="card-header">
                <h5 class="card-title mb-0">
                  <i class="fas fa-chart-bar"></i>
                  إحصائيات المستخدم
                </h5>
              </div>
              <div class="card-body">
                <div v-if="user.role === 'farmer' && farmerData">
                  <div class="row mb-3">
                    <div class="col-sm-6">
                      <strong>عدد المزارع:</strong>
                    </div>
                    <div class="col-sm-6">
                      {{ farmerData.farms_count || 0 }}
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-6">
                      <strong>عدد المحاصيل:</strong>
                    </div>
                    <div class="col-sm-6">
                      {{ farmerData.harvests_count || 0 }}
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-6">
                      <strong>طلبات التقييم:</strong>
                    </div>
                    <div class="col-sm-6">
                      {{ farmerData.eval_requests_count || 0 }}
                    </div>
                  </div>
                </div>

                <div v-else-if="user.role === 'consultant' && consultantData">
                  <div class="row mb-3">
                    <div class="col-sm-6">
                      <strong>عدد التقارير:</strong>
                    </div>
                    <div class="col-sm-6">
                      {{ consultantData.reports_count || 0 }}
                    </div>
                  </div>
                </div>

                <div v-else-if="user.role === 'admin' && adminData">
                  <div class="row mb-3">
                    <div class="col-sm-6">
                      <strong>إجمالي المستخدمين:</strong>
                    </div>
                    <div class="col-sm-6">
                      {{ adminData.users_count || 0 }}
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-sm-6">
                      <strong>إجمالي المزارعين:</strong>
                    </div>
                    <div class="col-sm-6">
                      {{ adminData.farmers_count || 0 }}
                    </div>
                  </div>
                </div>

                <div v-else class="text-muted">
                  <p>لا توجد إحصائيات متاحة لهذا المستخدم</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- الأعمال السريعة -->
        <div v-if="user && canEdit" class="row mt-4">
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
                    @click="toggleUserStatus"
                    class="btn btn-sm"
                    :class="user.is_active ? 'btn-warning' : 'btn-success'"
                    :disabled="statusLoading"
                  >
                    <i class="fas fa-power-off"></i>
                    {{ user.is_active ? 'إلغاء التنشيط' : 'تنشيط' }}
                  </button>

                  <router-link
                    :to="{ name: 'users.edit', params: { id: user.id } }"
                    class="btn btn-primary btn-sm"
                  >
                    <i class="fas fa-edit"></i>
                    تعديل المعلومات
                  </router-link>

                  <button
                    @click="deleteUser"
                    class="btn btn-danger btn-sm"
                    :disabled="deleteLoading"
                  >
                    <i class="fas fa-trash"></i>
                    حذف المستخدم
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
import { useUsersStore } from '@/stores/users'
import { useAuthStore } from '@/stores/auth'

export default {
  name: 'UserDetails',

  data() {
    return {
      loading: false,
      error: null,
      statusLoading: false,
      deleteLoading: false,
      farmerData: null,
      consultantData: null,
      adminData: null
    }
  },

  computed: {
    ...mapState(useUsersStore, ['user']),
    ...mapState(useAuthStore, ['currentUser']),

    userId() {
      return this.$route.params.id
    },

    canEdit() {
      return this.currentUser?.role === 'admin' ||
             (this.currentUser?.id === parseInt(this.userId))
    }
  },

  async mounted() {
    await this.loadUserDetails()
  },

  methods: {
    ...mapActions(useUsersStore, ['fetchUser', 'toggleStatus', 'deleteUser']),

    async loadUserDetails() {
      this.loading = true
      this.error = null

      try {
        await this.fetchUser(this.userId)
        await this.loadAdditionalData()
      } catch (error) {
        console.error('Error loading user details:', error)
        this.error = 'حدث خطأ في تحميل بيانات المستخدم'
      } finally {
        this.loading = false
      }
    },

    async loadAdditionalData() {
      // يمكن إضافة استدعاءات API إضافية هنا لتحميل الإحصائيات
    },

    async toggleUserStatus() {
      if (!confirm(`هل أنت متأكد من ${this.user.is_active ? 'إلغاء تنشيط' : 'تنشيط'} هذا المستخدم؟`)) {
        return
      }

      this.statusLoading = true
      try {
        await this.toggleStatus(this.user.id)
        this.$toast.success('تم تحديث حالة المستخدم بنجاح')
      } catch (error) {
        console.error('Error toggling user status:', error)
        this.$toast.error('حدث خطأ في تحديث حالة المستخدم')
      } finally {
        this.statusLoading = false
      }
    },

    async deleteUser() {
      if (!confirm('هل أنت متأكد من حذف هذا المستخدم؟ هذا الإجراء لا يمكن التراجع عنه.')) {
        return
      }

      this.deleteLoading = true
      try {
        await this.deleteUser(this.user.id)
        this.$toast.success('تم حذف المستخدم بنجاح')
        this.$router.push('/app/users')
      } catch (error) {
        console.error('Error deleting user:', error)
        this.$toast.error('حدث خطأ في حذف المستخدم')
      } finally {
        this.deleteLoading = false
      }
    },

    getRoleLabel(role) {
      const roles = {
        'admin': 'مدير',
        'farmer': 'مزارع',
        'consultant': 'مستشار',
        'user': 'مستخدم'
      }
      return roles[role] || role
    },

    getRoleBadgeClass(role) {
      const classes = {
        'admin': 'bg-danger',
        'farmer': 'bg-success',
        'consultant': 'bg-info',
        'user': 'bg-secondary'
      }
      return classes[role] || 'bg-secondary'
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
</style>

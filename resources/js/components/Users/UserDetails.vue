<template>
  <div class="container-fluid">
    <div class="agricultural-card">
      <div class="agricultural-header">
        <div class="title-section">
          <i class="fas fa-user-circle agricultural-icon"></i>
          <h3 class="card-title">تفاصيل المستخدم</h3>
        </div>
        <div class="btn-group">
          <router-link  :to="{ name: 'users.edit', params: { id: user.id } }"
            class="agricultural-btn edit-btn"
            v-if="user && canEdit"
          >
            <i class="fas fa-edit"></i>
            تعديل
          </router-link>
          <router-link
            to="/users"
            class="agricultural-btn view-btn"
          >
            <i class="fas fa-arrow-right"></i>
            العودة للقائمة
          </router-link>
        </div>
      </div>

      <div class="agricultural-body">
        <div v-if="loading" class="loading-container">
          <div class="spinner"></div>
          <p>جاري تحميل البيانات...</p>
        </div>

        <div v-else-if="error" class="error-container">
          <i class="fas fa-exclamation-triangle"></i>
          {{ error }}
        </div>

        <div v-else-if="user" class="row">
          <!-- المعلومات الأساسية -->
          <div class="col-md-6 mb-4">
            <div class="info-card">
              <div class="info-header">
                <h5 class="info-title">
                  <i class="fas fa-info-circle"></i>
                  المعلومات الأساسية
                </h5>
              </div>
              <div class="info-body">
                <div class="info-row">
                  <div class="info-label">الرقم:</div>
                  <div class="info-value">{{ user.id }}</div>
                </div>

                <div class="info-row">
                  <div class="info-label">الاسم:</div>
                  <div class="info-value">{{ user.name }}</div>
                </div>

                <div class="info-row">
                  <div class="info-label">البريد الإلكتروني:</div>
                  <div class="info-value">{{ user.email }}</div>
                </div>

                <div class="info-row">
                  <div class="info-label">الدور:</div>
                  <div class="info-value">
                    <span class="custom-badge" :class="getRoleBadgeClass(user.role)">
                      {{ getRoleLabel(user.role) }}
                    </span>
                  </div>
                </div>

                <div class="info-row">
                  <div class="info-label">الحالة:</div>
                  <div class="info-value">
                    <span class="custom-badge" :class="user.is_active ? 'badge-active' : 'badge-inactive'">
                      {{ user.is_active ? 'نشط' : 'غير نشط' }}
                    </span>
                  </div>
                </div>

                <div class="info-row">
                  <div class="info-label">تاريخ التسجيل:</div>
                  <div class="info-value">{{ formatDate(user.created_at) }}</div>
                </div>

                <div class="info-row">
                  <div class="info-label">آخر تحديث:</div>
                  <div class="info-value">{{ formatDate(user.updated_at) }}</div>
                </div>
              </div>
            </div>
          </div>

          <!-- المعلومات الإضافية -->
          <div class="col-md-6 mb-4">
            <div class="info-card">
              <div class="info-header">
                <h5 class="info-title">
                  <i class="fas fa-chart-bar"></i>
                  إحصائيات المستخدم
                </h5>
              </div>
              <div class="info-body">
                <div v-if="user.role === 'farmer' && farmerData">
                  <div class="info-row">
                    <div class="info-label">عدد المزارع:</div>
                    <div class="info-value">{{ farmerData.farms_count || 0 }}</div>
                  </div>
                  <div class="info-row">
                    <div class="info-label">عدد المحاصيل:</div>
                    <div class="info-value">{{ farmerData.harvests_count || 0 }}</div>
                  </div>
                  <div class="info-row">
                    <div class="info-label">طلبات التقييم:</div>
                    <div class="info-value">{{ farmerData.eval_requests_count || 0 }}</div>
                  </div>
                </div>

                <div v-else-if="user.role === 'consultant' && consultantData">
                  <div class="info-row">
                    <div class="info-label">عدد التقارير:</div>
                    <div class="info-value">{{ consultantData.reports_count || 0 }}</div>
                  </div>
                </div>

                <div v-else-if="user.role === 'admin' && adminData">
                  <div class="info-row">
                    <div class="info-label">إجمالي المستخدمين:</div>
                    <div class="info-value">{{ adminData.users_count || 0 }}</div>
                  </div>
                  <div class="info-row">
                    <div class="info-label">إجمالي المزارعين:</div>
                    <div class="info-value">{{ adminData.farmers_count || 0 }}</div>
                  </div>
                </div>

                <div v-else class="text-muted text-center py-3">
                  <p>لا توجد إحصائيات متاحة لهذا المستخدم</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- الأعمال السريعة -->
        <div v-if="user && canEdit" class="row mt-2">
          <div class="col-12">
            <div class="info-card">
              <div class="info-header">
                <h5 class="info-title">
                  <i class="fas fa-tools"></i>
                  الأعمال السريعة
                </h5>
              </div>
              <div class="info-body">
                <div class="btn-group" role="group">
                  <button
                    @click="toggleUserStatus"
                    class="agricultural-btn status-btn"
                    :class="{ 'warning': user.is_active }"
                    :disabled="statusLoading"
                  >
                    <i class="fas fa-power-off"></i>
                    {{ user.is_active ? 'إلغاء التنشيط' : 'تنشيط' }}
                  </button>

                  <router-link
                    :to="{ name: 'users.edit', params: { id: user.id } }"
                    class="agricultural-btn edit-btn"
                  >
                    <i class="fas fa-edit"></i>
                    تعديل المعلومات
                  </router-link>

                  <button
                    @click="deleteUser"
                    class="agricultural-btn delete-btn"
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
import { useUsersStore } from '@/stores/users'
import { useAuthStore } from '@/stores/auth'

export default {
  name: 'UserDetails',

  data() {
    return {
      user: null, // تخزين بيانات المستخدم محلياً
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
    // إزالة mapState لأننا نستخدم Setup Store ولا يوجد 'user' state هناك
    currentUser() {
      const authStore = useAuthStore()
      return authStore.user // استخدام getter أو property مباشرة
    },

    userId() {
      return this.$route.params.id
    },

    canEdit() {
      // التحقق من أن currentUser و user موجودان قبل المقارنة
      if (!this.currentUser || !this.user) return false;
      
      return this.currentUser.role === 'admin' ||
             (this.currentUser.id === parseInt(this.userId))
    }
  },

  async mounted() {
    await this.loadUserDetails()
  },

  methods: {
    // استخدام الـ store مباشرة
    async loadUserDetails() {
      this.loading = true
      this.error = null
      const usersStore = useUsersStore()

      try {
        // جلب البيانات وتخزينها محلياً
        const userData = await usersStore.fetchUser(this.userId)
        this.user = userData // تخزين النتيجة
        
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
      if (!this.user || !confirm(`هل أنت متأكد من ${this.user.is_active ? 'إلغاء تنشيط' : 'تنشيط'} هذا المستخدم؟`)) {
        return
      }

      this.statusLoading = true
      const usersStore = useUsersStore()
      
      try {
        await usersStore.toggleUserStatus(this.user.id)
        // تحديث الحالة محلياً
        this.user.is_active = !this.user.is_active;
        // ملاحظة: لا يوجد toast global معرف، لذا نستخدم console أو alert مؤقتاً إذا لم يكن هناك plugin
        console.log('User status updated');
      } catch (error) {
        console.error('Error toggling user status:', error)
        alert('حدث خطأ في تحديث حالة المستخدم')
      } finally {
        this.statusLoading = false
      }
    },

    async deleteUser() {
      if (!this.user || !confirm('هل أنت متأكد من حذف هذا المستخدم؟ هذا الإجراء لا يمكن التراجع عنه.')) {
        return
      }

      this.deleteLoading = true
      const usersStore = useUsersStore()

      try {
        await usersStore.deleteUser(this.user.id)
        this.$router.push('/users') // تأكد من المسار الصحيح
      } catch (error) {
        console.error('Error deleting user:', error)
        alert('حدث خطأ في حذف المستخدم')
      } finally {
        this.deleteLoading = false
      }
    },

    getRoleLabel(role) {
      const roles = {
        'admin': 'مدير',
        'farmer': 'مزارع',
        'consultant': 'مستشار',
        'user': 'مستخدم',
        'buyer': 'مشتري' // إضافة buyer
      }
      return roles[role] || role
    },

    getRoleBadgeClass(role) {
      const classes = {
        'admin': 'bg-danger',
        'farmer': 'bg-success',
        'consultant': 'bg-info',
        'user': 'bg-secondary',
        'buyer': 'bg-primary' // إضافة buyer
      }
      return classes[role] || 'bg-secondary'
    },

    formatDate(date) {
      if (!date) return '-'
      
      try {
        return new Date(date).toLocaleDateString('ar-SA', {
          year: 'numeric',
          month: 'long',
          day: 'numeric',
          hour: '2-digit',
          minute: '2-digit'
        })
      } catch (e) {
        return date
      }
    }
  }
}
</script>

<style scoped>
/* تصميم زراعي احترافي - متطابق مع UserList */
.agricultural-card {
  border-radius: 16px;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
  overflow: hidden;
  background: #ffffff;
  border: 1px solid #e8f5e9;
  margin-bottom: 25px;
}

.agricultural-header {
  background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
  padding: 20px 25px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.title-section {
  display: flex;
  align-items: center;
  gap: 15px;
}

.agricultural-icon {
  font-size: 24px;
  color: #c8e6c9;
}

.card-title {
  color: white;
  font-weight: 700;
  font-size: 1.4rem;
  margin: 0;
}

.agricultural-body {
  padding: 30px;
}

/* بطاقات المعلومات الداخلية */
.info-card {
  border-radius: 12px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
  border: 1px solid #f1f8e9;
  height: 100%;
  overflow: hidden;
  transition: transform 0.3s ease;
}

.info-card:hover {
  transform: translateY(-5px);
}

.info-header {
  background: #f1f8e9;
  padding: 15px 20px;
  border-bottom: 1px solid #e8f5e9;
}

.info-title {
  color: #2e7d32;
  font-weight: 600;
  margin: 0;
  font-size: 1.1rem;
  display: flex;
  align-items: center;
  gap: 10px;
}

.info-body {
  padding: 20px;
}

/* صفوف المعلومات */
.info-row {
  display: flex;
  margin-bottom: 15px;
  border-bottom: 1px solid #f5f5f5;
  padding-bottom: 10px;
}

.info-row:last-child {
  border-bottom: none;
  margin-bottom: 0;
  padding-bottom: 0;
}

.info-label {
  width: 140px;
  font-weight: 600;
  color: #616161;
}

.info-value {
  flex: 1;
  color: #212121;
  font-weight: 500;
}

/* الأزرار */
.agricultural-btn {
  border-radius: 8px;
  padding: 8px 16px;
  font-weight: 600;
  border: none;
  transition: all 0.3s ease;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  font-size: 0.9rem;
  text-decoration: none;
}

.btn-group {
  display: flex;
  gap: 10px;
}

.view-btn {
  background: rgba(255, 255, 255, 0.2);
  color: white;
  backdrop-filter: blur(5px);
}

.view-btn:hover {
  background: rgba(255, 255, 255, 0.3);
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

.status-btn {
  background: #e8f5e9;
  color: #2e7d32;
}

.status-btn.warning {
  background: #fff3e0;
  color: #ef6c00;
}

/* Badges */
.custom-badge {
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 0.85rem;
  font-weight: 600;
  display: inline-block;
}

.badge-active {
  background: #e8f5e9;
  color: #2e7d32;
  border: 1px solid #c8e6c9;
}

.badge-inactive {
  background: #ffebee;
  color: #c62828;
  border: 1px solid #ffcdd2;
}

/* التحميل والخطأ */
.loading-container {
  padding: 40px;
  text-align: center;
}

.spinner {
  width: 40px;
  height: 40px;
  border: 4px solid #e0e0e0;
  border-top: 4px solid #4caf50;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 0 auto 15px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.error-container {
  background: #ffebee;
  color: #c62828;
  padding: 15px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 20px;
}

/* Responsive */
@media (max-width: 768px) {
  .agricultural-header {
    flex-direction: column;
    gap: 15px;
    align-items: flex-start;
  }
  
  .btn-group {
    width: 100%;
    justify-content: space-between;
  }
  
  .agricultural-btn {
    flex: 1;
    justify-content: center;
  }

  .info-row {
    flex-direction: column;
    gap: 5px;
  }
  
  .info-label {
    width: 100%;
    color: #757575;
    font-size: 0.85rem;
  }
}
</style>

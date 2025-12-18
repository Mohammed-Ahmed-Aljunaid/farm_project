<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-user-circle agricultural-icon"></i>
            <h3 class="card-title">الملف الشخصي</h3>
          </div>
          <div class="header-actions">
            <!-- زر العودة لقائمة المستخدمين (يظهر فقط عند عرض مستخدم آخر) -->
            <router-link v-if="$route.params.id" :to="{ name: 'UserList' }" class="agricultural-btn secondary-btn">
              <i class="fas fa-arrow-right"></i> العودة لقائمة المستخدمين
            </router-link>
            <button class="agricultural-btn primary-btn" @click="showEditForm">
              <i class="fas fa-edit"></i> تعديل البيانات
            </button>
          </div>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <div v-if="loading" class="loading-container">
          <div class="spinner">
            <div class="spinner-circle"></div>
          </div>
          <p class="loading-text">جاري تحميل البيانات...</p>
        </div>

        <div v-else-if="error" class="error-container">
          <i class="fas fa-exclamation-triangle error-icon"></i>
          <p class="error-text">{{ error }}</p>
        </div>

        <div v-else class="profile-container">
          <!-- معلومات المستخدم الأساسية -->
          <div class="profile-header">
            <div class="profile-avatar">
              <i class="fas fa-user"></i>
            </div>
            <div class="profile-title">
              <h2>{{ user ? user.name : '...' }}</h2>
              <div class="profile-meta">
                <span v-if="user" class="role-badge" :class="getRoleClass(user.user_type || user.role)">
                  {{ getRoleLabel(user.user_type || user.role) }}
                </span>
                <span class="status-indicator">
                  <div class="status-dot" :class="{ active: user?.is_active }"></div>
                  <span>{{ user?.is_active ? 'نشط' : 'غير نشط' }}</span>
                </span>
              </div>
            </div>
          </div>

          <!-- تفاصيل المستخدم -->
          <div class="profile-details">
            <div class="detail-section">
              <h3 class="section-title">
                <i class="fas fa-info-circle"></i> المعلومات الأساسية
              </h3>
              <div class="detail-grid">
                <div class="detail-item">
                  <label class="detail-label">البريد الإلكتروني</label>
                  <div class="detail-value">
                    <i class="fas fa-envelope"></i>
                    <span>{{ user ? user.email : '...' }}</span>
                  </div>
                </div>
                <div class="detail-item">
                  <label class="detail-label">رقم الهاتف</label>
                  <div class="detail-value">
                    <i class="fas fa-phone"></i>
                    <span>{{ user ? user.phone : '...' }}</span>
                  </div>
                </div>
                <div class="detail-item">
                  <label class="detail-label">الرقم الوطني</label>
                  <div class="detail-value">
                    <i class="fas fa-id-card"></i>
                    <span>{{ user ? (user.national_id || 'غير محدد') : '...' }}</span>
                  </div>
                </div>
                <div class="detail-item">
                  <label class="detail-label">تاريخ التسجيل</label>
                  <div class="detail-value">
                    <i class="fas fa-calendar-alt"></i>
                    <span>{{ user ? formatDate(user.created_at) : '...' }}</span>
                  </div>
                </div>
              </div>
            </div>

            <div class="detail-section">
              <h3 class="section-title">
                <i class="fas fa-map-marker-alt"></i> معلومات الاتصال
              </h3>
              <div class="detail-grid">
                <div class="detail-item">
                  <label class="detail-label">المدينة</label>
                  <div class="detail-value">
                    <i class="fas fa-city"></i>
                    <span>{{ user ? (user.governorate || user.city || 'غير محدد') : '...' }}</span>
                  </div>
                </div>
                <div class="detail-item">
                  <label class="detail-label">العنوان التفصيلي</label>
                  <div class="detail-value">
                    <i class="fas fa-home"></i>
                    <span>{{ user ? (user.region || user.address || 'غير محدد') : '...' }}</span>
                  </div>
                </div>
              </div>
            </div>

            <div class="detail-section">
              <h3 class="section-title">
                <i class="fas fa-chart-line"></i> إحصائيات النشاط
              </h3>
              <div class="stats-grid">
                <div class="stat-box">
                  <div class="stat-icon">
                    <i class="fas fa-sign-in-alt"></i>
                  </div>
                  <div class="stat-content">
                    <h4>{{ user ? (user.login_count || 0) : 0 }}</h4>
                    <p>مرات الدخول</p>
                  </div>
                </div>
                <div class="stat-box">
                  <div class="stat-icon">
                    <i class="fas fa-clock"></i>
                  </div>
                  <div class="stat-content">
                    <h4>{{ user ? (user.last_login ? formatDate(user.last_login) : 'لم يسجل دخوله بعد') : '...' }}</h4>
                    <p>آخر دخول</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Edit Profile Modal -->
      <div class="modal fade agricultural-modal" id="editProfileModal" tabindex="-1" role="dialog" aria-labelledby="editProfileModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
          <div class="modal-content">
            <div class="modal-header agricultural-modal-header">
              <div class="modal-title-container">
                <i class="fas fa-user-edit modal-icon"></i>
                <h5 class="modal-title" id="editProfileModalLabel">تعديل الملف الشخصي</h5>
              </div>
              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body agricultural-modal-body">
              <form @submit.prevent="updateProfile">
                <div class="form-grid">
                  <div class="form-group">
                    <label for="editName">الاسم الكامل</label>
                    <div class="input-container">
                      <i class="fas fa-user input-icon"></i>
                      <input type="text" class="form-input" id="editName" v-model="editUser.name" required>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="editEmail">البريد الإلكتروني</label>
                    <div class="input-container">
                      <i class="fas fa-envelope input-icon"></i>
                      <input type="email" class="form-input" id="editEmail" v-model="editUser.email" required>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="editPhone">رقم الهاتف</label>
                    <div class="input-container">
                      <i class="fas fa-phone input-icon"></i>
                      <input type="text" class="form-input" id="editPhone" v-model="editUser.phone" required>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="editCity">المدينة</label>
                    <div class="input-container">
                      <i class="fas fa-map-marker-alt input-icon"></i>
                      <input type="text" class="form-input" id="editCity" v-model="editUser.city" required>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="editAddress">العنوان التفصيلي</label>
                    <div class="input-container">
                      <i class="fas fa-home input-icon"></i>
                      <input type="text" class="form-input" id="editAddress" v-model="editUser.address" required>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="editNationalId">الرقم الوطني</label>
                    <div class="input-container">
                      <i class="fas fa-id-card input-icon"></i>
                      <input type="text" class="form-input" id="editNationalId" v-model="editUser.national_id">
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="editPassword">كلمة المرور الجديدة</label>
                    <div class="input-container">
                      <i class="fas fa-lock input-icon"></i>
                      <input type="password" class="form-input" id="editPassword" v-model="editUser.password" placeholder="اتركها فارغة إذا لم ترد تغييرها">
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="editPasswordConfirm">تأكيد كلمة المرور</label>
                    <div class="input-container">
                      <i class="fas fa-lock input-icon"></i>
                      <input type="password" class="form-input" id="editPasswordConfirm" v-model="editUser.password_confirmation" placeholder="أعد إدخال كلمة المرور الجديدة">
                    </div>
                  </div>
                </div>

                <div class="modal-footer">
                  <button type="button" class="agricultural-btn secondary-btn" data-dismiss="modal">إلغاء</button>
                  <button type="submit" class="agricultural-btn primary-btn">
                    <i class="fas fa-save"></i> حفظ التغييرات
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </template>

  <script>
  import { ref, reactive, onMounted } from 'vue';
  import { useAuthStore } from '@/stores/auth';
  import { useUsersStore } from '@/stores/users';
  import { Modal } from 'bootstrap';
  import { useRoute } from 'vue-router';

  export default {
    name: 'UserProfile',
    setup() {
      const route = useRoute();
      const authStore = useAuthStore();
      const usersStore = useUsersStore();
      const user = ref(null); // تهيئة كـ null لسهولة التحقق
      const loading = ref(true);
      const error = ref(null);
      const editUser = reactive({
        name: '',
        email: '',
        phone: '',
        city: '',
        address: '',
        national_id: '',
        password: '',
        password_confirmation: ''
      });

     // في مكون UserProfile.vue
const fetchUserProfile = async () => {
  loading.value = true;
  error.value = null;

  try {
    let response;

    // التحقق من وجود معرف مستخدم في الـ URL
    if (route.params.id) {
      // جلب بيانات مستخدم محدد باستخدام معرفه
      response = await usersStore.fetchUser(route.params.id);
      user.value = response.data;
    } else {
      // استخدام بيانات المستخدم الحالي من authStore مباشرة
      if (authStore.user) {
        user.value = authStore.user;
      } else {
        // إذا لم تكن البيانات موجودة، جلبها من API
        await authStore.fetchUser();
        user.value = authStore.user;
      }
    }
  } catch (err) {
    error.value = 'فشل في تحميل بيانات الملف الشخصي';
  } finally {
    loading.value = false;
  }
};
      const showEditForm = () => {
        // Copy user data to edit form
        if (!user.value) return;

        Object.assign(editUser, {
          name: user.value.name,
          email: user.value.email,
          phone: user.value.phone,
          city: user.value.city,
          address: user.value.address,
          national_id: user.value.national_id || '',
          password: '',
          password_confirmation: ''
        });

        const modal = new Modal(document.getElementById('editProfileModal'));
        modal.show();
      };

      const updateProfile = async () => {
        try {
          if (route.params.id) {
            // تحديث بيانات مستخدم محدد
            await usersStore.updateUser(route.params.id, editUser);
          } else {
            // تحديث بيانات المستخدم الحالي
            const response = await authStore.updateUserProfile(editUser);
            // تحديث بيانات المستخدم المحلي بعد التحديث الناجح
            user.value = response.data;
          }

          const modal = Modal.getInstance(document.getElementById('editProfileModal'));
          if (modal) modal.hide();

          fetchUserProfile(); // Refresh data
        } catch (err) {
          error.value = 'فشل في تحديث بيانات الملف الشخصي';
        }
      };

      // Helper methods
      const getRoleClass = (role) => {
        const roleClasses = {
          'admin': 'admin-role',
          'consultant': 'consultant-role',
          'farmer': 'farmer-role',
          'user': 'user-role'
        };
        return roleClasses[role] || 'user-role';
      };

      const getRoleLabel = (role) => {
        const roleLabels = {
          'admin': 'مدير النظام',
          'consultant': 'استشاري',
          'farmer': 'مزارع',
          'user': 'مستخدم'
        };
        return roleLabels[role] || 'مستخدم';
      };

      const formatDate = (dateString) => {
        if (!dateString) return '';
        const options = { year: 'numeric', month: 'long', day: 'numeric' };
        return new Date(dateString).toLocaleDateString('ar-SA', options);
      };

      onMounted(() => {
        fetchUserProfile();
      });

      return {
        user,
        loading,
        error,
        editUser,
        showEditForm,
        updateProfile,
        getRoleClass,
        getRoleLabel,
        formatDate
      };
    }
  };
  </script>

  <style scoped>
  /* تصميم زراعي احترافي */
  .agricultural-card {
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
    overflow: hidden;
    background: #ffffff;
    border: 1px solid #e8f5e9;
    margin: 20px;
  }

  .agricultural-header {
    background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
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
    align-items: center;
    gap: 15px;
  }

  .agricultural-icon {
    font-size: 28px;
    color: #c8e6c9;
  }

  .card-title {
    color: white;
    font-weight: 700;
    font-size: 1.5rem;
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
    text-decoration: none;
  }

  .agricultural-btn:hover {
    text-decoration: none;
    color: inherit;
  }

  .primary-btn {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    color: white;
    box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
  }

  .primary-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(76, 175, 80, 0.4);
  }

  .secondary-btn {
    background: #f5f5f5;
    color: #616161;
  }

  .secondary-btn:hover {
    background: #eeeeee;
  }

  .header-actions {
    display: flex;
    gap: 10px;
  }

  /* تحميل وخطأ */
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

  .error-container {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 30px;
    background: #ffebee;
    border-radius: 10px;
    gap: 15px;
  }

  .error-icon {
    font-size: 24px;
    color: #f44336;
  }

  .error-text {
    color: #d32f2f;
    font-weight: 500;
  }

  /* تصميم الملف الشخصي */
  .profile-container {
    animation: fadeIn 0.6s ease-out;
  }

  .profile-header {
    display: flex;
    align-items: center;
    gap: 25px;
    margin-bottom: 40px;
    padding: 25px;
    background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
    border-radius: 16px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
  }

  .profile-avatar {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 40px;
    box-shadow: 0 6px 20px rgba(76, 175, 80, 0.3);
  }

  .profile-title h2 {
    color: #1b5e20;
    font-size: 2rem;
    margin: 0 0 10px 0;
    font-weight: 700;
  }

  .profile-meta {
    display: flex;
    align-items: center;
    gap: 15px;
  }

  .role-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 600;
    text-align: center;
    min-width: 100px;
  }

  .admin-role {
    background: linear-gradient(135deg, #d32f2f 0%, #f44336 100%);
    color: white;
  }

  .consultant-role {
    background: linear-gradient(135deg, #1976d2 0%, #2196f3 100%);
    color: white;
  }

  .farmer-role {
    background: linear-gradient(135deg, #f57c00 0%, #ff9800 100%);
    color: white;
  }

  .user-role {
    background: linear-gradient(135deg, #7b1fa2 0%, #9c27b0 100%);
    color: white;
  }

  .status-indicator {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 0.9rem;
    color: #616161;
  }

  .status-dot {
    width: 10px;
    height: 10px;
    border-radius: 50%;
    background: #e0e0e0;
  }

  .status-dot.active {
    background: #4caf50;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.3);
  }

  /* تفاصيل الملف الشخصي */
  .profile-details {
    display: flex;
    flex-direction: column;
    gap: 30px;
  }

  .detail-section {
    background: white;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
    padding: 25px;
    border: 1px solid #e8f5e9;
    transition: transform 0.3s, box-shadow 0.3s;
  }

  .detail-section:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
  }

  .section-title {
    color: #1b5e20;
    font-size: 1.2rem;
    margin: 0 0 20px 0;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .section-title i {
    color: #4caf50;
  }

  .detail-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
  }

  .detail-item {
    display: flex;
    flex-direction: column;
    gap: 8px;
  }

  .detail-label {
    font-weight: 600;
    color: #424242;
    font-size: 0.9rem;
  }

  .detail-value {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 12px 15px;
    background: #f9fbe7;
    border-radius: 8px;
    border: 1px solid #e8f5e9;
    color: #424242;
  }

  .detail-value i {
    color: #4caf50;
    font-size: 16px;
  }

  /* إحصائيات النشاط */
  .stats-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 20px;
  }

  .stat-box {
    background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
    border-radius: 12px;
    padding: 20px;
    display: flex;
    align-items: center;
    gap: 15px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
    transition: transform 0.3s, box-shadow 0.3s;
  }

  .stat-box:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
  }

  .stat-icon {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 20px;
  }

  .stat-content h4 {
    margin: 0 0 5px 0;
    color: #1b5e20;
    font-size: 1.2rem;
    font-weight: 700;
  }

  .stat-content p {
    margin: 0;
    color: #689f38;
    font-weight: 500;
    font-size: 0.9rem;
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
  }

  .agricultural-modal-header {
    background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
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
    color: #c8e6c9;
  }

  .agricultural-modal-title {
    font-weight: 700;
    font-size: 1.3rem;
    margin: 0;
  }

  .agricultural-modal-body {
    padding: 25px;
  }

  .form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
  }

  .form-group {
    display: flex;
    flex-direction: column;
    gap: 8px;
  }

  .form-group label {
    font-weight: 600;
    color: #424242;
    font-size: 0.9rem;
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
  }

  .form-input {
    width: 100%;
    padding: 12px 15px 12px 40px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
  }

  .form-input:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
  }

  .modal-footer {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    padding-top: 20px;
    border-top: 1px solid #f0f0f0;
  }

  /* تأثيرات حركية */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  /* تصميم متجاوب */
  @media (max-width: 768px) {
    .agricultural-card {
      margin: 10px;
    }

    .header-content {
      flex-direction: column;
      gap: 15px;
    }

    .header-actions {
      flex-direction: column;
      width: 100%;
    }

    .agricultural-btn {
      width: 100%;
      justify-content: center;
    }

    .profile-header {
      flex-direction: column;
      text-align: center;
      gap: 15px;
    }

    .profile-meta {
      justify-content: center;
    }

    .detail-grid {
      grid-template-columns: 1fr;
    }

    .form-grid {
      grid-template-columns: 1fr;
    }

    .stats-grid {
      grid-template-columns: 1fr;
    }
  }
  </style>

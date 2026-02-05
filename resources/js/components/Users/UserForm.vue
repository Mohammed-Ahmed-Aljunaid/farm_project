<template>
  <div class="agricultural-form-page">
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-user-plus agricultural-icon"></i>
            <h3 class="card-title">{{ isEditMode ? 'تعديل بيانات المستخدم' : 'إضافة مستخدم جديد' }}</h3>
          </div>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <form @submit.prevent="submitForm">
          <div class="form-grid">
            <div class="form-group">
              <label for="name">الاسم الكامل</label>
              <div class="input-container">
                <i class="fas fa-user input-icon"></i>
                <input 
                  type="text" 
                  class="form-input" 
                  id="name" 
                  v-model="form.name" 
                  required
                  :class="{ 'error': errors.name }"
                >
              </div>
              <span v-if="errors.name" class="error-message">{{ errors.name[0] }}</span>
            </div>

            <div class="form-group">
              <label for="email">البريد الإلكتروني</label>
              <div class="input-container">
                <i class="fas fa-envelope input-icon"></i>
                <input 
                  type="email" 
                  class="form-input" 
                  id="email" 
                  v-model="form.email" 
                  required
                  :class="{ 'error': errors.email }"
                >
              </div>
              <span v-if="errors.email" class="error-message">{{ errors.email[0] }}</span>
            </div>

            <div class="form-group" v-if="!isEditMode">
              <label for="password">كلمة المرور</label>
              <div class="input-container">
                <i class="fas fa-lock input-icon"></i>
                <input 
                  type="password" 
                  class="form-input" 
                  id="password" 
                  v-model="form.password" 
                  :required="!isEditMode"
                  :class="{ 'error': errors.password }"
                >
              </div>
              <span v-if="errors.password" class="error-message">{{ errors.password[0] }}</span>
            </div>

            <div class="form-group" v-if="!isEditMode">
              <label for="password_confirmation">تأكيد كلمة المرور</label>
              <div class="input-container">
                <i class="fas fa-lock input-icon"></i>
                <input 
                  type="password" 
                  class="form-input" 
                  id="password_confirmation" 
                  v-model="form.password_confirmation" 
                  :required="!isEditMode"
                >
              </div>
            </div>

            <div class="form-group">
              <label for="phone">رقم الهاتف</label>
              <div class="input-container">
                <i class="fas fa-phone input-icon"></i>
                <input 
                  type="text" 
                  class="form-input" 
                  id="phone" 
                  v-model="form.phone" 
                  required
                  :class="{ 'error': errors.phone }"
                >
              </div>
              <span v-if="errors.phone" class="error-message">{{ errors.phone[0] }}</span>
            </div>

            <div class="form-group">
              <label for="city">المدينة</label>
              <div class="input-container">
                <i class="fas fa-map-marker-alt input-icon"></i>
                <input 
                  type="text" 
                  class="form-input" 
                  id="city" 
                  v-model="form.city" 
                  required
                  :class="{ 'error': errors.city }"
                >
              </div>
              <span v-if="errors.city" class="error-message">{{ errors.city[0] }}</span>
            </div>

            <div class="form-group">
              <label for="address">العنوان التفصيلي</label>
              <div class="input-container">
                <i class="fas fa-home input-icon"></i>
                <input 
                  type="text" 
                  class="form-input" 
                  id="address" 
                  v-model="form.address" 
                  required
                  :class="{ 'error': errors.address }"
                >
              </div>
              <span v-if="errors.address" class="error-message">{{ errors.address[0] }}</span>
            </div>

            <div class="form-group">
              <label for="national_id">الرقم الوطني</label>
              <div class="input-container">
                <i class="fas fa-id-card input-icon"></i>
                <input 
                  type="text" 
                  class="form-input" 
                  id="national_id" 
                  v-model="form.national_id"
                  :class="{ 'error': errors.national_id }"
                >
              </div>
              <span v-if="errors.national_id" class="error-message">{{ errors.national_id[0] }}</span>
            </div>

            <div class="form-group">
              <label for="role">الدور</label>
              <div class="input-container">
                <i class="fas fa-user-tag input-icon"></i>
                <select 
                  class="form-input" 
                  id="role" 
                  v-model="form.role" 
                  required
                  :class="{ 'error': errors.role }"
                >
                  <option value="">اختر الدور</option>
                  <option value="admin">مدير النظام</option>
                  <option value="consultant">استشاري</option>
                  <option value="farmer">مزارع</option>
                  <option value="buyer">مشتري</option>
                </select>
              </div>
              <span v-if="errors.role" class="error-message">{{ errors.role[0] }}</span>
            </div>

            <div class="form-group form-group-full">
              <label class="switch-label">
                <span>حالة الحساب</span>
                <div class="switch-container">
                  <label class="switch">
                    <input type="checkbox" v-model="form.is_active">
                    <span class="slider round"></span>
                  </label>
                  <span class="switch-text">{{ form.is_active ? 'نشط' : 'غير نشط' }}</span>
                </div>
              </label>
            </div>
          </div>

          <div class="form-actions">
            <router-link to="/users" class="agricultural-btn secondary-btn">
              <i class="fas fa-times"></i> إلغاء
            </router-link>
            <button type="submit" class="agricultural-btn primary-btn" :disabled="loading">
              <i v-if="loading" class="fas fa-spinner fa-spin"></i>
              <i v-else class="fas fa-save"></i>
              {{ isEditMode ? 'تحديث البيانات' : 'حفظ البيانات' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, reactive, computed, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useUsersStore } from '@/stores/users';

export default {
  name: 'UserForm',

  setup() {
    const route = useRoute();
    const router = useRouter();
    const usersStore = useUsersStore();

    const loading = ref(false);
    const errors = ref({});
    const isEditMode = computed(() => !!route.params.id);

    const form = reactive({
      name: '',
      email: '',
      phone: '',
      city: '',
      address: '',
      national_id: '',
      role: '',
      password: '',
      password_confirmation: '',
      is_active: true
    });

    // تحميل بيانات المستخدم للتعديل
    const loadUser = async () => {
      if (isEditMode.value) {
        try {
          loading.value = true;
          const response = await usersStore.fetchUser(route.params.id);
          const user = response.data || response;
          
          Object.assign(form, {
            name: user.name || '',
            email: user.email || '',
            phone: user.phone || '',
            city: user.city || '',
            address: user.address || '',
            national_id: user.national_id || '',
            role: user.role || '',
            is_active: user.is_active ?? true
          });
        } catch (error) {
          console.error('خطأ في تحميل المستخدم:', error);
          alert('فشل تحميل بيانات المستخدم');
          router.push('/users');
        } finally {
          loading.value = false;
        }
      }
    };

    // إرسال النموذج
    const submitForm = async () => {
      loading.value = true;
      errors.value = {};

      try {
        const dataToSend = { ...form };
        
        // إزالة حقول كلمة المرور إذا كانت فارغة في وضع التعديل
        if (isEditMode.value) {
          delete dataToSend.password;
          delete dataToSend.password_confirmation;
        }

        if (isEditMode.value) {
          await usersStore.updateUser(route.params.id, dataToSend);
          alert('تم تحديث المستخدم بنجاح');
        } else {
          await usersStore.createUser(dataToSend);
          alert('تم إضافة المستخدم بنجاح');
        }

        router.push('/users');
      } catch (error) {
        console.error('خطأ في حفظ المستخدم:', error);
        
        if (error.response?.data?.errors) {
          errors.value = error.response.data.errors;
        } else {
          alert(error.response?.data?.message || 'حدث خطأ أثناء حفظ المستخدم');
        }
      } finally {
        loading.value = false;
      }
    };

    onMounted(() => {
      loadUser();
    });

    return {
      form,
      errors,
      loading,
      isEditMode,
      submitForm
    };
  }
};
</script>

<style scoped>
/* صفحة النموذج الزراعية */
.agricultural-form-page {
  min-height: 100vh;
  background: linear-gradient(135deg, #e8f5e9 0%, #f1f8e9 100%);
  padding: 30px 15px;
}

.agricultural-card {
  max-width: 900px;
  margin: 0 auto;
  border-radius: 16px;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
  overflow: hidden;
  background: #ffffff;
  border: 1px solid #e8f5e9;
  animation: fadeInUp 0.6s ease-out;
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.agricultural-header {
  background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
  padding: 0;
}

.header-content {
  padding: 25px 30px;
}

.title-section {
  display: flex;
  align-items: center;
  gap: 15px;
}

.agricultural-icon {
  font-size: 32px;
  color: #c8e6c9;
}

.card-title {
  color: white;
  font-weight: 700;
  font-size: 1.6rem;
  margin: 0;
}

.agricultural-body {
  padding: 40px 35px;
}

/* شبكة النموذج */
.form-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 25px;
  margin-bottom: 30px;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.form-group-full {
  grid-column: 1 / -1;
}

.form-group label {
  font-weight: 600;
  color: #2e7d32;
  font-size: 0.95rem;
}

/* حاوية الإدخال */
.input-container {
  position: relative;
}

.input-icon {
  position: absolute;
  left: 15px;
  top: 50%;
  transform: translateY(-50%);
  color: #66bb6a;
  font-size: 16px;
}

.form-input {
  width: 100%;
  padding: 14px 15px 14px 45px;
  border: 2px solid #e0e0e0;
  border-radius: 10px;
  font-size: 0.95rem;
  transition: all 0.3s ease;
  background: #fafafa;
}

.form-input:focus {
  border-color: #4caf50;
  outline: none;
  box-shadow: 0 0 0 4px rgba(76, 175, 80, 0.15);
  background: white;
}

.form-input.error {
  border-color: #f44336;
  background: #ffebee;
}

.error-message {
  color: #d32f2f;
  font-size: 0.85rem;
  font-weight: 500;
}

/* مفتاح التبديل */
.switch-label {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: #f1f8e9;
  padding: 15px 20px;
  border-radius: 10px;
  font-weight: 600;
  color: #2e7d32;
  font-size: 1rem;
}

.switch-container {
  display: flex;
  align-items: center;
  gap: 12px;
}

.switch {
  position: relative;
  display: inline-block;
  width: 56px;
  height: 28px;
}

.switch input {
  opacity: 0;
  width: 0;
  height: 0;
}

.slider {
  position: absolute;
  cursor: pointer;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: #ccc;
  transition: .4s;
  border-radius: 28px;
}

.slider:before {
  position: absolute;
  content: "";
  height: 20px;
  width: 20px;
  left: 4px;
  bottom: 4px;
  background-color: white;
  transition: .4s;
  border-radius: 50%;
}

input:checked + .slider {
  background-color: #4caf50;
}

input:checked + .slider:before {
  transform: translateX(28px);
}

.switch-text {
  font-weight: 600;
  color: #2e7d32;
  min-width: 60px;
}

/* أزرار العمليات */
.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 15px;
  padding-top: 25px;
  border-top: 2px solid #e8f5e9;
}

.agricultural-btn {
  border-radius: 10px;
  padding: 14px 28px;
  font-weight: 600;
  border: none;
  transition: all 0.3s ease;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 10px;
  font-size: 1rem;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
  color: white;
  box-shadow: 0 4px 15px rgba(76, 175, 80, 0.3);
}

.primary-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(76, 175, 80, 0.4);
}

.primary-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none;
}

.secondary-btn {
  background: #e0e0e0;
  color: #616161;
}

.secondary-btn:hover {
  background: #bdbdbd;
  transform: translateY(-2px);
}

/* تصميم متجاوب */
@media (max-width: 768px) {
  .agricultural-form-page {
    padding: 20px 10px;
  }

  .agricultural-body {
    padding: 25px 20px;
  }

  .form-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }

  .card-title {
    font-size: 1.3rem;
  }

  .agricultural-icon {
    font-size: 26px;
  }
}

@media (max-width: 576px) {
  .header-content {
    padding: 20px;
  }

  .agricultural-body {
    padding: 20px 15px;
  }

  .form-actions {
    flex-direction: column-reverse;
  }

  .agricultural-btn {
    width: 100%;
    justify-content: center;
  }

  .switch-label {
    flex-direction: column;
    gap: 12px;
    text-align: center;
  }
}
</style>

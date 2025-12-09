<template>
  <div class="user-form-container">
    <div class="form-header">
      <h2 v-if="isEditMode">تعديل المستخدم</h2>
      <h2 v-else>إضافة مستخدم جديد</h2>
    </div>

    <form @submit.prevent="submitForm" class="user-form">
      <!-- معلومات أساسية -->
      <div class="form-section">
        <h3>المعلومات الأساسية</h3>

        <div class="form-row">
          <div class="form-group">
            <label for="name">الاسم الكامل</label>
            <input
              type="text"
              id="name"
              v-model="form.name"
              required
              :class="{ 'error': errors.name }"
            />
            <span v-if="errors.name" class="error-message">{{ errors.name }}</span>
          </div>

          <div class="form-group">
            <label for="email">البريد الإلكتروني *</label>
            <input
              type="email"
              id="email"
              v-model="form.email"
              required
              :class="{ 'error': errors.email }"
            />
            <span v-if="errors.email" class="error-message">{{ errors.email }}</span>
          </div>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="phone">رقم الهاتف</label>
            <input
              type="tel"
              id="phone"
              v-model="form.phone"
              :class="{ 'error': errors.phone }"
            />
            <span v-if="errors.phone" class="error-message">{{ errors.phone }}</span>
          </div>

          <div class="form-group">
            <label for="role">الدور *</label>
            <select
              id="role"
              v-model="form.role"
              required
              :class="{ 'error': errors.role }"
            >
              <option value="">اختر الدور</option>
              <option value="admin">مدير</option>
              <option value="farmer">مزارع</option>
              <option value="consultant">مستشار</option>
              <option value="logistics">خدمات لوجستية</option>
            </select>
            <span v-if="errors.role" class="error-message">{{ errors.role }}</span>
          </div>
        </div>

        <!-- كلمة المرور (للمستخدمين الجدد فقط) -->
        <div v-if="!isEditMode" class="form-row">
          <div class="form-group">
            <label for="password">كلمة المرور *</label>
            <input
              type="password"
              id="password"
              v-model="form.password"
              required
              :class="{ 'error': errors.password }"
            />
            <span v-if="errors.password" class="error-message">{{ errors.password }}</span>
          </div>

          <div class="form-group">
            <label for="password_confirmation">تأكيد كلمة المرور *</label>
            <input
              type="password"
              id="password_confirmation"
              v-model="form.password_confirmation"
              required
              :class="{ 'error': errors.password_confirmation }"
            />
            <span v-if="errors.password_confirmation" class="error-message">{{ errors.password_confirmation }}</span>
          </div>
        </div>
      </div>

      <!-- حالة المستخدم -->
      <div class="form-section">
        <h3>إعدادات الحساب</h3>

        <div class="form-row">
          <div class="form-group">
            <label class="checkbox-label">
              <input
                type="checkbox"
                v-model="form.is_active"
              />
              <span class="checkmark"></span>
              حساب نشط
            </label>
          </div>
        </div>
      </div>

      <!-- أزرار العمليات -->
      <div class="form-actions">
        <button type="submit" :disabled="loading" class="btn btn-primary">
          <i v-if="loading" class="fas fa-spinner fa-spin"></i>
          {{ isEditMode ? 'تحديث' : 'حفظ' }}
        </button>
        <router-link to="/users" class="btn btn-secondary">إلغاء</router-link>
      </div>
    </form>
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
    const userStore = useUsersStore();

    const loading = ref(false);
    const errors = ref({});
    const isEditMode = computed(() => !!route.params.id);

    const form = reactive({
      name: '',
      email: '',
      phone: '',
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
          const response = await userStore.fetchUser(route.params.id);
          const user = response.data || response;
          Object.assign(form, {
            name: user.name,
            email: user.email,
            phone: user.phone || '',
            role: user.role || user.roles?.[0]?.name || '',
            is_active: user.is_active ?? true
          });
        } catch (error) {
          console.error('خطأ في تحميل المستخدم:', error);
          alert('فشل تحميل بيانات المستخدم');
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
        // إعداد البيانات للإرسال
        const dataToSend = { ...form };
        
        // إزالة حقول كلمة المرور إذا كانت فارغة في وضع التعديل
        if (isEditMode.value) {
          delete dataToSend.password;
          delete dataToSend.password_confirmation;
        }

        let response;
        if (isEditMode.value) {
          response = await userStore.updateUser(route.params.id, dataToSend);
        } else {
          response = await userStore.createUser(dataToSend);
        }

        alert(isEditMode.value ? 'تم تحديث المستخدم بنجاح' : 'تم إضافة المستخدم بنجاح');
        router.push('/users');
      } catch (error) {
        if (error.response?.data?.errors) {
          errors.value = error.response.data.errors;
        } else {
          alert(error.response?.data?.message || 'حدث خطأ أثناء حفظ المستخدم');
        }
        console.error('خطأ في حفظ المستخدم:', error);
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
.user-form-container {
  max-width: 800px;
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

.user-form {
  background: #fff;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.form-section {
  margin-bottom: 30px;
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
.form-group select {
  width: 100%;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 14px;
  transition: border-color 0.3s;
}

.form-group input:focus,
.form-group select:focus {
  outline: none;
  border-color: #27ae60;
}

.form-group input.error,
.form-group select.error {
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
}

.checkbox-label input[type="checkbox"] {
  margin-left: 10px;
}

.form-actions {
  display: flex;
  gap: 10px;
  justify-content: flex-end;
  margin-top: 30px;
  border-top: 1px solid #eee;
  padding-top: 20px;
}

.btn {
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  text-decoration: none;
  font-weight: 500;
  transition: background-color 0.3s;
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
  }
}
</style>

<template>
  <!-- مكون تفاصيل المزارع -->
  <div class="farmer-details-container" v-if="farmer">
    <!-- رأس التفاصيل -->
    <div class="details-header">
      <div class="farmer-avatar">
        <i class="fas fa-user-circle"></i>
      </div>
      <div class="farmer-info">
        <h2 class="farmer-name">{{ farmer.name }}</h2>
        <p class="farmer-email">{{ farmer.email }}</p>
        <div class="farmer-status">
          <span 
            :class="['status-badge', farmer.is_active ? 'active' : 'inactive']"
          >
            <i :class="farmer.is_active ? 'fas fa-check-circle' : 'fas fa-times-circle'"></i>
            {{ farmer.is_active ? 'نشط' : 'غير نشط' }}
          </span>
        </div>
      </div>
      <div class="header-actions">
        <button 
          class="btn btn-warning" 
          @click="editFarmer"
          title="تعديل"
        >
          <i class="fas fa-edit"></i>
          تعديل
        </button>
        <button 
          :class="['btn', farmer.is_active ? 'btn-danger' : 'btn-success']"
          @click="toggleStatus"
          :title="farmer.is_active ? 'إلغاء التفعيل' : 'تفعيل'"
        >
          <i :class="farmer.is_active ? 'fas fa-ban' : 'fas fa-check'"></i>
          {{ farmer.is_active ? 'إلغاء التفعيل' : 'تفعيل' }}
        </button>
      </div>
    </div>

    <!-- محتوى التفاصيل -->
    <div class="details-content">
      <div class="row">
        <!-- المعلومات الشخصية -->
        <div class="col-md-6">
          <div class="details-section">
            <h4 class="section-title">
              <i class="fas fa-user"></i>
              المعلومات الشخصية
            </h4>
            <div class="details-grid">
              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-user"></i>
                  الاسم الكامل
                </div>
                <div class="detail-value">{{ farmer.name }}</div>
              </div>

              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-envelope"></i>
                  البريد الإلكتروني
                </div>
                <div class="detail-value">
                  <a :href="`mailto:${farmer.email}`">{{ farmer.email }}</a>
                </div>
              </div>

              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-phone"></i>
                  رقم الهاتف
                </div>
                <div class="detail-value">
                  <a :href="`tel:${farmer.phone}`">{{ farmer.phone }}</a>
                </div>
              </div>

              <div class="detail-item" v-if="farmer.national_id">
                <div class="detail-label">
                  <i class="fas fa-id-card"></i>
                  الرقم الوطني
                </div>
                <div class="detail-value">{{ farmer.national_id }}</div>
              </div>

              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-calendar-plus"></i>
                  تاريخ التسجيل
                </div>
                <div class="detail-value">{{ formatDate(farmer.created_at) }}</div>
              </div>

              <div class="detail-item" v-if="farmer.experience_years">
                <div class="detail-label">
                  <i class="fas fa-clock"></i>
                  سنوات الخبرة
                </div>
                <div class="detail-value">{{ farmer.experience_years }} سنة</div>
              </div>
            </div>
          </div>
        </div>

        <!-- معلومات الموقع -->
        <div class="col-md-6">
          <div class="details-section">
            <h4 class="section-title">
              <i class="fas fa-map-marker-alt"></i>
              معلومات الموقع
            </h4>
            <div class="details-grid">
              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-city"></i>
                  المدينة
                </div>
                <div class="detail-value">{{ farmer.city }}</div>
              </div>

              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-home"></i>
                  العنوان التفصيلي
                </div>
                <div class="detail-value">{{ farmer.address }}</div>
              </div>

              <div class="detail-item" v-if="farmer.latitude && farmer.longitude">
                <div class="detail-label">
                  <i class="fas fa-map"></i>
                  الإحداثيات
                </div>
                <div class="detail-value">
                  {{ farmer.latitude }}, {{ farmer.longitude }}
                  <button 
                    class="btn btn-sm btn-outline-primary ml-2"
                    @click="showOnMap"
                    title="عرض على الخريطة"
                  >
                    <i class="fas fa-external-link-alt"></i>
                  </button>
                </div>
              </div>

              <div class="detail-item" v-if="farmer.farming_type">
                <div class="detail-label">
                  <i class="fas fa-seedling"></i>
                  نوع الزراعة
                </div>
                <div class="detail-value">{{ farmer.farming_type }}</div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- الملاحظات -->
      <div class="row" v-if="farmer.notes">
        <div class="col-md-12">
          <div class="details-section">
            <h4 class="section-title">
              <i class="fas fa-sticky-note"></i>
              ملاحظات إضافية
            </h4>
            <div class="notes-content">
              {{ farmer.notes }}
            </div>
          </div>
        </div>
      </div>

      <!-- إحصائيات المزارع -->
      <div class="row">
        <div class="col-md-12">
          <div class="details-section">
            <h4 class="section-title">
              <i class="fas fa-chart-bar"></i>
              إحصائيات المزارع
            </h4>
            <div class="stats-grid">
              <div class="stat-card">
                <div class="stat-icon">
                  <i class="fas fa-seedling"></i>
                </div>
                <div class="stat-content">
                  <div class="stat-number">{{ farmer.farms_count || 0 }}</div>
                  <div class="stat-label">عدد المزارع</div>
                </div>
              </div>

              <div class="stat-card">
                <div class="stat-icon">
                  <i class="fas fa-leaf"></i>
                </div>
                <div class="stat-content">
                  <div class="stat-number">{{ farmer.harvests_count || 0 }}</div>
                  <div class="stat-label">عدد المحاصيل</div>
                </div>
              </div>

              <div class="stat-card">
                <div class="stat-icon">
                  <i class="fas fa-clipboard-list"></i>
                </div>
                <div class="stat-content">
                  <div class="stat-number">{{ farmer.eval_requests_count || 0 }}</div>
                  <div class="stat-label">طلبات التقييم</div>
                </div>
              </div>

              <div class="stat-card">
                <div class="stat-icon">
                  <i class="fas fa-file-alt"></i>
                </div>
                <div class="stat-content">
                  <div class="stat-number">{{ farmer.reports_count || 0 }}</div>
                  <div class="stat-label">التقارير</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- قائمة المزارع التابعة -->
      <div class="row" v-if="farmer.farms && farmer.farms.length > 0">
        <div class="col-md-12">
          <div class="details-section">
            <h4 class="section-title">
              <i class="fas fa-seedling"></i>
              المزارع التابعة
            </h4>
            <div class="farms-list">
              <div 
                v-for="farm in farmer.farms" 
                :key="farm.id"
                class="farm-item"
              >
                <div class="farm-info">
                  <div class="farm-name">{{ farm.crop }}</div>
                  <div class="farm-location">{{ farm.location }}</div>
                  <div class="farm-area">{{ farm.area_with_unit }}</div>
                </div>
                <div class="farm-status">
                  <span 
                    :class="['status-badge', 'small', farm.status === 'active' ? 'active' : 'inactive']"
                  >
                    {{ farm.status_label }}
                  </span>
                </div>
              </div>
            </div>
          </div>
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
  </div>

  <!-- حالة التحميل -->
  <div v-else class="loading-container">
    <div class="spinner-border text-primary" role="status">
      <span class="sr-only">جاري التحميل...</span>
    </div>
    <p>جاري تحميل تفاصيل المزارع...</p>
  </div>
</template>

<script>
/**
 * مكون تفاصيل المزارع
 * 
 * هذا المكون مسؤول عن:
 * 1. عرض تفاصيل مزارع محدد
 * 2. عرض المعلومات الشخصية والموقعية
 * 3. عرض إحصائيات المزارع التابعة
 * 4. إمكانية تعديل المزارع
 * 5. إمكانية تبديل حالة المزارع
 * 6. عرض المزارع التابعة للمزارع
 */

import { ref } from 'vue';
import { useFarmersStore } from '@/stores/farmers';

export default {
  name: 'FarmerDetails',

  props: {
    // بيانات المزارع المراد عرض تفاصيله
    farmer: {
      type: Object,
      required: true
    }
  },

  emits: ['edit', 'status-changed'],

  setup(props, { emit }) {
    // استخدام متجر المزارعين
    const farmersStore = useFarmersStore();

    // حالة التطبيق
    const error = ref(null);          // رسائل الخطأ
    const success = ref(null);        // رسائل النجاح

    /**
     * تعديل المزارع
     */
    const editFarmer = () => {
      emit('edit', props.farmer);
    };

    /**
     * تبديل حالة المزارع
     */
    const toggleStatus = async () => {
      if (!confirm(`هل أنت متأكد من ${props.farmer.is_active ? 'إلغاء تفعيل' : 'تفعيل'} هذا المزارع؟`)) {
        return;
      }

      try {
        await farmersStore.toggleFarmerStatus(props.farmer.id);
        success.value = `تم ${props.farmer.is_active ? 'إلغاء تفعيل' : 'تفعيل'} المزارع بنجاح`;
        
        // إخفاء رسالة النجاح بعد 3 ثوان
        setTimeout(() => {
          success.value = null;
        }, 3000);

        // إشعار المكون الأب بتغيير الحالة
        emit('status-changed');

      } catch (err) {
        error.value = farmersStore.getError || 'حدث خطأ أثناء تبديل حالة المزارع';
        console.error('Error toggling farmer status:', err);
      }
    };

    /**
     * عرض المزارع على الخريطة
     */
    const showOnMap = () => {
      if (props.farmer.latitude && props.farmer.longitude) {
        const url = `https://www.google.com/maps?q=${props.farmer.latitude},${props.farmer.longitude}`;
        window.open(url, '_blank');
      }
    };

    /**
     * تنسيق التاريخ للعرض
     * 
     * @param {string} dateString - التاريخ بصيغة نصية
     * @returns {string} - التاريخ بصيغة مقروءة
     */
    const formatDate = (dateString) => {
      if (!dateString) return '-';
      
      const date = new Date(dateString);
      return date.toLocaleDateString('ar-SA', {
        year: 'numeric',
        month: 'long',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
      });
    };

    // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
    return {
      error,
      success,
      editFarmer,
      toggleStatus,
      showOnMap,
      formatDate
    };
  }
};
</script>

<style scoped>
/* أنماط مكون تفاصيل المزارع */

.farmer-details-container {
  padding: 20px;
}

/* رأس التفاصيل */
.details-header {
  display: flex;
  align-items: center;
  padding: 30px;
  background: linear-gradient(135deg, #2e7d32 0%, #4caf50 100%);
  border-radius: 12px;
  color: white;
  margin-bottom: 30px;
}

.farmer-avatar {
  font-size: 64px;
  margin-left: 20px;
  opacity: 0.9;
}

.farmer-info {
  flex: 1;
}

.farmer-name {
  margin: 0 0 10px 0;
  font-size: 28px;
  font-weight: bold;
}

.farmer-email {
  margin: 0 0 15px 0;
  font-size: 16px;
  opacity: 0.9;
}

.farmer-status {
  margin: 0;
}

.status-badge {
  display: inline-flex;
  align-items: center;
  padding: 6px 12px;
  border-radius: 16px;
  font-size: 14px;
  font-weight: 500;
  background-color: rgba(255, 255, 255, 0.2);
  color: white;
}

.status-badge.active {
  background-color: rgba(40, 167, 69, 0.8);
}

.status-badge.inactive {
  background-color: rgba(220, 53, 69, 0.8);
}

.status-badge i {
  margin-left: 6px;
  font-size: 12px;
}

.status-badge.small {
  padding: 4px 8px;
  font-size: 12px;
}

.header-actions {
  display: flex;
  gap: 10px;
}

/* محتوى التفاصيل */
.details-content {
  background-color: white;
  border-radius: 12px;
  padding: 30px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

/* أقسام التفاصيل */
.details-section {
  margin-bottom: 30px;
}

.section-title {
  margin: 0 0 20px 0;
  color: #2e7d32;
  font-size: 20px;
  font-weight: 600;
  display: flex;
  align-items: center;
  padding-bottom: 10px;
  border-bottom: 2px solid #e9ecef;
}

.section-title i {
  margin-left: 10px;
  font-size: 18px;
}

/* شبكة التفاصيل */
.details-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 20px;
}

.detail-item {
  display: flex;
  flex-direction: column;
  padding: 15px;
  background-color: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #2e7d32;
}

.detail-label {
  display: flex;
  align-items: center;
  font-weight: 600;
  color: #333;
  margin-bottom: 8px;
  font-size: 14px;
}

.detail-label i {
  margin-left: 8px;
  color: #2e7d32;
  width: 16px;
}

.detail-value {
  color: #666;
  font-size: 16px;
  line-height: 1.5;
}

.detail-value a {
  color: #2e7d32;
  text-decoration: none;
}

.detail-value a:hover {
  text-decoration: underline;
}

/* الملاحظات */
.notes-content {
  background-color: #f8f9fa;
  padding: 20px;
  border-radius: 8px;
  border-left: 4px solid #2e7d32;
  color: #666;
  line-height: 1.6;
  font-size: 16px;
}

/* إحصائيات المزارع */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 20px;
}

.stat-card {
  display: flex;
  align-items: center;
  padding: 20px;
  background-color: #f8f9fa;
  border-radius: 12px;
  border-left: 4px solid #2e7d32;
  transition: transform 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-2px);
}

.stat-icon {
  font-size: 32px;
  color: #2e7d32;
  margin-left: 15px;
}

.stat-content {
  flex: 1;
}

.stat-number {
  font-size: 24px;
  font-weight: bold;
  color: #333;
  margin-bottom: 5px;
}

.stat-label {
  font-size: 14px;
  color: #666;
}

/* قائمة المزارع */
.farms-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 15px;
}

.farm-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px;
  background-color: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #4caf50;
}

.farm-info {
  flex: 1;
}

.farm-name {
  font-weight: 600;
  color: #333;
  margin-bottom: 5px;
}

.farm-location {
  font-size: 14px;
  color: #666;
  margin-bottom: 3px;
}

.farm-area {
  font-size: 12px;
  color: #999;
}

/* الأزرار */
.btn {
  display: inline-block;
  padding: 10px 20px;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  text-align: center;
  transition: all 0.3s ease;
  text-decoration: none;
}

.btn-warning {
  background-color: #ffc107;
  color: #212529;
}

.btn-warning:hover {
  background-color: #e0a800;
  transform: translateY(-1px);
}

.btn-danger {
  background-color: #dc3545;
  color: white;
}

.btn-danger:hover {
  background-color: #c82333;
  transform: translateY(-1px);
}

.btn-success {
  background-color: #28a745;
  color: white;
}

.btn-success:hover {
  background-color: #218838;
  transform: translateY(-1px);
}

.btn-outline-primary {
  background-color: transparent;
  color: #2e7d32;
  border: 1px solid #2e7d32;
}

.btn-outline-primary:hover {
  background-color: #2e7d32;
  color: white;
}

.btn-sm {
  padding: 6px 12px;
  font-size: 12px;
}

/* التنبيهات */
.alert {
  margin-bottom: 20px;
  border-radius: 8px;
  border: none;
  padding: 15px 20px;
}

.alert-danger {
  background-color: #f8d7da;
  color: #721c24;
}

.alert-success {
  background-color: #d4edda;
  color: #155724;
}

.alert i {
  margin-left: 8px;
}

/* حالة التحميل */
.loading-container {
  text-align: center;
  padding: 60px 20px;
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.loading-container p {
  margin-top: 15px;
  color: #666;
  font-size: 16px;
}

/* التجاوب مع الشاشات الصغيرة */
@media (max-width: 768px) {
  .details-header {
    flex-direction: column;
    text-align: center;
    gap: 20px;
  }

  .farmer-avatar {
    margin: 0;
  }

  .header-actions {
    flex-direction: column;
    width: 100%;
  }

  .details-content {
    padding: 20px;
  }

  .details-grid {
    grid-template-columns: 1fr;
  }

  .stats-grid {
    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
  }

  .farms-list {
    grid-template-columns: 1fr;
  }

  .farm-item {
    flex-direction: column;
    gap: 10px;
    text-align: center;
  }
}

/* تحسينات إضافية */
.btn:focus {
  outline: 2px solid #2e7d32;
  outline-offset: 2px;
}

/* تأثيرات الحركة */
.detail-item,
.stat-card,
.farm-item {
  animation: fadeInUp 0.3s ease-out;
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>

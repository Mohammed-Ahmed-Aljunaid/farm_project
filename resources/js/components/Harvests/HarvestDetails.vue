<template>
    <div class="agricultural-details-container" v-if="harvest">
      <!-- رأس التفاصيل -->
      <div class="details-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <div class="harvest-icon">
              <i class="fas fa-leaf"></i>
            </div>
            <div class="harvest-info">
              <h3 class="card-title">{{ harvest.name }}</h3>
              <p class="harvest-description">{{ harvest.description }}</p>
              <div class="status-indicator">
                <div class="status-dot" :class="{ active: harvest.is_active }"></div>
                <span class="status-text">{{ harvest.is_active ? 'نشط' : 'غير نشط' }}</span>
              </div>
            </div>
          </div>
          <div class="header-actions">
            <button
              class="agricultural-btn secondary-btn"
              @click="editHarvest"
              title="تعديل"
            >
              <i class="fas fa-edit"></i> تعديل
            </button>
            <button
              :class="['agricultural-btn', harvest.is_active ? 'danger-btn' : 'success-btn']"
              @click="toggleStatus"
              :title="harvest.is_active ? 'إلغاء التفعيل' : 'تفعيل'"
            >
              <i :class="harvest.is_active ? 'fas fa-ban' : 'fas fa-check'"></i>
              {{ harvest.is_active ? 'إلغاء التفعيل' : 'تفعيل' }}
            </button>
          </div>
        </div>
      </div>

      <!-- محتوى التفاصيل -->
      <div class="card-body agricultural-body">
        <div v-if="error" class="error-container">
          <i class="fas fa-exclamation-triangle error-icon"></i>
          <p class="error-text">{{ error }}</p>
        </div>

        <div v-if="success" class="success-container">
          <i class="fas fa-check-circle success-icon"></i>
          <p class="success-text">{{ success }}</p>
        </div>

        <div class="details-grid">
          <!-- المعلومات الأساسية -->
          <div class="details-section">
            <div class="section-header">
              <i class="fas fa-leaf section-icon"></i>
              <h3 class="section-title">المعلومات الأساسية</h3>
            </div>
            <div class="details-items">
              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-leaf detail-icon"></i>
                  اسم المحصول
                </div>
                <div class="detail-value">{{ harvest.name }}</div>
              </div>

              <div class="detail-item" v-if="harvest.description">
                <div class="detail-label">
                  <i class="fas fa-align-right detail-icon"></i>
                  الوصف
                </div>
                <div class="detail-value">{{ harvest.description }}</div>
              </div>

              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-tags detail-icon"></i>
                  نوع المحصول
                </div>
                <div class="detail-value">
                  <span class="type-badge" :class="getTypeClass(harvest.type)">
                    {{ harvest.type_label }}
                  </span>
                </div>
              </div>

              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-seedling detail-icon"></i>
                  المزرعة
                </div>
                <div class="detail-value">
                  {{ harvest.farm.crop }} - {{ harvest.farm.farmer.name }}
                </div>
              </div>

              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-calendar-plus detail-icon"></i>
                  تاريخ التسجيل
                </div>
                <div class="detail-value">{{ formatDate(harvest.created_at) }}</div>
              </div>
            </div>
          </div>

          <!-- معلومات الكمية والتاريخ -->
          <div class="details-section">
            <div class="section-header">
              <i class="fas fa-chart-bar section-icon"></i>
              <h3 class="section-title">معلومات الكمية والتاريخ</h3>
            </div>
            <div class="details-items">
              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-weight detail-icon"></i>
                  الكمية
                </div>
                <div class="detail-value">
                  <span class="quantity">{{ harvest.quantity }}</span>
                  <span class="unit">{{ harvest.unit }}</span>
                </div>
              </div>

              <div class="detail-item">
                <div class="detail-label">
                  <i class="fas fa-calendar-check detail-icon"></i>
                  تاريخ الحصاد
                </div>
                <div class="detail-value">{{ formatDate(harvest.harvest_date) }}</div>
              </div>

              <div class="detail-item" v-if="harvest.expiry_date">
                <div class="detail-label">
                  <i class="fas fa-calendar-times detail-icon"></i>
                  تاريخ انتهاء الصلاحية
                </div>
                <div class="detail-value">{{ formatDate(harvest.expiry_date) }}</div>
              </div>

              <div class="detail-item" v-if="harvest.expected_price">
                <div class="detail-label">
                  <i class="fas fa-money-bill-wave detail-icon"></i>
                  السعر المتوقع
                </div>
                <div class="detail-value">{{ formatPrice(harvest.expected_price) }}</div>
              </div>

              <div class="detail-item" v-if="harvest.quality">
                <div class="detail-label">
                  <i class="fas fa-star detail-icon"></i>
                  الجودة
                </div>
                <div class="detail-value">
                  <span class="quality-badge" :class="getQualityClass(harvest.quality)">
                    {{ harvest.quality }}
                  </span>
                </div>
              </div>

              <div class="detail-item" v-if="harvest.farming_method">
                <div class="detail-label">
                  <i class="fas fa-seedling detail-icon"></i>
                  طريقة الزراعة
                </div>
                <div class="detail-value">{{ harvest.farming_method }}</div>
              </div>
            </div>
          </div>
        </div>

        <!-- الملاحظات -->
        <div class="details-section full-width" v-if="harvest.notes">
          <div class="section-header">
            <i class="fas fa-sticky-note section-icon"></i>
            <h3 class="section-title">ملاحظات إضافية</h3>
          </div>
          <div class="notes-content">
            {{ harvest.notes }}
          </div>
        </div>

        <!-- معلومات المزرعة -->
        <div class="details-section full-width">
          <div class="section-header">
            <i class="fas fa-seedling section-icon"></i>
            <h3 class="section-title">معلومات المزرعة</h3>
          </div>
          <div class="farm-info-card">
            <div class="farm-details">
              <div class="farm-name">{{ harvest.farm.crop }}</div>
              <div class="farmer-name">{{ harvest.farm.farmer.name }}</div>
              <div class="farm-location">{{ harvest.farm.location }}</div>
              <div class="farm-area">{{ harvest.farm.area_with_unit }}</div>
            </div>
            <div class="farm-status">
              <div class="status-indicator">
                <div class="status-dot" :class="{ active: harvest.farm.status === 'active' }"></div>
                <span class="status-text">{{ harvest.farm.status_label }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- حالة التحميل -->
    <div v-else class="loading-container">
      <div class="spinner">
        <div class="spinner-circle"></div>
      </div>
      <p class="loading-text">جاري تحميل تفاصيل المحصول...</p>
    </div>
  </template>

  <script>
  /**
   * مكون تفاصيل المحصول
   *
   * هذا المكون مسؤول عن:
   * 1. عرض تفاصيل محصول محدد
   * 2. عرض المعلومات الأساسية والكمية والتاريخ
   * 3. عرض معلومات المزرعة التابعة
   * 4. إمكانية تعديل المحصول
   * 5. إمكانية تبديل حالة المحصول
   */

  import { ref } from 'vue';
  import { useHarvestsStore } from '@/stores/harvests';

  export default {
    name: 'HarvestDetails',

    props: {
      // بيانات المحصول المراد عرض تفاصيله
      harvest: {
        type: Object,
        required: true
      }
    },

    emits: ['edit', 'status-changed'],

    setup(props, { emit }) {
      // استخدام متجر المحاصيل
      const harvestsStore = useHarvestsStore();

      // حالة التطبيق
      const error = ref(null);          // رسائل الخطأ
      const success = ref(null);        // رسائل النجاح

      /**
       * تعديل المحصول
       */
      const editHarvest = () => {
        emit('edit', props.harvest);
      };

      /**
       * تبديل حالة المحصول
       */
      const toggleStatus = async () => {
        if (!confirm(`هل أنت متأكد من ${props.harvest.is_active ? 'إلغاء تفعيل' : 'تفعيل'} هذا المحصول؟`)) {
          return;
        }

        try {
          await harvestsStore.toggleHarvestStatus(props.harvest.id);
          success.value = `تم ${props.harvest.is_active ? 'إلغاء تفعيل' : 'تفعيل'} المحصول بنجاح`;

          // إخفاء رسالة النجاح بعد 3 ثوان
          setTimeout(() => {
            success.value = null;
          }, 3000);

          // إشعار المكون الأب بتغيير الحالة
          emit('status-changed');

        } catch (err) {
          error.value = harvestsStore.getError || 'حدث خطأ أثناء تبديل حالة المحصول';
          console.error('Error toggling harvest status:', err);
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

      /**
       * تنسيق السعر للعرض
       *
       * @param {number} price - السعر
       * @returns {string} - السعر بصيغة مقروءة
       */
      const formatPrice = (price) => {
        if (!price) return '-';
        return new Intl.NumberFormat('ar-SA', {
          style: 'currency',
          currency: 'SAR'
        }).format(price);
      };

      /**
       * الحصول على فئة النوع
       *
       * @param {string} type - نوع المحصول
       * @returns {string} - فئة CSS المناسبة
       */
      const getTypeClass = (type) => {
        const typeClasses = {
          'خضروات': 'vegetables-type',
          'فواكه': 'fruits-type',
          'حبوب': 'grains-type',
          'أعشاب': 'herbs-type',
          'أخرى': 'other-type'
        };
        return typeClasses[type] || 'other-type';
      };

      /**
       * الحصول على فئة الجودة
       *
       * @param {string} quality - جودة المحصول
       * @returns {string} - فئة CSS المناسبة
       */
      const getQualityClass = (quality) => {
        const qualityClasses = {
          'ممتاز': 'excellent-quality',
          'جيد': 'good-quality',
          'متوسط': 'average-quality',
          'ضعيف': 'poor-quality'
        };
        return qualityClasses[quality] || 'average-quality';
      };

      // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
      return {
        error,
        success,
        editHarvest,
        toggleStatus,
        formatDate,
        formatPrice,
        getTypeClass,
        getQualityClass
      };
    }
  };
  </script>

  <style scoped>
  /* تصميم زراعي احترافي لتفاصيل المحصول */
  .agricultural-details-container {
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
    overflow: hidden;
    background: #ffffff;
    border: 1px solid #e8f5e9;
  }

  .details-header.agricultural-header {
    background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
    padding: 0;
  }

  .header-content {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 25px;
  }

  .title-section {
    display: flex;
    align-items: center;
    gap: 20px;
  }

  .harvest-icon {
    width: 64px;
    height: 64px;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.2);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 32px;
  }

  .harvest-info {
    display: flex;
    flex-direction: column;
  }

  .card-title {
    color: white;
    font-weight: 700;
    font-size: 1.8rem;
    margin: 0 0 8px 0;
  }

  .harvest-description {
    color: rgba(255, 255, 255, 0.9);
    font-size: 1rem;
    margin: 0 0 12px 0;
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
    background: rgba(255, 255, 255, 0.5);
  }

  .status-dot.active {
    background: white;
    box-shadow: 0 0 0 3px rgba(255, 255, 255, 0.3);
  }

  .status-text {
    color: white;
    font-size: 0.9rem;
  }

  .header-actions {
    display: flex;
    gap: 12px;
  }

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
    font-size: 0.95rem;
  }

  .secondary-btn {
    background: rgba(255, 255, 255, 0.2);
    color: white;
  }

  .secondary-btn:hover {
    background: rgba(255, 255, 255, 0.3);
    transform: translateY(-2px);
  }

  .danger-btn {
    background: rgba(244, 67, 54, 0.8);
    color: white;
  }

  .danger-btn:hover {
    background: rgba(244, 67, 54, 1);
    transform: translateY(-2px);
  }

  .success-btn {
    background: rgba(76, 175, 80, 0.8);
    color: white;
  }

  .success-btn:hover {
    background: rgba(76, 175, 80, 1);
    transform: translateY(-2px);
  }

  .card-body.agricultural-body {
    padding: 30px;
  }

  /* رسائل الخطأ والنجاح */
  .error-container {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
    background: #ffebee;
    border-radius: 10px;
    gap: 15px;
    margin-bottom: 20px;
  }

  .error-icon {
    font-size: 24px;
    color: #f44336;
  }

  .error-text {
    color: #d32f2f;
    font-weight: 500;
  }

  .success-container {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
    background: #e8f5e9;
    border-radius: 10px;
    gap: 15px;
    margin-bottom: 20px;
  }

  .success-icon {
    font-size: 24px;
    color: #4caf50;
  }

  .success-text {
    color: #2e7d32;
    font-weight: 500;
  }

  /* شبكة التفاصيل */
  .details-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 30px;
    margin-bottom: 30px;
  }

  .details-section {
    background: #f8f9fa;
    border-radius: 12px;
    padding: 25px;
    border-left: 4px solid #4caf50;
  }

  .details-section.full-width {
    grid-column: span 2;
  }

  .section-header {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 20px;
  }

  .section-icon {
    font-size: 24px;
    color: #4caf50;
  }

  .section-title {
    margin: 0;
    color: #2e7d32;
    font-size: 1.2rem;
    font-weight: 600;
  }

  .details-items {
    display: flex;
    flex-direction: column;
    gap: 15px;
  }

  .detail-item {
    display: flex;
    flex-direction: column;
    gap: 8px;
    padding: 15px;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  }

  .detail-label {
    display: flex;
    align-items: center;
    font-weight: 600;
    color: #424242;
    font-size: 0.9rem;
  }

  .detail-icon {
    margin-left: 8px;
    color: #4caf50;
    font-size: 16px;
  }

  .detail-value {
    color: #616161;
    font-size: 1rem;
    line-height: 1.5;
  }

  /* شارات النوع */
  .type-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 600;
    text-align: center;
    min-width: 80px;
  }

  .vegetables-type {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    color: white;
  }

  .fruits-type {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
    color: white;
  }

  .grains-type {
    background: linear-gradient(135deg, #fbc02d 0%, #ffeb3b 100%);
    color: #333;
  }

  .herbs-type {
    background: linear-gradient(135deg, #9c27b0 0%, #ba68c8 100%);
    color: white;
  }

  .other-type {
    background: linear-gradient(135deg, #607d8b 0%, #90a4ae 100%);
    color: white;
  }

  /* معلومات الكمية */
  .quantity {
    font-weight: 600;
    color: #212121;
    font-size: 1.1rem;
  }

  .unit {
    font-size: 0.9rem;
    color: #757575;
    margin-right: 5px;
  }

  /* شارات الجودة */
  .quality-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 600;
    text-align: center;
    min-width: 80px;
  }

  .excellent-quality {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    color: white;
  }

  .good-quality {
    background: linear-gradient(135deg, #8bc34a 0%, #cddc39 100%);
    color: #333;
  }

  .average-quality {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
    color: white;
  }

  .poor-quality {
    background: linear-gradient(135deg, #f44336 0%, #ef5350 100%);
    color: white;
  }

  /* الملاحظات */
  .notes-content {
    background: white;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
    color: #616161;
    line-height: 1.6;
    font-size: 1rem;
  }

  /* معلومات المزرعة */
  .farm-info-card {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  }

  .farm-details {
    flex: 1;
  }

  .farm-name {
    font-weight: 600;
    color: #212121;
    font-size: 1.2rem;
    margin-bottom: 8px;
  }

  .farmer-name {
    color: #616161;
    font-size: 1rem;
    margin-bottom: 5px;
  }

  .farm-location {
    color: #616161;
    font-size: 0.9rem;
    margin-bottom: 5px;
  }

  .farm-area {
    color: #9e9e9e;
    font-size: 0.8rem;
  }

  /* حالة التحميل */
  .loading-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
    background: white;
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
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

  /* تأثيرات حركية */
  @keyframes fadeInUp {
    from {
      opacity: 0;
      transform: translateY(20px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }

  .detail-item,
  .farm-info-card {
    animation: fadeInUp 0.3s ease-out;
  }

  /* تصميم متجاوب */
  @media (max-width: 992px) {
    .details-grid {
      grid-template-columns: 1fr;
    }

    .details-section.full-width {
      grid-column: span 1;
    }
  }

  @media (max-width: 768px) {
    .header-content {
      flex-direction: column;
      gap: 20px;
    }

    .title-section {
      flex-direction: column;
      text-align: center;
    }

    .card-title {
      font-size: 1.5rem;
    }

    .agricultural-body {
      padding: 20px;
    }

    .details-section {
      padding: 20px;
    }

    .farm-info-card {
      flex-direction: column;
      gap: 15px;
      text-align: center;
    }
  }
  </style>

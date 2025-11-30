<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-leaf agricultural-icon"></i>
            <h3 class="card-title">قائمة المحاصيل</h3>
          </div>
          <button class="agricultural-btn primary-btn" @click="showCreateForm" :disabled="loading">
            <i class="fas fa-plus"></i> إضافة محصول جديد
          </button>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <div class="filters-container">
          <div class="search-section">
            <div class="search-box">
              <input
                type="text"
                class="search-input"
                v-model="searchQuery"
                @keyup.enter="searchHarvests"
                placeholder="بحث عن محصول..."
              >
              <button class="search-btn" @click="searchHarvests" :disabled="loading">
                <i class="fas fa-search"></i>
              </button>
            </div>
          </div>

          <div class="filter-section">
            <div class="filter-group">
              <label class="filter-label">المزرعة</label>
              <select class="filter-select" v-model="farmFilter" @change="filterHarvests">
                <option value="">جميع المزارع</option>
                <option v-for="farm in farms" :key="farm.id" :value="farm.id">
                  {{ farm.crop }} - {{ farm.farmer.name }}
                </option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">النوع</label>
              <select class="filter-select" v-model="typeFilter" @change="filterHarvests">
                <option value="">جميع الأنواع</option>
                <option value="خضروات">خضروات</option>
                <option value="فواكه">فواكه</option>
                <option value="حبوب">حبوب</option>
                <option value="أعشاب">أعشاب</option>
                <option value="أخرى">أخرى</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">الحالة</label>
              <select class="filter-select" v-model="statusFilter" @change="filterHarvests">
                <option value="">جميع الحالات</option>
                <option value="active">نشط</option>
                <option value="inactive">غير نشط</option>
              </select>
            </div>
          </div>
        </div>

        <div v-if="error" class="error-container">
          <i class="fas fa-exclamation-triangle error-icon"></i>
          <p class="error-text">{{ error }}</p>
        </div>

        <div v-if="success" class="success-container">
          <i class="fas fa-check-circle success-icon"></i>
          <p class="success-text">{{ success }}</p>
        </div>

        <div v-if="loading" class="loading-container">
          <div class="spinner">
            <div class="spinner-circle"></div>
          </div>
          <p class="loading-text">جاري تحميل بيانات المحاصيل...</p>
        </div>

        <div v-else-if="harvests.length > 0" class="table-container">
          <table class="agricultural-table">
            <thead>
              <tr>
                <th>#</th>
                <th>المحصول</th>
                <th>المزرعة</th>
                <th>النوع</th>
                <th>الكمية</th>
                <th>تاريخ الحصاد</th>
                <th>الحالة</th>
                <th>العمليات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(harvest, index) in harvests" :key="harvest.id">
                <td class="index-cell">{{ (currentPage - 1) * perPage + index + 1 }}</td>
                <td class="harvest-cell">
                  <div class="harvest-info">
                    <div class="harvest-icon">
                      <i class="fas fa-leaf"></i>
                    </div>
                    <div class="harvest-details">
                      <div class="harvest-name">{{ harvest.name }}</div>
                      <div class="harvest-description">{{ harvest.description }}</div>
                    </div>
                  </div>
                </td>
                <td class="farm-cell">
                  <div class="farm-info">
                    <div class="farm-name">{{ harvest.farm.crop }}</div>
                    <div class="farmer-name">{{ harvest.farm.farmer.name }}</div>
                  </div>
                </td>
                <td class="type-cell">
                  <div class="type-container">
                    <span class="type-badge" :class="getTypeClass(harvest.type)">
                      {{ harvest.type_label }}
                    </span>
                  </div>
                </td>
                <td class="quantity-cell">
                  <div class="quantity-info">
                    <span class="quantity">{{ harvest.quantity }}</span>
                    <span class="unit">{{ harvest.unit }}</span>
                  </div>
                </td>
                <td class="date-cell">
                  <div class="date-info">
                    <i class="fas fa-calendar"></i>
                    {{ formatDate(harvest.harvest_date) }}
                  </div>
                </td>
                <td class="status-cell">
                  <div class="status-indicator">
                    <div class="status-dot" :class="{ active: harvest.is_active }"></div>
                    <span class="status-text">{{ harvest.is_active ? 'نشط' : 'غير نشط' }}</span>
                  </div>
                </td>
                <td class="actions-cell">
                  <div class="actions-menu">
                    <button class="action-btn view-btn" @click="viewHarvest(harvest)" title="عرض التفاصيل">
                      <i class="fas fa-eye"></i>
                    </button>
                    <button class="action-btn edit-btn" @click="editHarvest(harvest)" title="تعديل">
                      <i class="fas fa-edit"></i>
                    </button>
                    <button
                      class="action-btn toggle-btn"
                      :class="{ active: harvest.is_active }"
                      @click="toggleHarvestStatus(harvest)"
                      :title="harvest.is_active ? 'تعطيل المحصول' : 'تفعيل المحصول'"
                    >
                      <i :class="harvest.is_active ? 'fas fa-ban' : 'fas fa-check'"></i>
                    </button>
                    <button class="action-btn delete-btn" @click="deleteHarvest(harvest)" title="حذف">
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>

          <!-- التصفح -->
          <div class="pagination-container" v-if="totalPages > 1">
            <nav aria-label="تصفح المحاصيل">
              <ul class="pagination">
                <li class="page-item" :class="{ disabled: currentPage === 1 }">
                  <button
                    class="page-link"
                    @click="goToPage(currentPage - 1)"
                    :disabled="currentPage === 1"
                  >
                    <i class="fas fa-chevron-right"></i>
                  </button>
                </li>

                <li
                  v-for="page in visiblePages"
                  :key="page"
                  class="page-item"
                  :class="{ active: page === currentPage }"
                >
                  <button class="page-link" @click="goToPage(page)">
                    {{ page }}
                  </button>
                </li>

                <li class="page-item" :class="{ disabled: currentPage === totalPages }">
                  <button
                    class="page-link"
                    @click="goToPage(currentPage + 1)"
                    :disabled="currentPage === totalPages"
                  >
                    <i class="fas fa-chevron-left"></i>
                  </button>
                </li>
              </ul>
            </nav>
          </div>
        </div>

        <!-- رسالة عدم وجود بيانات -->
        <div v-else class="no-data-container">
          <div class="no-data-icon">
            <i class="fas fa-leaf"></i>
          </div>
          <h3>لا توجد محاصيل</h3>
          <p>لم يتم العثور على أي محاصيل مسجلة في النظام</p>
          <button class="agricultural-btn primary-btn" @click="showCreateForm">
            <i class="fas fa-plus"></i> إضافة أول محصول
          </button>
        </div>
      </div>

      <!-- نافذة إضافة/تعديل المحصول -->
      <div class="modal fade agricultural-modal" id="harvestModal" tabindex="-1" role="dialog" aria-labelledby="harvestModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
          <div class="modal-content">
            <div class="modal-header agricultural-modal-header">
              <div class="modal-title-container">
                <i class="fas fa-leaf modal-icon"></i>
                <h5 class="modal-title" id="harvestModalLabel">
                  {{ isEditing ? 'تعديل بيانات المحصول' : 'إضافة محصول جديد' }}
                </h5>
              </div>
              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body agricultural-modal-body">
              <HarvestForm
                :harvest="currentHarvest"
                :is-editing="isEditing"
                @saved="onHarvestSaved"
                @error="onHarvestError"
              />
            </div>
          </div>
        </div>
      </div>

      <!-- نافذة عرض تفاصيل المحصول -->
      <div class="modal fade agricultural-modal" id="harvestDetailsModal" tabindex="-1" role="dialog" aria-labelledby="harvestDetailsModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
          <div class="modal-content">
            <div class="modal-header agricultural-modal-header">
              <div class="modal-title-container">
                <i class="fas fa-info-circle modal-icon"></i>
                <h5 class="modal-title" id="harvestDetailsModalLabel">
                  تفاصيل المحصول
                </h5>
              </div>
              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body agricultural-modal-body">
              <HarvestDetails
                :harvest="selectedHarvest"
                v-if="selectedHarvest"
              />
            </div>
          </div>
        </div>
      </div>
    </div>
  </template>

  <script>
  /**
   * مكون قائمة المحاصيل
   *
   * هذا المكون مسؤول عن:
   * 1. عرض قائمة جميع المحاصيل المسجلة
   * 2. البحث والتصفية في بيانات المحاصيل
   * 3. إضافة محاصيل جديدة
   * 4. تعديل بيانات المحاصيل الموجودة
   * 5. حذف المحاصيل
   * 6. تبديل حالة المحاصيل (نشط/غير نشط)
   * 7. عرض تفاصيل المحاصيل
   * 8. التصفح بين الصفحات
   */

  import { ref, reactive, computed, onMounted, watch } from 'vue';
  import { useHarvestsStore } from '@/stores/harvests';
  import { useFarmsStore } from '@/stores/farms';
  import HarvestForm from './HarvestForm.vue';
  import HarvestDetails from './HarvestDetails.vue';
  import { Modal } from 'bootstrap';

  export default {
    name: 'HarvestList',

    components: {
      HarvestForm,
      HarvestDetails
    },

    setup() {
      // استخدام المتاجر
      const harvestsStore = useHarvestsStore();
      const farmsStore = useFarmsStore();

      // البيانات التفاعلية
      const harvests = ref([]);        // قائمة المحاصيل
      const farms = ref([]);           // قائمة المزارع
      const loading = ref(false);      // حالة التحميل
      const error = ref(null);         // رسائل الخطأ
      const success = ref(null);       // رسائل النجاح

      // بيانات البحث والتصفية
      const searchQuery = ref('');     // نص البحث
      const farmFilter = ref('');      // تصفية المزرعة
      const typeFilter = ref('');      // تصفية النوع
      const statusFilter = ref('');    // تصفية الحالة

      // بيانات التصفح
      const currentPage = ref(1);      // الصفحة الحالية
      const perPage = ref(10);         // عدد العناصر في الصفحة
      const totalPages = ref(1);       // إجمالي الصفحات

      // بيانات النوافذ المنبثقة
      const isEditing = ref(false);     // حالة التعديل
      const currentHarvest = ref(null); // المحصول الحالي للتعديل
      const selectedHarvest = ref(null); // المحصول المحدد للعرض

      /**
       * حساب الصفحات المرئية للتصفح
       */
      const visiblePages = computed(() => {
        const pages = [];
        const start = Math.max(1, currentPage.value - 2);
        const end = Math.min(totalPages.value, start + 4);

        for (let i = start; i <= end; i++) {
          pages.push(i);
        }

        return pages;
      });

      /**
       * جلب بيانات المحاصيل من الخادم
       *
       * هذه الدالة تقوم بـ:
       * 1. إعداد معاملات البحث والتصفية
       * 2. إرسال طلب جلب البيانات إلى الخادم
       * 3. تحديث قائمة المحاصيل
       * 4. معالجة الأخطاء
       */
      const fetchHarvests = async () => {
        loading.value = true;
        error.value = null;

        try {
          // إعداد معاملات البحث والتصفية
          const params = {
            page: currentPage.value,
            per_page: perPage.value
          };

          if (searchQuery.value) {
            params.search = searchQuery.value;
          }

          if (farmFilter.value) {
            params.farm_id = farmFilter.value;
          }

          if (typeFilter.value) {
            params.type = typeFilter.value;
          }

          if (statusFilter.value) {
            params.is_active = statusFilter.value === 'active' ? 1 : 0;
          }

          // جلب البيانات من الخادم
          const response = await harvestsStore.fetchHarvests(params);

          // تحديث البيانات
          harvests.value = response.data || [];
          totalPages.value = Math.ceil((response.total || 0) / perPage.value);

        } catch (err) {
          error.value = harvestsStore.getError || 'حدث خطأ أثناء جلب بيانات المحاصيل';
          console.error('Error fetching harvests:', err);
        } finally {
          loading.value = false;
        }
      };

      /**
       * جلب بيانات المزارع
       */
      const fetchFarms = async () => {
        try {
          const response = await farmsStore.fetchFarms();
          farms.value = response.data || [];
        } catch (err) {
          console.error('Error fetching farms:', err);
        }
      };

      /**
       * البحث في المحاصيل
       */
      const searchHarvests = () => {
        currentPage.value = 1; // العودة للصفحة الأولى
        fetchHarvests();
      };

      /**
       * تصفية المحاصيل
       */
      const filterHarvests = () => {
        currentPage.value = 1; // العودة للصفحة الأولى
        fetchHarvests();
      };

      /**
       * الانتقال إلى صفحة محددة
       *
       * @param {number} page - رقم الصفحة المراد الانتقال إليها
       */
      const goToPage = (page) => {
        if (page >= 1 && page <= totalPages.value) {
          currentPage.value = page;
          fetchHarvests();
        }
      };

      /**
       * عرض نموذج إضافة محصول جديد
       */
      const showCreateForm = () => {
        isEditing.value = false;
        currentHarvest.value = null;
        const modal = new Modal(document.getElementById('harvestModal'));
        modal.show();
      };

      /**
       * عرض نموذج تعديل محصول موجود
       *
       * @param {Object} harvest - بيانات المحصول المراد تعديله
       */
      const editHarvest = (harvest) => {
        isEditing.value = true;
        currentHarvest.value = { ...harvest };
        const modal = new Modal(document.getElementById('harvestModal'));
        modal.show();
      };

      /**
       * عرض تفاصيل محصول محدد
       *
       * @param {Object} harvest - بيانات المحصول المراد عرض تفاصيله
       */
      const viewHarvest = async (harvest) => {
        try {
          // جلب تفاصيل المحصول من الخادم
          const harvestDetails = await harvestsStore.fetchHarvest(harvest.id);
          selectedHarvest.value = harvestDetails;
          const modal = new Modal(document.getElementById('harvestDetailsModal'));
          modal.show();
        } catch (err) {
          error.value = 'حدث خطأ أثناء جلب تفاصيل المحصول';
          console.error('Error fetching harvest details:', err);
        }
      };

      /**
       * تبديل حالة المحصول (نشط/غير نشط)
       *
       * @param {Object} harvest - بيانات المحصول المراد تبديل حالته
       */
      const toggleHarvestStatus = async (harvest) => {
        if (!confirm(`هل أنت متأكد من ${harvest.is_active ? 'إلغاء تفعيل' : 'تفعيل'} هذا المحصول؟`)) {
          return;
        }

        try {
          await harvestsStore.toggleHarvestStatus(harvest.id);
          success.value = `تم ${harvest.is_active ? 'إلغاء تفعيل' : 'تفعيل'} المحصول بنجاح`;

          // إخفاء رسالة النجاح بعد 3 ثوان
          setTimeout(() => {
            success.value = null;
          }, 3000);

          // إعادة جلب البيانات
          fetchHarvests();

        } catch (err) {
          error.value = harvestsStore.getError || 'حدث خطأ أثناء تبديل حالة المحصول';
          console.error('Error toggling harvest status:', err);
        }
      };

      /**
       * حذف محصول محدد
       *
       * @param {Object} harvest - بيانات المحصول المراد حذفه
       */
      const deleteHarvest = async (harvest) => {
        if (!confirm(`هل أنت متأكد من حذف المحصول "${harvest.name}"؟\n\nهذا الإجراء لا يمكن التراجع عنه.`)) {
          return;
        }

        try {
          await harvestsStore.deleteHarvest(harvest.id);
          success.value = 'تم حذف المحصول بنجاح';

          // إخفاء رسالة النجاح بعد 3 ثوان
          setTimeout(() => {
            success.value = null;
          }, 3000);

          // إعادة جلب البيانات
          fetchHarvests();

        } catch (err) {
          error.value = harvestsStore.getError || 'حدث خطأ أثناء حذف المحصول';
          console.error('Error deleting harvest:', err);
        }
      };

      /**
       * معالجة حدث حفظ المحصول بنجاح
       */
      const onHarvestSaved = () => {
        const modal = Modal.getInstance(document.getElementById('harvestModal'));
        modal.hide();
        success.value = isEditing.value ? 'تم تحديث بيانات المحصول بنجاح' : 'تم إضافة المحصول بنجاح';

        // إخفاء رسالة النجاح بعد 3 ثوان
        setTimeout(() => {
          success.value = null;
        }, 3000);

        // إعادة جلب البيانات
        fetchHarvests();
      };

      /**
       * معالجة حدث خطأ في حفظ المحصول
       *
       * @param {string} errorMessage - رسالة الخطأ
       */
      const onHarvestError = (errorMessage) => {
        error.value = errorMessage;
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
          day: 'numeric'
        });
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

      // مراقبة تغيير الصفحة الحالية
      watch(currentPage, () => {
        fetchHarvests();
      });

      // جلب البيانات عند تحميل المكون
      onMounted(() => {
        fetchHarvests();
        fetchFarms();
      });

      // إرجاع جميع المتغيرات والدوال المطلوبة في القالب
      return {
        harvests,
        farms,
        loading,
        error,
        success,
        searchQuery,
        farmFilter,
        typeFilter,
        statusFilter,
        currentPage,
        perPage,
        totalPages,
        visiblePages,
        isEditing,
        currentHarvest,
        selectedHarvest,
        fetchHarvests,
        searchHarvests,
        filterHarvests,
        goToPage,
        showCreateForm,
        editHarvest,
        viewHarvest,
        toggleHarvestStatus,
        deleteHarvest,
        onHarvestSaved,
        onHarvestError,
        formatDate,
        getTypeClass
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

  /* فلترات البحث */
  .filters-container {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    margin-bottom: 25px;
    gap: 20px;
  }

  .search-section {
    flex: 1;
  }

  .search-box {
    position: relative;
    display: flex;
    align-items: center;
  }

  .search-input {
    width: 100%;
    padding: 12px 45px 12px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 10px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
  }

  .search-input:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
  }

  .search-btn {
    position: absolute;
    right: 10px;
    background: #4caf50;
    color: white;
    border: none;
    border-radius: 6px;
    width: 32px;
    height: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
  }

  .search-btn:hover {
    background: #388e3c;
  }

  .filter-section {
    display: flex;
    gap: 15px;
  }

  .filter-group {
    display: flex;
    flex-direction: column;
    gap: 5px;
  }

  .filter-label {
    font-size: 0.85rem;
    color: #616161;
    font-weight: 500;
  }

  .filter-select {
    padding: 10px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    background: white;
    font-size: 0.9rem;
    min-width: 150px;
    transition: all 0.3s ease;
  }

  .filter-select:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
  }

  /* تحميل وخطأ ونجاح */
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
    padding: 30px;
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

  /* جدول زراعي */
  .table-container {
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  }

  .agricultural-table {
    width: 100%;
    border-collapse: collapse;
  }

  .agricultural-table thead th {
    background: linear-gradient(135deg, #388e3c 0%, #4caf50 100%);
    color: white;
    padding: 16px 20px;
    text-align: right;
    font-weight: 600;
    font-size: 0.95rem;
    border: none;
  }

  .agricultural-table tbody tr {
    border-bottom: 1px solid #f0f0f0;
    transition: all 0.3s ease;
  }

  .agricultural-table tbody tr:hover {
    background-color: #f9fbe7;
  }

  .agricultural-table tbody td {
    padding: 16px 20px;
    vertical-align: middle;
  }

  .index-cell {
    font-weight: 600;
    color: #616161;
    width: 50px;
  }

  /* خلية المحصول */
  .harvest-cell {
    width: 220px;
  }

  .harvest-info {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .harvest-icon {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: linear-gradient(135deg, #81c784 0%, #aed581 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 18px;
  }

  .harvest-details {
    display: flex;
    flex-direction: column;
  }

  .harvest-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .harvest-description {
    font-size: 0.8rem;
    color: #757575;
  }

  /* خلية المزرعة */
  .farm-cell {
    width: 180px;
  }

  .farm-info {
    display: flex;
    flex-direction: column;
    gap: 4px;
  }

  .farm-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.9rem;
  }

  .farmer-name {
    font-size: 0.8rem;
    color: #757575;
  }

  /* خلية النوع */
  .type-cell {
    width: 120px;
  }

  .type-container {
    display: flex;
    justify-content: center;
  }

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

  /* خلية الكمية */
  .quantity-cell {
    width: 120px;
  }

  .quantity-info {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 4px;
  }

  .quantity {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .unit {
    font-size: 0.8rem;
    color: #757575;
  }

  /* خلية التاريخ */
  .date-cell {
    width: 150px;
  }

  .date-info {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    font-size: 0.9rem;
    color: #424242;
  }

  .date-info i {
    color: #4caf50;
    width: 16px;
  }

  /* خلية الحالة */
  .status-cell {
    width: 120px;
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
    background: #e0e0e0;
  }

  .status-dot.active {
    background: #4caf50;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.3);
  }

  .status-text {
    font-size: 0.9rem;
    color: #616161;
  }

  /* خلية العمليات */
  .actions-cell {
    width: 200px;
  }

  .actions-menu {
    display: flex;
    gap: 8px;
    justify-content: center;
  }

  .action-btn {
    width: 36px;
    height: 36px;
    border-radius: 8px;
    border: none;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    font-size: 14px;
  }

  .action-btn::after {
    content: attr(title);
    position: absolute;
    bottom: -30px;
    left: 50%;
    transform: translateX(-50%);
    background: #333;
    color: white;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 0.75rem;
    white-space: nowrap;
    opacity: 0;
    pointer-events: none;
    transition: opacity 0.3s ease;
  }

  .action-btn:hover::after {
    opacity: 1;
  }

  .view-btn {
    background: #e3f2fd;
    color: #1565c0;
  }

  .view-btn:hover {
    background: #bbdefb;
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

  .toggle-btn {
    background: #e0e0e0;
    color: #616161;
  }

  .toggle-btn.active {
    background: #ffebee;
    color: #d32f2f;
  }

  .toggle-btn:hover {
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

  /* التصفح */
  .pagination-container {
    padding: 20px;
    display: flex;
    justify-content: center;
  }

  .pagination {
    margin: 0;
  }

  .page-item .page-link {
    color: #2e7d32;
    border-color: #e1e5e9;
    padding: 8px 12px;
  }

  .page-item.active .page-link {
    background-color: #2e7d32;
    border-color: #2e7d32;
  }

  .page-item .page-link:hover {
    color: #1b5e20;
    background-color: #f8f9fa;
    border-color: #e1e5e9;
  }

  /* عدم وجود بيانات */
  .no-data-container {
    text-align: center;
    padding: 60px 20px;
    background-color: white;
    border-radius: 12px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  }

  .no-data-icon {
    font-size: 64px;
    color: #ccc;
    margin-bottom: 20px;
  }

  .no-data-container h3 {
    color: #666;
    margin-bottom: 10px;
  }

  .no-data-container p {
    color: #999;
    margin-bottom: 20px;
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
    overflow: hidden;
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

  /* تأثيرات حركية */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .agricultural-card {
    animation: fadeIn 0.6s ease-out;
  }

  .agricultural-table tbody tr {
    animation: fadeIn 0.5s ease-out;
  }

  /* تصميم متجاوب */
  @media (max-width: 768px) {
    .filters-container {
      flex-direction: column;
      align-items: stretch;
    }

    .filter-section {
      flex-direction: column;
    }

    .agricultural-table {
      font-size: 0.85rem;
    }

    .agricultural-table thead th,
    .agricultural-table tbody td {
      padding: 12px 15px;
    }

    .actions-menu {
      flex-wrap: wrap;
    }
  }
  </style>

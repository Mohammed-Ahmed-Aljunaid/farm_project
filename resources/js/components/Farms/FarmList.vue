<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-tractor agricultural-icon"></i>
            <h3 class="card-title">قائمة المزارع</h3>
          </div>
          <button class="agricultural-btn primary-btn" @click="showCreateForm">
            <i class="fas fa-plus"></i> إضافة مزرعة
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
                @keyup.enter="searchFarms"
                placeholder="بحث عن مزرعة..."
              >
              <button class="search-btn" @click="searchFarms">
                <i class="fas fa-search"></i>
              </button>
            </div>
          </div>

          <div class="filter-section">
            <div class="filter-group">
              <label class="filter-label">المزارع</label>
              <select class="filter-select" v-model="farmerFilter" @change="filterFarms">
                <option value="">جميع المزارعين</option>
                <option v-for="farmer in farmers" :key="farmer.id" :value="farmer.id">{{ farmer.user.name }}</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">الحالة</label>
              <select class="filter-select" v-model="statusFilter" @change="filterFarms">
                <option value="">جميع الحالات</option>
                <option value="active">نشطة</option>
                <option value="inactive">غير نشطة</option>
              </select>
            </div>
          </div>
        </div>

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

        <div v-else class="table-container">
          <table class="agricultural-table">
            <thead>
              <tr>
                <th>الرقم</th>
                <th>اسم المزرعة</th>
                <th>المزارع</th>
                <th>المحصول</th>
                <th>المساحة</th>
                <th>الموقع</th>
                <th>الحالة</th>
                <th>العمليات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(farm, index) in farms" :key="farm.id">
                <td class="index-cell">{{ index + 1 }}</td>
                <td class="farm-name-cell">
                  <div class="farm-name-info">
                    <div class="farm-name">{{ farm.name || 'مزرعة بدون اسم' }}</div>
                    <div class="farm-meta">أنشئت بواسطة: {{ farm.createdByUser.name }}</div>
                  </div>
                </td>
                <td class="farmer-cell">
                  <div class="farmer-info">
                    <div class="farmer-avatar">
                      <i class="fas fa-user"></i>
                    </div>
                    <div class="farmer-name">{{ farm.farmer.user.name }}</div>
                  </div>
                </td>
                <td class="crop-cell">
                  <div class="crop-info">
                    <div class="crop-icon">
                      <i class="fas fa-seedling"></i>
                    </div>
                    <span class="crop-name">{{ farm.crop }}</span>
                  </div>
                </td>
                <td class="area-cell">
                  <div class="area-info">
                    <span class="area-value">{{ farm.area }}</span>
                    <span class="area-unit">هكتار</span>
                  </div>
                </td>
                <td class="location-cell">
                  <div class="location-info">
                    <i class="fas fa-map-marker-alt location-icon"></i>
                    <span>{{ farm.location }}</span>
                  </div>
                </td>
                <td class="status-cell">
                  <div class="status-indicator">
                    <div class="status-dot" :class="{ active: farm.status === 'active' }"></div>
                    <span class="status-text">{{ farm.status_label }}</span>
                  </div>
                </td>
                <td class="actions-cell">
                  <div class="actions-menu">
                    <button class="action-btn view-btn" @click="showFarm(farm)" title="عرض التفاصيل">
                      <i class="fas fa-eye"></i>
                    </button>
                    <button class="action-btn edit-btn" @click="editFarm(farm)" title="تعديل">
                      <i class="fas fa-edit"></i>
                    </button>
                    <button
                      class="action-btn toggle-btn"
                      :class="{ active: farm.status === 'active' }"
                      @click="toggleFarmStatus(farm)"
                      :title="farm.status === 'active' ? 'تعطيل المزرعة' : 'تفعيل المزرعة'"
                    >
                      <i :class="farm.status === 'active' ? 'fas fa-ban' : 'fas fa-check'"></i>
                    </button>
                    <button class="action-btn delete-btn" @click="deleteFarm(farm)" title="حذف">
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Farm Form Modal -->
      <div v-if="showModal" class="modal-overlay" @click="closeModal">
        <div class="modal-content" @click.stop>
          <div class="modal-header agricultural-modal-header">
            <div class="modal-title-container">
              <i class="fas fa-tractor modal-icon"></i>
              <h5 class="modal-title">
                {{ isEditing ? 'تعديل بيانات المزرعة' : 'إضافة مزرعة جديدة' }}
              </h5>
            </div>
            <button class="close-btn" @click="closeModal">
              <i class="fas fa-times"></i>
            </button>
          </div>
          <div class="modal-body agricultural-modal-body">
            <form @submit.prevent="saveFarm">
              <div class="form-grid">
                <div class="form-group">
                  <label for="name">اسم المزرعة</label>
                  <div class="input-container">
                    <i class="fas fa-tag input-icon"></i>
                    <input type="text" class="form-input" id="name" v-model="currentFarm.name" placeholder="اختياري">
                  </div>
                </div>

                <div class="form-group">
                  <label for="farmer_id">المزارع</label>
                  <div class="input-container">
                    <i class="fas fa-user input-icon"></i>
                    <select class="form-input" id="farmer_id" v-model="currentFarm.farmer_id" required>
                      <option value="">اختر مزارع</option>
                      <option v-for="farmer in farmers" :key="farmer.id" :value="farmer.id">{{ farmer.user.name }}</option>
                    </select>
                  </div>
                </div>

                <div class="form-group">
                  <label for="crop">المحصول</label>
                  <div class="input-container">
                    <i class="fas fa-seedling input-icon"></i>
                    <input type="text" class="form-input" id="crop" v-model="currentFarm.crop" required>
                  </div>
                </div>

                <div class="form-group">
                  <label for="location">الموقع</label>
                  <div class="input-container">
                    <i class="fas fa-map-marker-alt input-icon"></i>
                    <input type="text" class="form-input" id="location" v-model="currentFarm.location" required>
                  </div>
                </div>

                <div class="form-group">
                  <label for="area">المساحة (هكتار)</label>
                  <div class="input-container">
                    <i class="fas fa-ruler-combined input-icon"></i>
                    <input type="number" step="0.01" class="form-input" id="area" v-model="currentFarm.area" required>
                  </div>
                </div>

                <div class="form-group">
                  <label for="soil_type">نوع التربة</label>
                  <div class="input-container">
                    <i class="fas fa-mountain input-icon"></i>
                    <input type="text" class="form-input" id="soil_type" v-model="currentFarm.soil_type" placeholder="اختياري">
                  </div>
                </div>

                <div class="form-group">
                  <label for="water_source">مصدر المياه</label>
                  <div class="input-container">
                    <i class="fas fa-tint input-icon"></i>
                    <input type="text" class="form-input" id="water_source" v-model="currentFarm.water_source" placeholder="اختياري">
                  </div>
                </div>

                <div class="form-group">
                  <label for="status">الحالة</label>
                  <div class="input-container">
                    <i class="fas fa-toggle-on input-icon"></i>
                    <select class="form-input" id="status" v-model="currentFarm.status">
                      <option value="active">نشطة</option>
                      <option value="inactive">غير نشطة</option>
                    </select>
                  </div>
                </div>

                <div class="form-group full-width">
                  <label for="crops_grown">المحاصيل المزروعة سابقاً</label>
                  <div class="input-container">
                    <i class="fas fa-leaf input-icon"></i>
                    <textarea class="form-input" id="crops_grown" v-model="currentFarm.crops_grown" rows="2" placeholder="اختياري"></textarea>
                  </div>
                </div>
              </div>

              <div class="modal-footer">
                <button type="button" class="agricultural-btn secondary-btn" @click="closeModal">إلغاء</button>
                <button type="submit" class="agricultural-btn primary-btn" :disabled="saving">
                  <i class="fas fa-save" v-if="!saving"></i>
                  <i class="fas fa-spinner fa-spin" v-else></i>
                  {{ saving ? 'جاري الحفظ...' : 'حفظ البيانات' }}
                </button>
              </div>
            </form>
          </div>
        </div>
      </div>

      <!-- Farm Details Modal -->
      <div v-if="showDetailsModal" class="modal-overlay" @click="closeDetailsModal">
        <div class="modal-content modal-lg" @click.stop>
          <div class="modal-header agricultural-modal-header">
            <div class="modal-title-container">
              <i class="fas fa-info-circle modal-icon"></i>
              <h5 class="modal-title">تفاصيل المزرعة</h5>
            </div>
            <button class="close-btn" @click="closeDetailsModal">
              <i class="fas fa-times"></i>
            </button>
          </div>
          <div class="modal-body agricultural-modal-body">
            <div v-if="selectedFarm" class="farm-details">
              <div class="details-grid">
                <div class="detail-item">
                  <div class="detail-label">اسم المزرعة</div>
                  <div class="detail-value">{{ selectedFarm.name || 'مزرعة بدون اسم' }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">المزارع</div>
                  <div class="detail-value">{{ selectedFarm.farmer.user.name }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">المحصول</div>
                  <div class="detail-value">{{ selectedFarm.crop }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">المساحة</div>
                  <div class="detail-value">{{ selectedFarm.area_with_unit }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">الموقع</div>
                  <div class="detail-value">{{ selectedFarm.location }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">نوع التربة</div>
                  <div class="detail-value">{{ selectedFarm.soil_type || 'غير محدد' }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">مصدر المياه</div>
                  <div class="detail-value">{{ selectedFarm.water_source || 'غير محدد' }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">الحالة</div>
                  <div class="detail-value">
                    <span :class="['status-badge', selectedFarm.status === 'active' ? 'active' : 'inactive']">
                      {{ selectedFarm.status_label }}
                    </span>
                  </div>
                </div>
                <div class="detail-item full-width">
                  <div class="detail-label">المحاصيل المزروعة سابقاً</div>
                  <div class="detail-value">{{ selectedFarm.crops_grown || 'لا توجد بيانات' }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">أنشئت بواسطة</div>
                  <div class="detail-value">{{ selectedFarm.createdByUser.name }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">تاريخ الإنشاء</div>
                  <div class="detail-value">{{ formatDate(selectedFarm.created_at) }}</div>
                </div>
              </div>

              <div class="related-data">
                <div class="related-section">
                  <h6 class="related-title">الحصادات</h6>
                  <div v-if="selectedFarm.harvests && selectedFarm.harvests.length > 0" class="related-list">
                    <div v-for="harvest in selectedFarm.harvests" :key="harvest.id" class="related-item">
                      <div class="related-item-info">
                        <div class="related-item-name">{{ harvest.crop_type }}</div>
                        <div class="related-item-meta">{{ harvest.quantity }} طن - {{ formatDate(harvest.harvest_date) }}</div>
                      </div>
                    </div>
                  </div>
                  <div v-else class="no-data">لا توجد حصادات مسجلة</div>
                </div>

                <div class="related-section">
                  <h6 class="related-title">طلبات التقييم</h6>
                  <div v-if="selectedFarm.evalRequests && selectedFarm.evalRequests.length > 0" class="related-list">
                    <div v-for="request in selectedFarm.evalRequests" :key="request.id" class="related-item">
                      <div class="related-item-info">
                        <div class="related-item-name">طلب تقييم</div>
                        <div class="related-item-meta">{{ formatDate(request.created_at) }}</div>
                      </div>
                    </div>
                  </div>
                  <div v-else class="no-data">لا توجد طلبات تقييم</div>
                </div>
              </div>
            </div>

            <div class="modal-footer">
              <button type="button" class="agricultural-btn secondary-btn" @click="closeDetailsModal">إغلاق</button>
            </div>
          </div>
        </div>
      </div>

      <!-- Success Message -->
      <div v-if="successMessage" class="success-toast">
        <i class="fas fa-check-circle"></i>
        <span>{{ successMessage }}</span>
      </div>
    </div>
  </template>

  <script>
  import { useFarmsStore } from '@/stores/farms';
  import { useFarmersStore } from '@/stores/farmers';
  import { ref, reactive, onMounted } from 'vue';

  export default {
    name: 'FarmList',
    setup() {
      const farmsStore = useFarmsStore();
      const farmersStore = useFarmersStore();
      const farms = ref([]);
      const farmers = ref([]);
      const loading = ref(false);
      const saving = ref(false);
      const error = ref(null);
      const successMessage = ref(null);
      const searchQuery = ref('');
      const farmerFilter = ref('');
      const statusFilter = ref('');
      const isEditing = ref(false);
      const selectedFarm = ref(null);
      const showModal = ref(false);
      const showDetailsModal = ref(false);
      const currentFarm = reactive({
        id: null,
        farmer_id: null,
        name: '',
        crop: '',
        location: '',
        area: null,
        soil_type: '',
        water_source: '',
        crops_grown: '',
        status: 'active',
      });

      const fetchFarms = async () => {
        loading.value = true;
        error.value = null;

        try {
          const params = {};
          if (searchQuery.value) params.search = searchQuery.value;
          if (farmerFilter.value) params.farmer_id = farmerFilter.value;
          if (statusFilter.value) params.status = statusFilter.value;

          const response = await farmsStore.fetchFarms(params);
          farms.value = response.data;
        } catch (err) {
          error.value = farmsStore.getError;
        } finally {
          loading.value = false;
        }
      };

      const fetchFarmers = async () => {
        try {
          const response = await farmersStore.fetchFarmers();
          farmers.value = response.data;
        } catch (err) {
          console.error('Failed to fetch farmers:', err);
        }
      };

      const searchFarms = () => {
        fetchFarms();
      };

      const filterFarms = () => {
        fetchFarms();
      };

      const showCreateForm = () => {
        isEditing.value = false;
        Object.assign(currentFarm, {
          id: null,
          farmer_id: null,
          name: '',
          crop: '',
          location: '',
          area: null,
          soil_type: '',
          water_source: '',
          crops_grown: '',
          status: 'active',
        });
        showModal.value = true;
      };

      const editFarm = (farm) => {
        isEditing.value = true;
        Object.assign(currentFarm, farm);
        showModal.value = true;
      };

      const closeModal = () => {
        showModal.value = false;
      };

      const showFarm = async (farm) => {
        try {
          const response = await farmsStore.fetchFarm(farm.id);
          selectedFarm.value = response;
          showDetailsModal.value = true;
        } catch (err) {
          error.value = farmsStore.getError;
        }
      };

      const closeDetailsModal = () => {
        showDetailsModal.value = false;
      };

      const saveFarm = async () => {
        saving.value = true;
        error.value = null;

        try {
          if (isEditing.value) {
            await farmsStore.updateFarm(currentFarm.id, currentFarm);
            showSuccessMessage('تم تحديث المزرعة بنجاح');
          } else {
            await farmsStore.createFarm(currentFarm);
            showSuccessMessage('تم إنشاء المزرعة بنجاح');
          }

          closeModal();
          fetchFarms();
        } catch (err) {
          error.value = farmsStore.getError;
        } finally {
          saving.value = false;
        }
      };

      const toggleFarmStatus = async (farm) => {
        try {
          await farmsStore.toggleFarmStatus(farm.id);
          showSuccessMessage(`تم ${farm.status === 'active' ? 'تعطيل' : 'تفعيل'} المزرعة بنجاح`);
          fetchFarms();
        } catch (err) {
          error.value = farmsStore.getError;
        }
      };

      const deleteFarm = async (farm) => {
        if (confirm('هل أنت متأكد من حذف هذه المزرعة؟')) {
          try {
            await farmsStore.deleteFarm(farm.id);
            showSuccessMessage('تم حذف المزرعة بنجاح');
            fetchFarms();
          } catch (err) {
            error.value = farmsStore.getError;
          }
        }
      };

      const showSuccessMessage = (message) => {
        successMessage.value = message;
        setTimeout(() => {
          successMessage.value = null;
        }, 3000);
      };

      const formatDate = (dateString) => {
        const date = new Date(dateString);
        return date.toLocaleDateString('ar-SA', {
          year: 'numeric',
          month: 'long',
          day: 'numeric'
        });
      };

      onMounted(() => {
        fetchFarms();
        fetchFarmers();
      });

      return {
        farms,
        farmers,
        loading,
        saving,
        error,
        successMessage,
        searchQuery,
        farmerFilter,
        statusFilter,
        isEditing,
        selectedFarm,
        showModal,
        showDetailsModal,
        currentFarm,
        searchFarms,
        filterFarms,
        showCreateForm,
        showFarm,
        editFarm,
        closeModal,
        closeDetailsModal,
        saveFarm,
        toggleFarmStatus,
        deleteFarm,
        formatDate
      };
    },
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

  .primary-btn:disabled {
    opacity: 0.7;
    cursor: not-allowed;
    transform: none;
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

  /* رسالة النجاح */
  .success-toast {
    position: fixed;
    top: 20px;
    right: 20px;
    background: #4caf50;
    color: white;
    padding: 15px 20px;
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
    display: flex;
    align-items: center;
    gap: 10px;
    z-index: 9999;
    animation: slideIn 0.3s ease-out;
  }

  @keyframes slideIn {
    from {
      transform: translateX(100%);
      opacity: 0;
    }
    to {
      transform: translateX(0);
      opacity: 1;
    }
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

  /* خلية اسم المزرعة */
  .farm-name-cell {
    width: 200px;
  }

  .farm-name-info {
    display: flex;
    flex-direction: column;
  }

  .farm-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .farm-meta {
    font-size: 0.75rem;
    color: #757575;
    margin-top: 4px;
  }

  /* خلية المزارع */
  .farmer-cell {
    width: 180px;
  }

  .farmer-info {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .farmer-avatar {
    width: 36px;
    height: 36px;
    border-radius: 50%;
    background: linear-gradient(135deg, #81c784 0%, #aed581 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 16px;
  }

  .farmer-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  /* خلية المحصول */
  .crop-cell {
    width: 150px;
  }

  .crop-info {
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .crop-icon {
    width: 32px;
    height: 32px;
    border-radius: 50%;
    background: linear-gradient(135deg, #ffcc80 0%, #ffb74d 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 14px;
  }

  .crop-name {
    font-weight: 500;
    color: #424242;
  }

  /* خلية المساحة */
  .area-cell {
    width: 120px;
  }

  .area-info {
    display: flex;
    align-items: baseline;
    gap: 5px;
  }

  .area-value {
    font-weight: 600;
    color: #212121;
    font-size: 1rem;
  }

  .area-unit {
    font-size: 0.85rem;
    color: #757575;
  }

  /* خلية الموقع */
  .location-cell {
    width: 200px;
  }

  .location-info {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .location-icon {
    color: #4caf50;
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

  /* المودال */
  .modal-overlay {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(0, 0, 0, 0.5);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 1000;
  }

  .modal-content {
    background: white;
    border-radius: 16px;
    max-width: 600px;
    width: 90%;
    max-height: 90vh;
    overflow-y: auto;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
  }

  .modal-lg {
    max-width: 800px;
  }

  .modal-header {
    background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
    color: white;
    padding: 20px 25px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-radius: 16px 16px 0 0;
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

  .modal-title {
    font-weight: 700;
    font-size: 1.3rem;
    margin: 0;
  }

  .close-btn {
    background: none;
    border: none;
    color: white;
    font-size: 24px;
    cursor: pointer;
    padding: 5px;
    border-radius: 50%;
    transition: all 0.3s ease;
  }

  .close-btn:hover {
    background: rgba(255, 255, 255, 0.2);
  }

  .modal-body {
    padding: 25px;
  }

  .form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
  }

  .form-group.full-width {
    grid-column: span 2;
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

  .form-input,
  .form-input select,
  .form-input textarea {
    width: 100%;
    padding: 12px 15px 12px 40px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
    background: white;
  }

  .form-input:focus,
  .form-input select:focus,
  .form-input textarea:focus {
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

  /* تفاصيل المزرعة */
  .farm-details {
    display: flex;
    flex-direction: column;
    gap: 25px;
  }

  .details-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
  }

  .detail-item.full-width {
    grid-column: span 2;
  }

  .detail-label {
    font-weight: 600;
    color: #616161;
    font-size: 0.85rem;
    margin-bottom: 5px;
  }

  .detail-value {
    font-weight: 500;
    color: #212121;
    font-size: 0.95rem;
  }

  .status-badge {
    display: inline-block;
    padding: 4px 10px;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 500;
  }

  .status-badge.active {
    background: #e8f5e9;
    color: #2e7d32;
  }

  .status-badge.inactive {
    background: #ffebee;
    color: #c62828;
  }

  .related-data {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
  }

  .related-section {
    background: #f9fbe7;
    border-radius: 10px;
    padding: 15px;
  }

  .related-title {
    font-weight: 600;
    color: #33691e;
    margin-bottom: 10px;
    font-size: 1rem;
  }

  .related-list {
    display: flex;
    flex-direction: column;
    gap: 10px;
  }

  .related-item {
    background: white;
    border-radius: 8px;
    padding: 10px;
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
  }

  .related-item-info {
    display: flex;
    flex-direction: column;
  }

  .related-item-name {
    font-weight: 500;
    color: #212121;
  }

  .related-item-meta {
    font-size: 0.8rem;
    color: #757575;
    margin-top: 3px;
  }

  .no-data {
    text-align: center;
    color: #757575;
    font-style: italic;
    padding: 15px 0;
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

    .form-grid {
      grid-template-columns: 1fr;
    }

    .form-group.full-width {
      grid-column: span 1;
    }

    .details-grid {
      grid-template-columns: 1fr;
    }

    .detail-item.full-width {
      grid-column: span 1;
    }

    .related-data {
      grid-template-columns: 1fr;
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

    .modal-content {
      width: 95%;
      margin: 20px;
    }
  }
  </style>

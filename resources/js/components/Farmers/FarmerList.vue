<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-user-tie agricultural-icon"></i>
            <h3 class="card-title">قائمة المزارعين</h3>
          </div>
          <button class="agricultural-btn primary-btn" @click="showCreateForm">
            <i class="fas fa-plus"></i> إضافة مزارع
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
                @keyup.enter="searchFarmers"
                placeholder="بحث عن مزارع..."
              >
              <button class="search-btn" @click="searchFarmers">
                <i class="fas fa-search"></i>
              </button>
            </div>
          </div>

          <div class="filter-section">
            <div class="filter-group">
              <label class="filter-label">المدينة</label>
              <select class="filter-select" v-model="cityFilter" @change="filterFarmers">
                <option value="">كل المدن</option>
                <option value="صنعاء">صنعاء</option>
                <option value="تعز">تعز</option>
                <option value="صعدة">صعدة</option>
                <option value="إب">إب</option>
                <option value="عمران">عمران</option>
                <option value="ذمار">ذمار</option>
                <option value="عدن">عدن</option>
                <option value="الحديدة">الحديدة</option>
                <option value="المحويت">المحويت</option>
                <option value="الجوف">الجوف</option>
                <option value="أخرى">أخرى</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">الحالة</label>
              <select class="filter-select" v-model="statusFilter" @change="filterFarmers">
                <option value="">جميع الحالات</option>
                <option value="active">نشط</option>
                <option value="inactive">غير نشط</option>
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

        <div v-else-if="farmers.length === 0" class="no-data-container">
          <div class="no-data-icon">
            <i class="fas fa-user-slash"></i>
          </div>
          <h3>لا توجد مزارعين</h3>
          <p>لم يتم العثور على أي مزارعين مسجلين في النظام</p>
          <button class="agricultural-btn primary-btn" @click="showCreateForm">
            <i class="fas fa-plus"></i> إضافة أول مزارع
          </button>
        </div>

        <div v-else class="table-container">
          <table class="agricultural-table">
            <thead>
              <tr>
                <th>#</th>
                <th>المزارع</th>
                <th>الهاتف</th>
                <th>المدينة</th>
                <th>عدد المزارع</th>
                <th>الحالة</th>
                <th>العمليات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(farmer, index) in farmers" :key="farmer.id">
                <td class="index-cell">{{ (currentPage - 1) * perPage + index + 1 }}</td>
                <td class="farmer-cell">
                  <div class="farmer-info">
                    <div class="farmer-avatar">
                      <i class="fas fa-user"></i>
                    </div>
                    <div class="farmer-details">
                      <div class="farmer-name">{{ farmer.name }}</div>
                      <div class="farmer-email">{{ farmer.email }}</div>
                    </div>
                  </div>
                </td>
                <td class="contact-cell">
                  <div class="contact-info">
                    <i class="fas fa-phone"></i>
                    <span>{{ farmer.phone }}</span>
                  </div>
                </td>
                <td class="location-cell">
                  <div class="location-info">
                    <i class="fas fa-map-marker-alt location-icon"></i>
                    <span>{{ farmer.city }}</span>
                  </div>
                </td>
                <td class="farms-count-cell">
                  <span class="farms-count-badge">
                    {{ farmer.farms_count || 0 }} مزرعة
                  </span>
                </td>
                <td class="status-cell">
                  <div class="status-indicator">
                    <div class="status-dot" :class="{ active: farmer.is_active }"></div>
                    <span class="status-text">{{ farmer.is_active ? 'نشط' : 'غير نشط' }}</span>
                  </div>
                </td>
                <td class="actions-cell">
                  <div class="actions-menu">
                    <button class="action-btn view-btn" @click="viewFarmer(farmer)" title="عرض التفاصيل">
                      <i class="fas fa-eye"></i>
                    </button>
                    <button class="action-btn edit-btn" @click="editFarmer(farmer)" title="تعديل">
                      <i class="fas fa-edit"></i>
                    </button>
                    <button
                      class="action-btn toggle-btn"
                      :class="{ active: farmer.is_active }"
                      @click="toggleFarmerStatus(farmer)"
                      :title="farmer.is_active ? 'تعطيل الحساب' : 'تفعيل الحساب'"
                    >
                      <i :class="farmer.is_active ? 'fas fa-ban' : 'fas fa-check'"></i>
                    </button>
                    <button class="action-btn delete-btn" @click="deleteFarmer(farmer)" title="حذف">
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- التصفح -->
        <div class="pagination-container" v-if="totalPages > 1">
          <nav aria-label="تصفح المزارعين">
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

      <!-- Farmer Form Modal -->
      <div v-if="showModal" class="modal-overlay" @click="closeModal">
        <div class="modal-content modal-lg" @click.stop>
          <div class="modal-header agricultural-modal-header">
            <div class="modal-title-container">
              <i class="fas fa-user-tie modal-icon"></i>
              <h5 class="modal-title">
                {{ isEditing ? 'تعديل بيانات المزارع' : 'إضافة مزارع جديد' }}
              </h5>
            </div>
            <button class="close-btn" @click="closeModal">
              <i class="fas fa-times"></i>
            </button>
          </div>
          <div class="modal-body agricultural-modal-body">
            <form @submit.prevent="saveFarmer">
              <div class="form-grid">
                <div class="form-group">
                  <label for="name">الاسم الكامل</label>
                  <div class="input-container">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" class="form-input" id="name" v-model="currentFarmer.name" required>
                  </div>
                </div>

                <div class="form-group">
                  <label for="email">البريد الإلكتروني</label>
                  <div class="input-container">
                    <i class="fas fa-envelope input-icon"></i>
                    <input type="email" class="form-input" id="email" v-model="currentFarmer.email" required>
                  </div>
                </div>

                <div class="form-group" v-if="!isEditing">
                  <label for="password">كلمة المرور</label>
                  <div class="input-container">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" class="form-input" id="password" v-model="currentFarmer.password" required>
                  </div>
                </div>

                <div class="form-group" v-if="!isEditing">
                  <label for="password_confirmation">تأكيد كلمة المرور</label>
                  <div class="input-container">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" class="form-input" id="password_confirmation" v-model="currentFarmer.password_confirmation" required>
                  </div>
                </div>

                <div class="form-group">
                  <label for="phone">رقم الهاتف</label>
                  <div class="input-container">
                    <i class="fas fa-phone input-icon"></i>
                    <input type="text" class="form-input" id="phone" v-model="currentFarmer.phone" required>
                  </div>
                </div>

                <div class="form-group">
                  <label for="city">المدينة</label>
                  <div class="input-container">
                    <i class="fas fa-map-marker-alt input-icon"></i>
                    <select class="form-input" id="city" v-model="currentFarmer.city" required>
                      <option value="">اختر المدينة</option>
                      <option value="صنعاء">صنعاء</option>
                      <option value="تعز">تعز</option>
                      <option value="صعدة">صعدة</option>
                      <option value="إب">إب</option>
                      <option value="عمران">عمران</option>
                      <option value="ذمار">ذمار</option>
                      <option value="عدن">عدن</option>
                      <option value="الحديدة">الحديدة</option>
                      <option value="المحويت">المحويت</option>
                      <option value="الجوف">الجوف</option>
                      <option value="أخرى">أخرى</option>
                    </select>
                  </div>
                </div>

                <div class="form-group">
                  <label for="address">العنوان</label>
                  <div class="input-container">
                    <i class="fas fa-home input-icon"></i>
                    <input type="text" class="form-input" id="address" v-model="currentFarmer.address" required>
                  </div>
                </div>

                <div class="form-group">
                  <label for="national_id">الرقم الوطني</label>
                  <div class="input-container">
                    <i class="fas fa-id-card input-icon"></i>
                    <input type="text" class="form-input" id="national_id" v-model="currentFarmer.national_id">
                  </div>
                </div>

                <div class="form-group">
                  <label class="switch-label">
                    <span>حالة الحساب</span>
                    <div class="switch-container">
                      <label class="switch">
                        <input type="checkbox" v-model="currentFarmer.is_active">
                        <span class="slider round"></span>
                      </label>
                      <span class="switch-text">{{ currentFarmer.is_active ? 'نشط' : 'غير نشط' }}</span>
                    </div>
                  </label>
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

      <!-- Farmer Details Modal -->
      <div v-if="showDetailsModal" class="modal-overlay" @click="closeDetailsModal">
        <div class="modal-content modal-lg" @click.stop>
          <div class="modal-header agricultural-modal-header">
            <div class="modal-title-container">
              <i class="fas fa-info-circle modal-icon"></i>
              <h5 class="modal-title">تفاصيل المزارع</h5>
            </div>
            <button class="close-btn" @click="closeDetailsModal">
              <i class="fas fa-times"></i>
            </button>
          </div>
          <div class="modal-body agricultural-modal-body">
            <div v-if="selectedFarmer" class="farmer-details">
              <div class="details-grid">
                <div class="detail-item">
                  <div class="detail-label">الاسم</div>
                  <div class="detail-value">{{ selectedFarmer.name }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">البريد الإلكتروني</div>
                  <div class="detail-value">{{ selectedFarmer.email }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">الهاتف</div>
                  <div class="detail-value">{{ selectedFarmer.phone }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">المدينة</div>
                  <div class="detail-value">{{ selectedFarmer.city }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">العنوان</div>
                  <div class="detail-value">{{ selectedFarmer.address }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">الرقم الوطني</div>
                  <div class="detail-value">{{ selectedFarmer.national_id || 'غير محدد' }}</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">عدد المزارع</div>
                  <div class="detail-value">{{ selectedFarmer.farms_count || 0 }} مزرعة</div>
                </div>
                <div class="detail-item">
                  <div class="detail-label">الحالة</div>
                  <div class="detail-value">
                    <span :class="['status-badge', selectedFarmer.is_active ? 'active' : 'inactive']">
                      {{ selectedFarmer.is_active ? 'نشط' : 'غير نشط' }}
                    </span>
                  </div>
                </div>
                <div class="detail-item full-width">
                  <div class="detail-label">تاريخ التسجيل</div>
                  <div class="detail-value">{{ formatDate(selectedFarmer.created_at) }}</div>
                </div>
              </div>

              <div class="related-data">
                <div class="related-section">
                  <h6 class="related-title">مزارع المزارع</h6>
                  <div v-if="selectedFarmer.farms && selectedFarmer.farms.length > 0" class="related-list">
                    <div v-for="farm in selectedFarmer.farms" :key="farm.id" class="related-item">
                      <div class="related-item-info">
                        <div class="related-item-name">{{ farm.name || 'مزرعة بدون اسم' }}</div>
                        <div class="related-item-meta">{{ farm.crop }} - {{ farm.area }} هكتار</div>
                      </div>
                    </div>
                  </div>
                  <div v-else class="no-data">لا توجد مزارع مسجلة</div>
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
  import { useFarmersStore } from '@/stores/farmers';
  import { ref, reactive, computed, onMounted, watch } from 'vue';

  export default {
    name: 'FarmerList',
    setup() {
      const farmersStore = useFarmersStore();
      const farmers = ref([]);
      const loading = ref(false);
      const saving = ref(false);
      const error = ref(null);
      const successMessage = ref(null);
      const searchQuery = ref('');
      const cityFilter = ref('');
      const statusFilter = ref('');
      const currentPage = ref(1);
      const perPage = ref(10);
      const totalPages = ref(1);
      const isEditing = ref(false);
      const selectedFarmer = ref(null);
      const showModal = ref(false);
      const showDetailsModal = ref(false);
      const currentFarmer = reactive({
        id: null,
        name: '',
        email: '',
        password: '',
        password_confirmation: '',
        phone: '',
        city: '',
        address: '',
        national_id: '',
        is_active: true,
      });

      const visiblePages = computed(() => {
        const pages = [];
        const start = Math.max(1, currentPage.value - 2);
        const end = Math.min(totalPages.value, start + 4);

        for (let i = start; i <= end; i++) {
          pages.push(i);
        }

        return pages;
      });

      const fetchFarmers = async () => {
  loading.value = true;
  error.value = null;

  try {
    const params = {
      page: currentPage.value,
      per_page: perPage.value
    };

    if (searchQuery.value) {
      params.search = searchQuery.value;
    }

    if (cityFilter.value) {
      params.city = cityFilter.value;
    }

    if (statusFilter.value) {
      params.is_active = statusFilter.value === 'active' ? 1 : 0;
    }

    const response = await farmersStore.fetchFarmers(params);

    // التأكد من أن البيانات موجودة
    console.log('Farmers response:', response);

    farmers.value = response.data || [];
    totalPages.value = Math.ceil((response.total || 0) / perPage.value);
  } catch (err) {
    console.error('Error fetching farmers:', err);
    error.value = farmersStore.getError || 'حدث خطأ أثناء جلب بيانات المزارعين';
  } finally {
    loading.value = false;
  }
};
      const searchFarmers = () => {
        currentPage.value = 1;
        fetchFarmers();
      };

      const filterFarmers = () => {
        currentPage.value = 1;
        fetchFarmers();
      };

      const goToPage = (page) => {
        if (page >= 1 && page <= totalPages.value) {
          currentPage.value = page;
          fetchFarmers();
        }
      };

      const showCreateForm = () => {
        isEditing.value = false;
        Object.assign(currentFarmer, {
          id: null,
          name: '',
          email: '',
          password: '',
          password_confirmation: '',
          phone: '',
          city: '',
          address: '',
          national_id: '',
          is_active: true,
        });
        showModal.value = true;
      };

      const editFarmer = (farmer) => {
        isEditing.value = true;
        Object.assign(currentFarmer, farmer);
        showModal.value = true;
      };

      const closeModal = () => {
        showModal.value = false;
      };

      const viewFarmer = async (farmer) => {
        try {
          const response = await farmersStore.fetchFarmer(farmer.id);
          selectedFarmer.value = response;
          showDetailsModal.value = true;
        } catch (err) {
          error.value = farmersStore.getError;
        }
      };

      const closeDetailsModal = () => {
        showDetailsModal.value = false;
      };

      const saveFarmer = async () => {
        saving.value = true;
        error.value = null;

        try {
          if (isEditing.value) {
            await farmersStore.updateFarmer(currentFarmer.id, currentFarmer);
            showSuccessMessage('تم تحديث بيانات المزارع بنجاح');
          } else {
            await farmersStore.createFarmer(currentFarmer);
            showSuccessMessage('تم إنشاء المزارع بنجاح');
          }

          closeModal();
          fetchFarmers();
        } catch (err) {
          error.value = farmersStore.getError;
        } finally {
          saving.value = false;
        }
      };

      const toggleFarmerStatus = async (farmer) => {
        if (!confirm(`هل أنت متأكد من ${farmer.is_active ? 'تعطيل' : 'تفعيل'} هذا المزارع؟`)) {
          return;
        }

        try {
          await farmersStore.toggleFarmerStatus(farmer.id);
          showSuccessMessage(`تم ${farmer.is_active ? 'تعطيل' : 'تفعيل'} المزارع بنجاح`);
          fetchFarmers();
        } catch (err) {
          error.value = farmersStore.getError;
        }
      };

      const deleteFarmer = async (farmer) => {
        if (!confirm(`هل أنت متأكد من حذف هذا المزارع؟`)) {
          return;
        }

        try {
          await farmersStore.deleteFarmer(farmer.id);
          showSuccessMessage('تم حذف المزارع بنجاح');
          fetchFarmers();
        } catch (err) {
          error.value = farmersStore.getError;
        }
      };

      const showSuccessMessage = (message) => {
        successMessage.value = message;
        setTimeout(() => {
          successMessage.value = null;
        }, 3000);
      };

      const formatDate = (dateString) => {
        if (!dateString) return '-';

        const date = new Date(dateString);
        return date.toLocaleDateString('ar-SA', {
          year: 'numeric',
          month: 'long',
          day: 'numeric'
        });
      };

      watch(currentPage, () => {
        fetchFarmers();
      });

      onMounted(() => {
        fetchFarmers();
      });

      return {
        farmers,
        loading,
        saving,
        error,
        successMessage,
        searchQuery,
        cityFilter,
        statusFilter,
        currentPage,
        perPage,
        totalPages,
        visiblePages,
        isEditing,
        selectedFarmer,
        showModal,
        showDetailsModal,
        currentFarmer,
        fetchFarmers,
        searchFarmers,
        filterFarmers,
        goToPage,
        showCreateForm,
        viewFarmer,
        editFarmer,
        closeModal,
        closeDetailsModal,
        saveFarmer,
        toggleFarmerStatus,
        deleteFarmer,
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

  /* عدم وجود بيانات */
  .no-data-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
    background: white;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  }

  .no-data-icon {
    font-size: 64px;
    color: #ccc;
    margin-bottom: 20px;
  }

  .no-data-container h3 {
    color: #616161;
    margin-bottom: 10px;
  }

  .no-data-container p {
    color: #757575;
    margin-bottom: 20px;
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

  /* خلية المزارع */
  .farmer-cell {
    width: 220px;
  }

  .farmer-info {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .farmer-avatar {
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

  .farmer-details {
    display: flex;
    flex-direction: column;
  }

  .farmer-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .farmer-email {
    font-size: 0.8rem;
    color: #757575;
  }

  /* خلية الاتصال */
  .contact-cell {
    width: 180px;
  }

  .contact-info {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 0.9rem;
    color: #424242;
  }

  .contact-info i {
    color: #4caf50;
    width: 16px;
  }

  /* خلية الموقع */
  .location-cell {
    width: 150px;
  }

  .location-info {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .location-icon {
    color: #4caf50;
  }

  /* خلية عدد المزارع */
  .farms-count-cell {
    width: 120px;
  }

  .farms-count-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 500;
    background: #e3f2fd;
    color: #1565c0;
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
    display: flex;
    justify-content: center;
    margin-top: 25px;
  }

  .pagination {
    display: flex;
    padding-left: 0;
    list-style: none;
    border-radius: 8px;
  }

  .page-item .page-link {
    padding: 8px 12px;
    margin-left: -1px;
    line-height: 1.25;
    color: #4caf50;
    background-color: #fff;
    border: 1px solid #dee2e6;
  }

  .page-item:first-child .page-link {
    margin-left: 0;
    border-top-left-radius: 8px;
    border-bottom-left-radius: 8px;
  }

  .page-item:last-child .page-link {
    border-top-right-radius: 8px;
    border-bottom-right-radius: 8px;
  }

  .page-item.active .page-link {
    z-index: 1;
    color: #fff;
    background-color: #4caf50;
    border-color: #4caf50;
  }

  .page-item.disabled .page-link {
    color: #6c757d;
    pointer-events: none;
    background-color: #fff;
    border-color: #dee2e6;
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

  .switch-label {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-weight: 600;
    color: #424242;
    font-size: 0.9rem;
  }

  .switch-container {
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .switch {
    position: relative;
    display: inline-block;
    width: 50px;
    height: 24px;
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
    border-radius: 24px;
  }

  .slider:before {
    position: absolute;
    content: "";
    height: 16px;
    width: 16px;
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
    transform: translateX(26px);
  }

  .switch-text {
    font-weight: 500;
    color: #616161;
  }

  .modal-footer {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    padding-top: 20px;
    border-top: 1px solid #f0f0f0;
  }

  /* تفاصيل المزارع */
  .farmer-details {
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
    grid-template-columns: 1fr;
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

    .details-grid {
      grid-template-columns: 1fr;
    }

    .detail-item.full-width {
      grid-column: span 1;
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

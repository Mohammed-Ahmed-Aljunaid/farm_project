<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-truck agricultural-icon"></i>
            <h3 class="card-title">إدارة الخدمات اللوجستية</h3>
            <p class="card-subtitle">إدارة خدمات التعبئة والشحن والتنظيف للمنتجات الزراعية</p>
          </div>
          <button
            class="agricultural-btn primary-btn"
            @click="showCreateForm"
            :disabled="loading"
          >
            <i class="fas fa-plus"></i>
            إضافة خدمة جديدة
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
                @keyup.enter="searchServices"
                placeholder="البحث في الخدمات..."
              >
              <button class="search-btn" @click="searchServices" :disabled="loading">
                <i class="fas fa-search"></i>
              </button>
            </div>
          </div>

          <div class="filter-section">
            <div class="filter-group">
              <label class="filter-label">نوع الخدمة</label>
              <select class="filter-select" v-model="serviceTypeFilter" @change="filterServices">
                <option value="">جميع أنواع الخدمات</option>
                <option value="packaging">التعبئة</option>
                <option value="cleaning">التنظيف</option>
                <option value="shipping">الشحن</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">الحالة</label>
              <select class="filter-select" v-model="statusFilter" @change="filterServices">
                <option value="">جميع الحالات</option>
                <option value="pending">معلق</option>
                <option value="in_progress">قيد التنفيذ</option>
                <option value="completed">مكتمل</option>
                <option value="cancelled">ملغي</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">الموقع</label>
              <select class="filter-select" v-model="locationFilter" @change="filterServices">
                <option value="">جميع المواقع</option>
                <option value="صنعاء">صنعاء</option>
                <option value="تعز">تعز</option>
                <option value="عدن">عدن</option>
                <option value="الحديدة">الحديدة</option>
                <option value="إب">إب</option>
                <option value="ذمار">ذمار</option>
              </select>
            </div>
          </div>
        </div>

        <!-- رسائل التنبيه -->
        <div v-if="error" class="alert-container error">
          <i class="fas fa-exclamation-triangle alert-icon"></i>
          <span class="alert-text">{{ error }}</span>
        </div>

        <div v-if="success" class="alert-container success">
          <i class="fas fa-check-circle alert-icon"></i>
          <span class="alert-text">{{ success }}</span>
        </div>

        <!-- حالة التحميل -->
        <div v-if="loading" class="loading-container">
          <div class="spinner">
            <div class="spinner-circle"></div>
          </div>
          <p class="loading-text">جاري تحميل الخدمات اللوجستية...</p>
        </div>

        <!-- جدول الخدمات اللوجستية -->
        <div v-else-if="logisticsServices.length > 0" class="table-container">
          <table class="agricultural-table">
            <thead>
              <tr>
                <th>#</th>
                <th>نوع الخدمة</th>
                <th>الوصف</th>
                <th>العميل</th>
                <th>الموقع</th>
                <th>التكلفة</th>
                <th>التاريخ المجدول</th>
                <th>الحالة</th>
                <th>العمليات</th>
              </tr>
            </thead>
            <tbody>
              <tr
                v-for="(service, index) in logisticsServices"
                :key="service.id"
                class="service-row"
              >
                <td class="index-cell">{{ (currentPage - 1) * perPage + index + 1 }}</td>
                <td class="type-cell">
                  <div class="service-type-info">
                    <div class="service-icon" :class="getServiceTypeClass(service.service_type)">
                      <i :class="getServiceIcon(service.service_type)"></i>
                    </div>
                    <span class="service-type-label">{{ service.service_type_label }}</span>
                  </div>
                </td>
                <td class="description-cell">
                  <div class="description-text">
                    {{ truncateText(service.description, 50) }}
                  </div>
                </td>
                <td class="client-cell">
                  <div class="client-info">
                    <div class="client-name">{{ service.client?.name || 'غير محدد' }}</div>
                    <div class="client-email">{{ service.client?.email || '' }}</div>
                  </div>
                </td>
                <td class="location-cell">
                  <div class="location-info">
                    <i class="fas fa-map-marker-alt location-icon"></i>
                    <span class="location-text">{{ service.location }}</span>
                  </div>
                </td>
                <td class="cost-cell">
                  <div class="cost-info">
                    <span class="cost-amount">{{ formatCurrency(service.cost) }}</span>
                    <small class="cost-label">ريال يمني</small>
                  </div>
                </td>
                <td class="date-cell">
                  <div class="date-info">
                    <i class="fas fa-calendar-alt date-icon"></i>
                    <span class="date-text">{{ formatDate(service.scheduled_date) }}</span>
                  </div>
                </td>
                <td class="status-cell">
                  <div class="status-indicator">
                    <div class="status-dot" :class="getStatusClass(service.status)"></div>
                    <span class="status-text">{{ service.status_label }}</span>
                  </div>
                </td>
                <td class="actions-cell">
                  <div class="actions-menu">
                    <button
                      class="action-btn view-btn"
                      @click="viewService(service)"
                      title="عرض التفاصيل"
                    >
                      <i class="fas fa-eye"></i>
                    </button>

                    <button
                      class="action-btn edit-btn"
                      @click="editService(service)"
                      title="تعديل"
                      v-if="service.status !== 'completed' && service.status !== 'cancelled'"
                    >
                      <i class="fas fa-edit"></i>
                    </button>

                    <button
                      class="action-btn status-btn"
                      :class="getStatusButtonClass(service.status)"
                      @click="updateServiceStatus(service, getNextStatus(service.status))"
                      :title="getStatusButtonTitle(service.status)"
                      v-if="canUpdateStatus(service.status)"
                    >
                      <i :class="getStatusButtonIcon(service.status)"></i>
                    </button>

                    <button
                      class="action-btn delete-btn"
                      @click="deleteService(service)"
                      title="حذف"
                      v-if="service.status === 'cancelled'"
                    >
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>

          <!-- التصفح -->
          <div class="pagination-container" v-if="totalPages > 1">
            <div class="pagination">
              <button
                class="pagination-btn"
                @click="goToPage(currentPage - 1)"
                :disabled="currentPage === 1"
              >
                <i class="fas fa-chevron-right"></i>
              </button>

              <button
                v-for="page in visiblePages"
                :key="page"
                class="pagination-btn"
                :class="{ active: page === currentPage }"
                @click="goToPage(page)"
              >
                {{ page }}
              </button>

              <button
                class="pagination-btn"
                @click="goToPage(currentPage + 1)"
                :disabled="currentPage === totalPages"
              >
                <i class="fas fa-chevron-left"></i>
              </button>
            </div>
          </div>
        </div>

        <!-- رسالة عدم وجود بيانات -->
        <div v-else class="no-data-container">
          <div class="no-data-icon">
            <i class="fas fa-truck-loading"></i>
          </div>
          <h3 class="no-data-title">لا توجد خدمات لوجستية</h3>
          <p class="no-data-text">لم يتم العثور على أي خدمات لوجستية في النظام</p>
          <button class="agricultural-btn primary-btn" @click="showCreateForm">
            <i class="fas fa-plus"></i>
            إضافة أول خدمة
          </button>
        </div>
      </div>

      <!-- نافذة إضافة/تعديل الخدمة -->
      <div class="modal fade agricultural-modal" id="serviceModal" tabindex="-1" role="dialog" aria-labelledby="serviceModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
          <div class="modal-content">
            <div class="modal-header agricultural-modal-header">
              <div class="modal-title-container">
                <i class="fas fa-truck modal-icon"></i>
                <h5 class="modal-title" id="serviceModalLabel">
                  {{ isEditing ? 'تعديل الخدمة اللوجستية' : 'إضافة خدمة لوجستية جديدة' }}
                </h5>
              </div>
              <button type="button" class="close" data-dismiss="modal" aria-label="إغلاق">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body agricultural-modal-body">
              <LogisticsForm
                :service="currentService"
                :is-editing="isEditing"
                @saved="onServiceSaved"
                @error="onServiceError"
              />
            </div>
          </div>
        </div>
      </div>
    </div>
  </template>

  <script>
  import { ref, computed, onMounted, watch } from 'vue';
  import { useLogisticsStore } from '@/stores/logistics';
  import LogisticsForm from './LogisticsForm.vue';
  import { Modal } from 'bootstrap';

  export default {
    name: 'LogisticsList',
    components: {
      LogisticsForm
    },
    setup() {
      const logisticsStore = useLogisticsStore();

      const logisticsServices = ref([]);
      const loading = ref(false);
      const error = ref(null);
      const success = ref(null);

      const searchQuery = ref('');
      const serviceTypeFilter = ref('');
      const statusFilter = ref('');
      const locationFilter = ref('');

      const currentPage = ref(1);
      const perPage = ref(10);
      const totalPages = ref(1);

      const isEditing = ref(false);
      const currentService = ref(null);

      const visiblePages = computed(() => {
        const pages = [];
        const start = Math.max(1, currentPage.value - 2);
        const end = Math.min(totalPages.value, start + 4);

        for (let i = start; i <= end; i++) {
          pages.push(i);
        }
        return pages;
      });

      const fetchServices = async () => {
        loading.value = true;
        error.value = null;

        try {
          const params = {
            page: currentPage.value,
            per_page: perPage.value
          };

          if (searchQuery.value) params.search = searchQuery.value;
          if (serviceTypeFilter.value) params.service_type = serviceTypeFilter.value;
          if (statusFilter.value) params.status = statusFilter.value;
          if (locationFilter.value) params.location = locationFilter.value;

          const response = await logisticsStore.fetchLogisticsServices(params);
          logisticsServices.value = response.data || [];
          totalPages.value = Math.ceil((response.total || 0) / perPage.value);

        } catch (err) {
          error.value = logisticsStore.getError || 'حدث خطأ أثناء جلب الخدمات اللوجستية';
        } finally {
          loading.value = false;
        }
      };

      const searchServices = () => {
        currentPage.value = 1;
        fetchServices();
      };

      const filterServices = () => {
        currentPage.value = 1;
        fetchServices();
      };

      const goToPage = (page) => {
        if (page >= 1 && page <= totalPages.value) {
          currentPage.value = page;
          fetchServices();
        }
      };

      const showCreateForm = () => {
        isEditing.value = false;
        currentService.value = null;
        const modal = new Modal(document.getElementById('serviceModal'));
        modal.show();
      };

      const editService = (service) => {
        isEditing.value = true;
        currentService.value = { ...service };
        const modal = new Modal(document.getElementById('serviceModal'));
        modal.show();
      };

      const viewService = (service) => {
        alert(`تفاصيل الخدمة: ${service.description}`);
      };

      const getNextStatus = (currentStatus) => {
        const nextStatusMap = {
          'pending': 'in_progress',
          'in_progress': 'completed',
          'completed': null,
          'cancelled': null
        };
        return nextStatusMap[currentStatus];
      };

      const canUpdateStatus = (status) => {
        return status === 'pending' || status === 'in_progress';
      };

      const getStatusButtonTitle = (status) => {
        const titles = {
          'pending': 'بدء التنفيذ',
          'in_progress': 'إكمال',
          'completed': 'مكتمل',
          'cancelled': 'ملغي'
        };
        return titles[status] || 'تحديث الحالة';
      };

      const getStatusButtonIcon = (status) => {
        const icons = {
          'pending': 'fas fa-play',
          'in_progress': 'fas fa-check',
          'completed': 'fas fa-check-circle',
          'cancelled': 'fas fa-times-circle'
        };
        return icons[status] || 'fas fa-tasks';
      };

      const getStatusButtonClass = (status) => {
        const classes = {
          'pending': 'progress-btn',
          'in_progress': 'complete-btn',
          'completed': 'completed-btn',
          'cancelled': 'cancelled-btn'
        };
        return classes[status] || 'status-btn';
      };

      const updateServiceStatus = async (service, newStatus) => {
        const statusLabels = {
          'in_progress': 'بدء التنفيذ',
          'completed': 'إكمال',
          'cancelled': 'إلغاء'
        };

        if (!confirm(`هل أنت متأكد من ${statusLabels[newStatus]} هذه الخدمة؟`)) {
          return;
        }

        try {
          await logisticsStore.updateServiceStatus(service.id, newStatus);
          success.value = `تم ${statusLabels[newStatus]} الخدمة بنجاح`;
          setTimeout(() => { success.value = null; }, 3000);
          fetchServices();
        } catch (err) {
          error.value = logisticsStore.getError || 'حدث خطأ أثناء تحديث حالة الخدمة';
        }
      };

      const deleteService = async (service) => {
        if (!confirm(`هل أنت متأكد من حذف هذه الخدمة؟\n\nهذا الإجراء لا يمكن التراجع عنه.`)) {
          return;
        }

        try {
          await logisticsStore.deleteLogisticsService(service.id);
          success.value = 'تم حذف الخدمة بنجاح';
          setTimeout(() => { success.value = null; }, 3000);
          fetchServices();
        } catch (err) {
          error.value = logisticsStore.getError || 'حدث خطأ أثناء حذف الخدمة';
        }
      };

      const onServiceSaved = () => {
        const modal = Modal.getInstance(document.getElementById('serviceModal'));
        modal.hide();
        success.value = isEditing.value ? 'تم تحديث الخدمة بنجاح' : 'تم إضافة الخدمة بنجاح';
        setTimeout(() => { success.value = null; }, 3000);
        fetchServices();
      };

      const onServiceError = (errorMessage) => {
        error.value = errorMessage;
      };

      const getServiceIcon = (serviceType) => {
        const icons = {
          'packaging': 'fas fa-box',
          'cleaning': 'fas fa-broom',
          'shipping': 'fas fa-shipping-fast'
        };
        return icons[serviceType] || 'fas fa-cog';
      };

      const getServiceTypeClass = (serviceType) => {
        const classes = {
          'packaging': 'packaging-type',
          'cleaning': 'cleaning-type',
          'shipping': 'shipping-type'
        };
        return classes[serviceType] || 'default-type';
      };

      const getStatusClass = (status) => {
        const classes = {
          'pending': 'pending',
          'in_progress': 'in-progress',
          'completed': 'completed',
          'cancelled': 'cancelled'
        };
        return classes[status] || 'pending';
      };

      const formatCurrency = (amount) => {
        return new Intl.NumberFormat('ar-SA').format(amount);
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

      const truncateText = (text, maxLength) => {
        if (!text) return '-';
        if (text.length <= maxLength) return text;
        return text.substring(0, maxLength) + '...';
      };

      watch(currentPage, () => {
        fetchServices();
      });

      onMounted(() => {
        fetchServices();
      });

      return {
        logisticsServices,
        loading,
        error,
        success,
        searchQuery,
        serviceTypeFilter,
        statusFilter,
        locationFilter,
        currentPage,
        perPage,
        totalPages,
        visiblePages,
        isEditing,
        currentService,
        fetchServices,
        searchServices,
        filterServices,
        goToPage,
        showCreateForm,
        editService,
        viewService,
        updateServiceStatus,
        getNextStatus,
        canUpdateStatus,
        getStatusButtonTitle,
        getStatusButtonIcon,
        getStatusButtonClass,
        deleteService,
        onServiceSaved,
        onServiceError,
        getServiceIcon,
        getServiceTypeClass,
        getStatusClass,
        formatCurrency,
        formatDate,
        truncateText
      };
    }
  };
  </script>

  <style scoped>
  /* تصميم زراعي موحد - ألوان خضراء */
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
    flex-direction: column;
    gap: 5px;
  }

  .agricultural-icon {
    font-size: 28px;
    color: #c8e6c9;
    margin-bottom: 10px;
  }

  .card-title {
    color: white;
    font-weight: 700;
    font-size: 1.5rem;
    margin: 0;
  }

  .card-subtitle {
    color: #e3f2fd;
    font-size: 0.9rem;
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

  .primary-btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(76, 175, 80, 0.4);
  }

  .primary-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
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

  .search-btn:hover:not(:disabled) {
    background: #388e3c;
  }

  .search-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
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

  /* رسائل التنبيه */
  .alert-container {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 15px 20px;
    border-radius: 10px;
    margin-bottom: 20px;
    animation: fadeIn 0.5s ease-out;
  }

  .alert-container.error {
    background: #ffebee;
    border: 1px solid #ffcdd2;
  }

  .alert-container.success {
    background: #e8f5e9;
    border: 1px solid #c8e6c9;
  }

  .alert-icon {
    font-size: 18px;
    flex-shrink: 0;
  }

  .alert-container.error .alert-icon {
    color: #f44336;
  }

  .alert-container.success .alert-icon {
    color: #4caf50;
  }

  .alert-text {
    font-weight: 500;
  }

  .alert-container.error .alert-text {
    color: #d32f2f;
  }

  .alert-container.success .alert-text {
    color: #388e3c;
  }

  /* تحميل */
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
    background: linear-gradient(135deg, #2e7d32 0%, #4caf50 100%);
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
    text-align: center;
  }

  /* خلية نوع الخدمة */
  .type-cell {
    width: 120px;
  }

  .service-type-info {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 8px;
  }

  .service-icon {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 18px;
    color: white;
  }

  .packaging-type {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
  }

  .cleaning-type {
    background: linear-gradient(135deg, #00bcd4 0%, #80deea 100%);
  }

  .shipping-type {
    background: linear-gradient(135deg, #9c27b0 0%, #e1bee7 100%);
  }

  .default-type {
    background: linear-gradient(135deg, #9e9e9e 0%, #e0e0e0 100%);
  }

  .service-type-label {
    font-size: 0.85rem;
    font-weight: 600;
    color: #424242;
    text-align: center;
  }

  /* خلية الوصف */
  .description-cell {
    width: 200px;
  }

  .description-text {
    font-size: 0.9rem;
    color: #424242;
  }

  /* خلية العميل */
  .client-cell {
    width: 180px;
  }

  .client-info {
    display: flex;
    flex-direction: column;
  }

  .client-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .client-email {
    font-size: 0.8rem;
    color: #757575;
  }

  /* خلية الموقع */
  .location-cell {
    width: 120px;
  }

  .location-info {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .location-icon {
    color: #4caf50;
    font-size: 0.9rem;
  }

  .location-text {
    font-size: 0.9rem;
    color: #424242;
    font-weight: 500;
  }

  /* خلية التكلفة */
  .cost-cell {
    width: 120px;
  }

  .cost-info {
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  .cost-amount {
    font-weight: bold;
    color: #2e7d32;
    font-size: 16px;
  }

  .cost-label {
    color: #757575;
    font-size: 0.8rem;
  }

  /* خلية التاريخ */
  .date-cell {
    width: 150px;
  }

  .date-info {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .date-icon {
    color: #4caf50;
    font-size: 0.9rem;
  }

  .date-text {
    font-size: 0.9rem;
    color: #424242;
    font-weight: 500;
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
  }

  .status-dot.pending {
    background: #ff9800;
    box-shadow: 0 0 0 3px rgba(255, 152, 0, 0.3);
  }

  .status-dot.in-progress {
    background: #2196f3;
    box-shadow: 0 0 0 3px rgba(33, 150, 243, 0.3);
  }

  .status-dot.completed {
    background: #4caf50;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.3);
  }

  .status-dot.cancelled {
    background: #f44336;
    box-shadow: 0 0 0 3px rgba(244, 67, 54, 0.3);
  }

  .status-text {
    font-size: 0.9rem;
    color: #616161;
  }

  /* خلية العمليات */
  .actions-cell {
    width: 180px;
  }

  .actions-menu {
    display: flex;
    gap: 6px;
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

  .action-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
    transform: none !important;
  }

  .view-btn {
    background: #e3f2fd;
    color: #1565c0;
  }

  .view-btn:hover:not(:disabled) {
    background: #bbdefb;
    transform: translateY(-2px);
  }

  .edit-btn {
    background: #fff8e1;
    color: #ff8f00;
  }

  .edit-btn:hover:not(:disabled) {
    background: #ffecb3;
    transform: translateY(-2px);
  }

  .progress-btn {
    background: #fff3e0;
    color: #ff9800;
  }

  .progress-btn:hover:not(:disabled) {
    background: #ffe0b2;
    transform: translateY(-2px);
  }

  .complete-btn {
    background: #e8f5e9;
    color: #4caf50;
  }

  .complete-btn:hover:not(:disabled) {
    background: #c8e6c9;
    transform: translateY(-2px);
  }

  .completed-btn {
    background: #e8f5e9;
    color: #4caf50;
  }

  .cancelled-btn {
    background: #ffebee;
    color: #f44336;
  }

  .delete-btn {
    background: #ffebee;
    color: #d32f2f;
  }

  .delete-btn:hover:not(:disabled) {
    background: #ffcdd2;
    transform: translateY(-2px);
  }

  /* التصفح */
  .pagination-container {
    display: flex;
    justify-content: center;
    padding: 20px;
    border-top: 1px solid #f0f0f0;
  }

  .pagination {
    display: flex;
    gap: 6px;
    align-items: center;
  }

  .pagination-btn {
    min-width: 36px;
    height: 36px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    background: white;
    color: #616161;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .pagination-btn:hover:not(:disabled) {
    border-color: #4caf50;
    color: #4caf50;
  }

  .pagination-btn.active {
    background: #4caf50;
    border-color: #4caf50;
    color: white;
  }

  .pagination-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
  }

  /* رسالة عدم وجود بيانات */
  .no-data-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
  }

  .no-data-icon {
    font-size: 64px;
    color: #e0e0e0;
    margin-bottom: 20px;
  }

  .no-data-title {
    color: #616161;
    font-weight: 600;
    margin-bottom: 10px;
  }

  .no-data-text {
    color: #9e9e9e;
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
    .header-content {
      flex-direction: column;
      align-items: flex-start;
      gap: 15px;
    }

    .filters-container {
      flex-direction: column;
      align-items: stretch;
    }

    .filter-section {
      flex-direction: column;
    }

    .filter-select {
      min-width: 100%;
    }

    .agricultural-table {
      font-size: 0.85rem;
    }

    .agricultural-table thead th,
    .agricultural-table tbody td {
      padding: 12px 15px;
    }

    .type-cell,
    .description-cell,
    .client-cell,
    .location-cell,
    .cost-cell,
    .date-cell,
    .status-cell {
      width: auto;
    }

    .actions-menu {
      flex-wrap: wrap;
    }

    .action-btn {
      width: 32px;
      height: 32px;
    }
  }
  </style>

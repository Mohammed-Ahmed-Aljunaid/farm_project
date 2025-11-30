<template>
  <!-- مكون قائمة الخدمات اللوجستية -->
  <div class="logistics-container">
    <!-- رأس الصفحة -->
    <div class="page-header">
      <div class="header-content">
        <h1 class="page-title">
          <i class="fas fa-truck"></i>
          إدارة الخدمات اللوجستية
        </h1>
        <p class="page-description">
          إدارة خدمات التعبئة والشحن والتنظيف للمنتجات الزراعية
        </p>
      </div>
      <div class="header-actions">
        <button
          class="btn btn-primary"
          @click="showCreateForm"
          :disabled="loading"
        >
          <i class="fas fa-plus"></i>
          إضافة خدمة جديدة
        </button>
      </div>
    </div>

    <!-- أدوات البحث والتصفية -->
    <div class="filters-section">
      <div class="row">
        <!-- شريط البحث -->
        <div class="col-md-4">
          <div class="search-box">
            <div class="input-group">
              <div class="input-group-prepend">
                <span class="input-group-text">
                  <i class="fas fa-search"></i>
                </span>
              </div>
              <input
                type="text"
                class="form-control"
                v-model="searchQuery"
                @keyup.enter="searchServices"
                placeholder="البحث في الخدمات..."
              />
              <div class="input-group-append">
                <button
                  class="btn btn-outline-secondary"
                  @click="searchServices"
                  :disabled="loading"
                >
                  <i class="fas fa-search"></i>
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- تصفية حسب نوع الخدمة -->
        <div class="col-md-3">
          <select
            class="form-control"
            v-model="serviceTypeFilter"
            @change="filterServices"
          >
            <option value="">جميع أنواع الخدمات</option>
            <option value="packaging">التعبئة</option>
            <option value="cleaning">التنظيف</option>
            <option value="shipping">الشحن</option>
          </select>
        </div>

        <!-- تصفية حسب الحالة -->
        <div class="col-md-3">
          <select
            class="form-control"
            v-model="statusFilter"
            @change="filterServices"
          >
            <option value="">جميع الحالات</option>
            <option value="pending">معلق</option>
            <option value="in_progress">قيد التنفيذ</option>
            <option value="completed">مكتمل</option>
            <option value="cancelled">ملغي</option>
          </select>
        </div>

        <!-- تصفية حسب الموقع -->
        <div class="col-md-2">
          <select
            class="form-control"
            v-model="locationFilter"
            @change="filterServices"
          >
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
    <div v-if="error" class="alert alert-danger">
      <i class="fas fa-exclamation-triangle"></i>
      {{ error }}
    </div>

    <div v-if="success" class="alert alert-success">
      <i class="fas fa-check-circle"></i>
      {{ success }}
    </div>

    <!-- حالة التحميل -->
    <div v-if="loading" class="loading-container">
      <div class="spinner-border text-primary" role="status">
        <span class="sr-only">جاري التحميل...</span>
      </div>
      <p>جاري تحميل الخدمات اللوجستية...</p>
    </div>

    <!-- جدول الخدمات اللوجستية -->
    <div v-else-if="logisticsServices.length > 0" class="services-table-container">
      <div class="table-responsive">
        <table class="table table-hover services-table">
          <thead class="table-header">
            <tr>
              <th>#</th>
              <th>نوع الخدمة</th>
              <th>الوصف</th>
              <th>العميل</th>
              <th>الموقع</th>
              <th>التكلفة</th>
              <th>التاريخ المجدول</th>
              <th>الحالة</th>
              <th>الإجراءات</th>
            </tr>
          </thead>
          <tbody>
            <tr
              v-for="(service, index) in logisticsServices"
              :key="service.id"
              class="service-row"
            >
              <td>{{ (currentPage - 1) * perPage + index + 1 }}</td>
              <td>
                <div class="service-type">
                  <i :class="getServiceIcon(service.service_type)"></i>
                  {{ service.service_type_label }}
                </div>
              </td>
              <td>
                <div class="service-description">
                  {{ truncateText(service.description, 50) }}
                </div>
              </td>
              <td>
                <div class="client-info">
                  <div class="client-name">{{ service.client?.name || 'غير محدد' }}</div>
                  <div class="client-email">{{ service.client?.email || '' }}</div>
                </div>
              </td>
              <td>
                <div class="location-info">
                  <i class="fas fa-map-marker-alt"></i>
                  {{ service.location }}
                </div>
              </td>
              <td>
                <div class="cost-info">
                  <span class="cost-amount">{{ formatCurrency(service.cost) }}</span>
                  <small class="cost-label">ريال يمني</small>
                </div>
              </td>
              <td>
                <div class="date-info">
                  <i class="fas fa-calendar"></i>
                  {{ formatDate(service.scheduled_date) }}
                </div>
              </td>
              <td>
                <span
                  :class="['status-badge', getStatusClass(service.status)]"
                >
                  <i :class="getStatusIcon(service.status)"></i>
                  {{ service.status_label }}
                </span>
              </td>
              <td>
                <div class="action-buttons">
                  <!-- زر عرض التفاصيل -->
                  <button
                    class="btn btn-sm btn-info"
                    @click="viewService(service)"
                    title="عرض التفاصيل"
                  >
                    <i class="fas fa-eye"></i>
                  </button>

                  <!-- زر التعديل -->
                  <button
                    class="btn btn-sm btn-warning"
                    @click="editService(service)"
                    title="تعديل"
                    v-if="service.status !== 'completed'"
                  >
                    <i class="fas fa-edit"></i>
                  </button>

                  <!-- زر تحديث الحالة -->
                  <div class="dropdown">
                    <button
                      class="btn btn-sm btn-secondary dropdown-toggle"
                      type="button"
                      :id="'statusDropdown' + service.id"
                      data-toggle="dropdown"
                      aria-haspopup="true"
                      aria-expanded="false"
                      title="تحديث الحالة"
                    >
                      <i class="fas fa-tasks"></i>
                    </button>
                    <div class="dropdown-menu" :aria-labelledby="'statusDropdown' + service.id">
                      <button
                        class="dropdown-item"
                        @click="updateServiceStatus(service, 'in_progress')"
                        v-if="service.status === 'pending'"
                      >
                        <i class="fas fa-play-circle text-warning"></i>
                        بدء التنفيذ
                      </button>
                      <button
                        class="dropdown-item"
                        @click="updateServiceStatus(service, 'completed')"
                        v-if="service.status === 'in_progress'"
                      >
                        <i class="fas fa-check-circle text-success"></i>
                        إكمال
                      </button>
                      <button
                        class="dropdown-item"
                        @click="updateServiceStatus(service, 'cancelled')"
                        v-if="service.status !== 'completed' && service.status !== 'cancelled'"
                      >
                        <i class="fas fa-times-circle text-danger"></i>
                        إلغاء
                      </button>
                    </div>
                  </div>

                  <!-- زر الحذف -->
                  <button
                    class="btn btn-sm btn-danger"
                    @click="deleteService(service)"
                    title="حذف"
                    v-if="service.status === 'cancelled'"
                  >
                    <i class="fas fa-trash"></i>
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- التصفح -->
      <div class="pagination-container" v-if="totalPages > 1">
        <nav aria-label="تصفح الخدمات اللوجستية">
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
        <i class="fas fa-truck-loading"></i>
      </div>
      <h3>لا توجد خدمات لوجستية</h3>
      <p>لم يتم العثور على أي خدمات لوجستية في النظام</p>
      <button class="btn btn-primary" @click="showCreateForm">
        <i class="fas fa-plus"></i>
        إضافة أول خدمة
      </button>
    </div>

    <!-- نافذة إضافة/تعديل الخدمة -->
    <div
      class="modal fade"
      id="serviceModal"
      tabindex="-1"
      role="dialog"
      aria-labelledby="serviceModalLabel"
      aria-hidden="true"
    >
      <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="serviceModalLabel">
              {{ isEditing ? 'تعديل الخدمة اللوجستية' : 'إضافة خدمة لوجستية جديدة' }}
            </h5>
            <button
              type="button"
              class="close"
              data-dismiss="modal"
              aria-label="إغلاق"
            >
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body">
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
/**
 * مكون قائمة الخدمات اللوجستية
 *
 * هذا المكون مسؤول عن:
 * 1. عرض قائمة جميع الخدمات اللوجستية
 * 2. البحث والتصفية في الخدمات
 * 3. إضافة خدمات جديدة
 * 4. تعديل الخدمات الموجودة
 * 5. تحديث حالة الخدمات
 * 6. حذف الخدمات المُلغاة
 * 7. التصفح بين الصفحات
 */

import { ref, computed, onMounted } from 'vue';
import { useLogisticsStore } from '@/stores/logistics';
import LogisticsForm from './LogisticsForm.vue';
import { Modal } from 'bootstrap';

export default {
  name: 'LogisticsList',

  components: {
    LogisticsForm
  },

  setup() {
    // استخدام متجر الخدمات اللوجستية
    const logisticsStore = useLogisticsStore();

    // البيانات التفاعلية
    const logisticsServices = ref([]);
    const loading = ref(false);
    const error = ref(null);
    const success = ref(null);

    // بيانات البحث والتصفية
    const searchQuery = ref('');
    const serviceTypeFilter = ref('');
    const statusFilter = ref('');
    const locationFilter = ref('');

    // بيانات التصفح
    const currentPage = ref(1);
    const perPage = ref(10);
    const totalPages = ref(1);

    // بيانات النوافذ المنبثقة
    const isEditing = ref(false);
    const currentService = ref(null);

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
     * جلب بيانات الخدمات اللوجستية من الخادم
     */
    const fetchServices = async () => {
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

        if (serviceTypeFilter.value) {
          params.service_type = serviceTypeFilter.value;
        }

        if (statusFilter.value) {
          params.status = statusFilter.value;
        }

        if (locationFilter.value) {
          params.location = locationFilter.value;
        }

        const response = await logisticsStore.fetchLogisticsServices(params);
        logisticsServices.value = response.data || [];
        totalPages.value = Math.ceil((response.total || 0) / perPage.value);

      } catch (err) {
        error.value = logisticsStore.getError || 'حدث خطأ أثناء جلب الخدمات اللوجستية';
        console.error('Error fetching logistics services:', err);
      } finally {
        loading.value = false;
      }
    };

    /**
     * البحث في الخدمات
     */
    const searchServices = () => {
      currentPage.value = 1;
      fetchServices();
    };

    /**
     * تصفية الخدمات
     */
    const filterServices = () => {
      currentPage.value = 1;
      fetchServices();
    };

    /**
     * الانتقال إلى صفحة محددة
     */
    const goToPage = (page) => {
      if (page >= 1 && page <= totalPages.value) {
        currentPage.value = page;
        fetchServices();
      }
    };

    /**
     * عرض نموذج إضافة خدمة جديدة
     */
     const showCreateForm = () => {
  isEditing.value = false;
  currentService.value = null;
  const modal = new Modal(document.getElementById('serviceModal'));
  modal.show();
};
const closeModal = () => {
  const modal = Modal.getInstance(document.getElementById('serviceModal'));
  modal.hide();
};

    /**
     * عرض نموذج تعديل خدمة موجودة
     */
    const editService = (service) => {
      isEditing.value = true;
      currentService.value = { ...service };

    };

    /**
     * عرض تفاصيل خدمة محددة
     */
    const viewService = (service) => {
      // يمكن إضافة نافذة منبثقة لعرض التفاصيل هنا
      alert(`تفاصيل الخدمة: ${service.description}`);
    };

    /**
     * تحديث حالة الخدمة
     */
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

        setTimeout(() => {
          success.value = null;
        }, 3000);

        fetchServices();

      } catch (err) {
        error.value = logisticsStore.getError || 'حدث خطأ أثناء تحديث حالة الخدمة';
        console.error('Error updating service status:', err);
      }
    };

    /**
     * حذف خدمة محددة
     */
    const deleteService = async (service) => {
      if (!confirm(`هل أنت متأكد من حذف هذه الخدمة؟\n\nهذا الإجراء لا يمكن التراجع عنه.`)) {
        return;
      }

      try {
        await logisticsStore.deleteLogisticsService(service.id);
        success.value = 'تم حذف الخدمة بنجاح';

        setTimeout(() => {
          success.value = null;
        }, 3000);

        fetchServices();

      } catch (err) {
        error.value = logisticsStore.getError || 'حدث خطأ أثناء حذف الخدمة';
        console.error('Error deleting service:', err);
      }
    };

    /**
     * معالجة حدث حفظ الخدمة بنجاح
     */
    const onServiceSaved = () => {

      success.value = isEditing.value ? 'تم تحديث الخدمة بنجاح' : 'تم إضافة الخدمة بنجاح';

      setTimeout(() => {
        success.value = null;
      }, 3000);

      fetchServices();
    };

    /**
     * معالجة حدث خطأ في حفظ الخدمة
     */
    const onServiceError = (errorMessage) => {
      error.value = errorMessage;
    };

    /**
     * الحصول على أيقونة نوع الخدمة
     */
    const getServiceIcon = (serviceType) => {
      const icons = {
        'packaging': 'fas fa-box',
        'cleaning': 'fas fa-broom',
        'shipping': 'fas fa-shipping-fast'
      };
      return icons[serviceType] || 'fas fa-cog';
    };

    /**
     * الحصول على فئة CSS لحالة الخدمة
     */
    const getStatusClass = (status) => {
      const classes = {
        'pending': 'pending',
        'in_progress': 'in-progress',
        'completed': 'completed',
        'cancelled': 'cancelled'
      };
      return classes[status] || 'pending';
    };

    /**
     * الحصول على أيقونة الحالة
     */
    const getStatusIcon = (status) => {
      const icons = {
        'pending': 'fas fa-clock',
        'in_progress': 'fas fa-spinner',
        'completed': 'fas fa-check-circle',
        'cancelled': 'fas fa-times-circle'
      };
      return icons[status] || 'fas fa-question-circle';
    };

    /**
     * تنسيق العملة
     */
    const formatCurrency = (amount) => {
      return new Intl.NumberFormat('ar-SA').format(amount);
    };

    /**
     * تنسيق التاريخ للعرض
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
     * اقتطاع النص
     */
    const truncateText = (text, maxLength) => {
      if (!text) return '-';
      if (text.length <= maxLength) return text;
      return text.substring(0, maxLength) + '...';
    };

    // جلب البيانات عند تحميل المكون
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
      deleteService,
      onServiceSaved,
      onServiceError,
      getServiceIcon,
      getStatusClass,
      getStatusIcon,
      formatCurrency,
      formatDate,
      truncateText
    };
  }
};
</script>

<style scoped>
/* أنماط مكون قائمة الخدمات اللوجستية */

.logistics-container {
  padding: 20px;
  background-color: #f8f9fa;
  min-height: 100vh;
}

/* رأس الصفحة */
.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
  padding: 20px;
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.header-content h1 {
  margin: 0 0 5px 0;
  color: #294d34;
  font-size: 28px;
  font-weight: bold;
}

.header-content p {
  margin: 0;
  color: #666;
  font-size: 16px;
}

/* أدوات البحث والتصفية */
.filters-section {
  margin-bottom: 30px;
  padding: 20px;
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.search-box .input-group-text {
  background-color: #f8f9fa;
  border-color: #e1e5e9;
  color: #666;
}

.search-box .form-control {
  border-color: #e1e5e9;
}

.search-box .form-control:focus {
  border-color: #294d34;
  box-shadow: 0 0 0 0.2rem rgba(25, 118, 210, 0.25);
}

/* جدول الخدمات */
.services-table-container {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.services-table {
  margin: 0;
}

.table-header {
  background-color: #f8f9fa;
}

.table-header th {
  border: none;
  padding: 15px;
  font-weight: 600;
  color: #333;
  text-align: center;
}

.service-row {
  transition: background-color 0.3s ease;
}

.service-row:hover {
  background-color: #f8f9fa;
}

.service-row td {
  padding: 15px;
  vertical-align: middle;
  border-top: 1px solid #e9ecef;
}

/* أنماط الخدمة */
.service-type {
  display: flex;
  align-items: center;
  font-weight: 600;
}

.service-type i {
  margin-left: 8px;
  color: #294d34;
  font-size: 18px;
}

.service-description {
  color: #666;
  font-size: 14px;
}

/* معلومات العميل */
.client-info {
  display: flex;
  flex-direction: column;
}

.client-name {
  font-weight: 600;
  color: #333;
  margin-bottom: 2px;
}

.client-email {
  font-size: 12px;
  color: #666;
}

/* معلومات الموقع والتاريخ */
.location-info,
.date-info {
  display: flex;
  align-items: center;
  font-size: 14px;
}

.location-info i,
.date-info i {
  margin-left: 5px;
  color: #666;
  width: 16px;
}

/* معلومات التكلفة */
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
  color: #666;
  font-size: 12px;
}

/* شارات الحالة */
.status-badge {
  display: inline-flex;
  align-items: center;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
}

.status-badge.pending {
  background-color: #fff3cd;
  color: #856404;
}

.status-badge.in-progress {
  background-color: #cce5ff;
  color: #294d34;
}

.status-badge.completed {
  background-color: #d4edda;
  color: #155724;
}

.status-badge.cancelled {
  background-color: #f8d7da;
  color: #721c24;
}

.status-badge i {
  margin-left: 4px;
  font-size: 10px;
}

/* أزرار الإجراءات */
.action-buttons {
  display: flex;
  gap: 5px;
  justify-content: center;
}

.action-buttons .btn {
  padding: 6px 8px;
  font-size: 12px;
}

/* قائمة منسدلة */
.dropdown-menu {
  min-width: 150px;
}

.dropdown-item {
  display: flex;
  align-items: center;
  padding: 8px 16px;
  font-size: 14px;
}

.dropdown-item i {
  margin-left: 8px;
  width: 16px;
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
  color: #1976d2;
  border-color: #e1e5e9;
  padding: 8px 12px;
}

/* استمرار أنماط التصفح */
.page-item.active .page-link {
  background-color: #1976d2;
  border-color: #1976d2;
  color: white;
}
.page-item.disabled .page-link {
  color: #6c757d;
  pointer-events: none;
  cursor: not-allowed;
  background-color: #fff;
  border-color: #dee2e6;
}

/* رسائل التنبيه */
.alert {
  margin-bottom: 20px;
  border-radius: 8px;
  padding: 15px 20px;
  display: flex;
  align-items: center;
}
.alert i {
  margin-left: 10px;
  font-size: 18px;
}
.alert-danger {
  background-color: #f8d7da;
  border-color: #f5c6cb;
  color: #721c24;
}
.alert-success {
  background-color: #d4edda;
  border-color: #c3e6cb;
  color: #155724;
}

/* حالة التحميل */
.loading-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}
.loading-container .spinner-border {
  width: 3rem;
  height: 3rem;
  margin-bottom: 15px;
}
.loading-container p {
  margin: 0;
  color: #666;
  font-size: 16px;
}

/* رسالة عدم وجود بيانات */
.no-data-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  text-align: center;
}
.no-data-icon {
  font-size: 64px;
  color: #ccc;
  margin-bottom: 20px;
}
.no-data-container h3 {
  margin: 0 0 10px 0;
  color: #333;
  font-size: 24px;
}
.no-data-container p {
  margin: 0 0 20px 0;
  color: #666;
  font-size: 16px;
  max-width: 500px;
}

/* أنماط النافذة المنبثقة */
.modal-content {
  border-radius: 12px;
  border: none;
}
.modal-header {
  border-bottom: 1px solid #e9ecef;
  padding: 20px;
  border-radius: 12px 12px 0 0;
}
.modal-title {
  color: #333;
  font-weight: 600;
}
.modal-body {
  padding: 20px;
}

/* استعلامات الوسائط للتجاوب */
@media (max-width: 992px) {
  .page-header {
    flex-direction: column;
    align-items: flex-start;
  }
  .header-actions {
    margin-top: 15px;
    width: 100%;
  }
  .header-actions .btn {
    width: 100%;
  }
}

@media (max-width: 768px) {
  .filters-section .row > div {
    margin-bottom: 15px;
  }
  .filters-section .row > div:last-child {
    margin-bottom: 0;
  }
  .services-table-container {
    overflow-x: auto;
  }
  .action-buttons {
    flex-wrap: wrap;
  }
}

@media (max-width: 576px) {
  .logistics-container {
    padding: 10px;
  }
  .page-header,
  .filters-section {
    padding: 15px;
  }
  .table-header th,
  .service-row td {
    padding: 10px 5px;
    font-size: 14px;
  }
  .action-buttons .btn {
    padding: 4px 6px;
  }
  .status-badge {
    font-size: 10px;
    padding: 2px 6px;
  }
}
</style>

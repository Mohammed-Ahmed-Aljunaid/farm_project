<template>
  <div class="agricultural-card">
    <div class="card-header agricultural-header">
      <div class="header-content">
        <div class="title-section">
          <i class="fas fa-clipboard-list agricultural-icon"></i>
          <h3 class="card-title">إدارة طلبات الاستشارة</h3>
        </div>
        <div class="header-stats">
          <span class="stat-badge pending">
            <i class="fas fa-clock"></i> بانتظار: {{ pendingCount }}
          </span>
          <span class="stat-badge in-progress">
            <i class="fas fa-spinner"></i> جاري: {{ inProgressCount }}
          </span>
          <span class="stat-badge completed">
            <i class="fas fa-check-circle"></i> مكتمل: {{ completedCount }}
          </span>
        </div>
      </div>
    </div>

    <div class="card-body agricultural-body">
      <!-- الفلاتر -->
      <div class="filters-section">
        <div class="filter-group">
          <label>الحالة:</label>
          <select v-model="filters.status" @change="fetchRequests" class="filter-select">
            <option value="">الكل</option>
            <option value="pending">بانتظار</option>
            <option value="in_progress">جاري العمل</option>
            <option value="completed">مكتمل</option>
            <option value="cancelled">ملغي</option>
          </select>
        </div>

        <div class="filter-group">
          <label>النوع:</label>
          <select v-model="filters.type" @change="fetchRequests" class="filter-select">
            <option value="">الكل</option>
            <option value="service">خدمية</option>
            <option value="agricultural">زراعية</option>
          </select>
        </div>

        <div class="filter-group">
          <label>البحث:</label>
          <input 
            type="text" 
            v-model="searchQuery" 
            @input="fetchRequests"
            placeholder="ابحث بالاسم أو التفاصيل..."
            class="filter-input"
          />
        </div>

        <button @click="resetFilters" class="agricultural-btn secondary-btn">
          <i class="fas fa-redo"></i> إعادة تعيين
        </button>
      </div>

      <!-- Loading -->
      <div v-if="loading" class="loading-container">
        <div class="spinner"></div>
        <p>جاري التحميل...</p>
      </div>

      <!-- Error -->
      <div v-else-if="error" class="error-container">
        <i class="fas fa-exclamation-triangle"></i>
        <p>{{ error }}</p>
      </div>

      <!-- الجدول -->
      <div v-else-if="filteredRequests.length > 0" class="table-container">
        <table class="agricultural-table">
          <thead>
            <tr>
              <th>#</th>
              <th>المزارع</th>
              <th>النوع</th>
              <th>الحالة</th>
              <th>المستشار</th>
              <th>التاريخ</th>
              <th>الإجراءات</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="request in filteredRequests" :key="request.id">
              <td>{{ request.id }}</td>
              <td>
                <div class="user-info">
                  <i class="fas fa-user-circle"></i>
                  <span>{{ request.farmer?.name || 'غير محدد' }}</span>
                </div>
              </td>
              <td>
                <span class="type-badge" :class="request.type">
                  {{ getTypeLabel(request.type) }}
                </span>
              </td>
              <td>
                <span class="status-badge" :class="request.status">
                  {{ getStatusLabel(request.status) }}
                </span>
              </td>
              <td>
                <div v-if="request.consultant && request.status !== 'completed' && request.status !== 'cancelled'" class="consultant-change">
                  <div class="current-consultant">
                    <i class="fas fa-user-md"></i>
                    <span>{{ request.consultant.name }}</span>
                  </div>
                  <select 
                    @change="assignConsultant(request.id, $event.target.value)"
                    class="consultant-select small"
                    title="تغيير المستشار"
                  >
                    <option value="">تغيير...</option>
                    <option 
                      v-for="consultant in consultants" 
                      :key="consultant.id"
                      :value="consultant.id"
                      :selected="consultant.id === request.consultant_id"
                    >
                      {{ consultant.name }}
                    </option>
                  </select>
                </div>
                <div v-else-if="request.status === 'pending'" class="assign-consultant">
                  <select 
                    @change="assignConsultant(request.id, $event.target.value)"
                    class="consultant-select"
                  >
                    <option value="">تعيين مستشار...</option>
                    <option 
                      v-for="consultant in consultants" 
                      :key="consultant.id"
                      :value="consultant.id"
                    >
                      {{ consultant.name }}
                    </option>
                  </select>
                </div>
                <div v-else-if="request.consultant" class="user-info">
                  <i class="fas fa-user-md"></i>
                  <span>{{ request.consultant.name }}</span>
                </div>
                <span v-else class="text-muted">-</span>
              </td>
              <td>{{ formatDate(request.created_at) }}</td>
              <td>
                <div class="action-buttons">
                  <!-- أزرار القبول/الرفض للطلبات المعلقة -->
                  <button 
                    v-if="request.status === 'pending'"
                    @click="acceptRequest(request.id)" 
                    class="action-btn accept-btn"
                    title="قبول"
                  >
                    <i class="fas fa-check"></i>
                  </button>
                  <button 
                    v-if="request.status === 'pending'"
                    @click="rejectRequest(request.id)" 
                    class="action-btn reject-btn"
                    title="رفض"
                  >
                    <i class="fas fa-times"></i>
                  </button>
                  
                  <!-- زر عرض التفاصيل -->
                  <button 
                    @click="viewDetails(request)" 
                    class="action-btn view-btn"
                    title="عرض التفاصيل"
                  >
                    <i class="fas fa-eye"></i>
                  </button>
                  
                  <!-- زر الحذف -->
                  <button 
                    v-if="request.status === 'pending' || request.status === 'cancelled'"
                    @click="deleteRequest(request.id)" 
                    class="action-btn delete-btn"
                    title="حذف"
                  >
                    <i class="fas fa-trash"></i>
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>

        <!-- Pagination -->
        <div v-if="pagination && pagination.last_page > 1" class="pagination-container">
          <div class="pagination">
            <button class="pagination-btn" @click="changePage(pagination.current_page - 1)" :disabled="pagination.current_page === 1">
              <i class="fas fa-chevron-right"></i>
            </button>
            <button v-for="page in getVisiblePages()" :key="page" class="pagination-btn" :class="{ active: page === pagination.current_page }" @click="changePage(page)">
              {{ page }}
            </button>
            <button class="pagination-btn" @click="changePage(pagination.current_page + 1)" :disabled="pagination.current_page === pagination.last_page">
              <i class="fas fa-chevron-left"></i>
            </button>
          </div>
          <div class="pagination-info">
            عرض {{ ((pagination.current_page - 1) * pagination.per_page) + 1 }} - 
            {{ Math.min(pagination.current_page * pagination.per_page, pagination.total) }} 
            من {{ pagination.total }} طلب
          </div>
        </div>
      </div>

      <!-- No Data -->
      <div v-else class="no-data-container">
        <i class="fas fa-inbox"></i>
        <p>لا توجد طلبات استشارة</p>
      </div>
    </div>

    <!-- Modal لعرض التفاصيل -->
    <div v-if="selectedRequest" class="modal-overlay" @click="closeModal">
      <div class="modal-content" @click.stop>
        <div class="modal-header">
          <h3>تفاصيل طلب الاستشارة #{{ selectedRequest.id }}</h3>
          <button @click="closeModal" class="close-btn">
            <i class="fas fa-times"></i>
          </button>
        </div>

        <div class="modal-body">
          <!-- معلومات الطلب -->
          <div class="detail-section">
            <h4><i class="fas fa-info-circle"></i> معلومات الطلب</h4>
            <div class="detail-grid">
              <div class="detail-item">
                <label>المزارع:</label>
                <span>{{ selectedRequest.farmer?.name }}</span>
              </div>
              <div class="detail-item">
                <label>النوع:</label>
                <span class="type-badge" :class="selectedRequest.type">
                  {{ getTypeLabel(selectedRequest.type) }}
                </span>
              </div>
              <div class="detail-item">
                <label>الحالة:</label>
                <span class="status-badge" :class="selectedRequest.status">
                  {{ getStatusLabel(selectedRequest.status) }}
                </span>
              </div>
              <div class="detail-item">
                <label>المستشار:</label>
                <span>{{ selectedRequest.consultant?.name || 'لم يتم التعيين بعد' }}</span>
              </div>
              <div class="detail-item">
                <label>تاريخ الطلب:</label>
                <span>{{ formatDate(selectedRequest.created_at) }}</span>
              </div>
            </div>
          </div>

          <!-- تفاصيل الطلب -->
          <div class="detail-section">
            <h4><i class="fas fa-file-alt"></i> تفاصيل الطلب</h4>
            <div class="details-content">
              <pre>{{ formatDetails(selectedRequest.details) }}</pre>
            </div>
            <div v-if="selectedRequest.notes" class="notes-content">
              <label>ملاحظات:</label>
              <p>{{ selectedRequest.notes }}</p>
            </div>
          </div>

          <!-- التقرير (إذا كان موجوداً) -->
          <div v-if="selectedRequest.report_title" class="detail-section report-section">
            <h4><i class="fas fa-file-medical"></i> التقرير الاستشاري</h4>
            <div class="report-content">
              <div class="report-item">
                <label>عنوان التقرير:</label>
                <h5>{{ selectedRequest.report_title }}</h5>
              </div>
              <div class="report-item">
                <label>محتوى التقرير:</label>
                <p class="report-text">{{ selectedRequest.report_content }}</p>
              </div>
              <div class="report-item">
                <label>التوصيات:</label>
                <p class="recommendations-text">{{ selectedRequest.recommendations }}</p>
              </div>
              <div class="report-item">
                <label>تاريخ التقرير:</label>
                <span>{{ selectedRequest.report_date }}</span>
              </div>
            </div>
          </div>
        </div>

        <div class="modal-footer">
          <button @click="closeModal" class="agricultural-btn secondary-btn">
            إغلاق
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, computed, onMounted } from 'vue';
import { useConsultationRequestsStore } from '@/stores/consultationRequests';
import axios from 'axios';

export default {
  name: 'ConsultationRequestList',

  setup() {
    const store = useConsultationRequestsStore();
    
    const filters = ref({
      status: '',
      type: ''
    });
    
    const searchQuery = ref('');
    const selectedRequest = ref(null);
    const consultants = ref([]);
    const loading = ref(false);
    const error = ref(null);
    const pagination = ref(null);
    const currentPage = ref(1);

    // Computed
    const filteredRequests = computed(() => {
      let requests = store.consultationRequests;

      if (searchQuery.value) {
        const query = searchQuery.value.toLowerCase();
        requests = requests.filter(req => 
          req.farmer?.name?.toLowerCase().includes(query) ||
          JSON.stringify(req.details).toLowerCase().includes(query)
        );
      }

      return requests;
    });

    const pendingCount = computed(() => 
      store.consultationRequests.filter(r => r.status === 'pending').length
    );

    const inProgressCount = computed(() => 
      store.consultationRequests.filter(r => r.status === 'in_progress').length
    );

    const completedCount = computed(() => 
      store.consultationRequests.filter(r => r.status === 'completed').length
    );

    // Methods
    const fetchRequests = async () => {
      try {
        const params = {
          ...filters.value,
          page: currentPage.value
        };
        const response = await store.fetchConsultationRequests(params);
        
        pagination.value = {
          current_page: response.current_page || 1,
          last_page: response.last_page || 1,
          per_page: response.per_page || 15,
          total: response.total || store.consultationRequests.length
        };
      } catch (err) {
        error.value = 'فشل في تحميل الطلبات';
      }
    };

    const fetchConsultants = async () => {
      try {
        const response = await axios.get('/api/users?role=consultant');
        consultants.value = response.data.data || response.data;
      } catch (err) {
        console.error('Error fetching consultants:', err);
      }
    };

    const assignConsultant = async (requestId, consultantId) => {
      if (!consultantId) return;

      try {
        await store.assignConsultant(requestId, consultantId);
        await fetchRequests();
      } catch (err) {
        alert('فشل في تعيين المستشار');
      }
    };

    const acceptRequest = async (id) => {
      // عرض قائمة المستشارين للاختيار
      if (consultants.value.length === 0) {
        alert('لا يوجد مستشارون متاحون. يرجى إضافة مستشار أولاً.');
        return;
      }

      // إنشاء قائمة بأسماء المستشارين
      let consultantsList = 'اختر المستشار:\n\n';
      consultants.value.forEach((c, index) => {
        consultantsList += `${index + 1}. ${c.name}\n`;
      });

      const choice = prompt(consultantsList + '\nأدخل رقم المستشار:');
      if (!choice) return;

      const consultantIndex = parseInt(choice) - 1;
      if (consultantIndex < 0 || consultantIndex >= consultants.value.length) {
        alert('اختيار غير صحيح');
        return;
      }

      const consultantId = consultants.value[consultantIndex].id;

      if (!confirm(`هل أنت متأكد من الموافقة وتعيين: ${consultants.value[consultantIndex].name}؟`)) return;

      try {
        await axios.post(`/api/consultations/${id}/approve`, {
          consultant_id: consultantId
        });
        await fetchRequests();
        alert('✅ تمت الموافقة وتعيين المستشار بنجاح');
      } catch (err) {
        console.error('Error approving request:', err);
        const errorMsg = err.response?.data?.message || 'فشل في الموافقة على الطلب';
        alert('❌ ' + errorMsg);
      }
    };

    const rejectRequest = async (id) => {
      const reason = prompt('يرجى كتابة سبب الرفض:');
      if (!reason) return;

      try {
        await axios.post(`/api/consultations/${id}/reject`, {
          rejection_reason: reason
        });
        await fetchRequests();
        alert('✅ تم رفض الطلب بنجاح');
      } catch (err) {
        console.error('Error rejecting request:', err);
        alert('❌ فشل في رفض الطلب');
      }
    };

    const deleteRequest = async (id) => {
      if (!confirm('هل أنت متأكد من حذف هذا الطلب؟')) return;

      try {
        await store.deleteConsultationRequest(id);
      } catch (err) {
        alert('فشل في حذف الطلب');
      }
    };

    const viewDetails = (request) => {
      selectedRequest.value = request;
    };

    const closeModal = () => {
      selectedRequest.value = null;
    };

    const resetFilters = () => {
      filters.value = { status: '', type: '' };
      searchQuery.value = '';
      currentPage.value = 1;
      fetchRequests();
    };

    const changePage = (page) => {
      if (page >= 1 && page <= (pagination.value?.last_page || 1)) {
        currentPage.value = page;
        fetchRequests();
      }
    };

    const getVisiblePages = () => {
      if (!pagination.value) return [];
      const current = pagination.value.current_page;
      const total = pagination.value.last_page;
      const pages = [];
      const start = Math.max(1, current - 2);
      const end = Math.min(total, current + 2);
      for (let i = start; i <= end; i++) {
        pages.push(i);
      }
      return pages;
    };

    const getTypeLabel = (type) => {
      const labels = {
        'service': 'خدمية',
        'agricultural': 'زراعية'
      };
      return labels[type] || type;
    };

    const getStatusLabel = (status) => {
      const labels = {
        'pending': 'بانتظار',
        'in_progress': 'جاري العمل',
        'completed': 'مكتمل',
        'cancelled': 'ملغي'
      };
      return labels[status] || status;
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

    const formatDetails = (details) => {
      if (!details) return 'لا توجد تفاصيل';
      
      // If details is a string, try to parse it
      if (typeof details === 'string') {
        try {
          details = JSON.parse(details);
        } catch (e) {
          return details;
        }
      }
      
      // If details is an object, format it nicely
      if (typeof details === 'object') {
        const lines = [];
        
        if (details.crop_type) lines.push(`نوع المحصول: ${details.crop_type}`);
        if (details.problem_description) lines.push(`وصف المشكلة: ${details.problem_description}`);
        if (details.farm_size) lines.push(`حجم المزرعة: ${details.farm_size}`);
        if (details.location) lines.push(`الموقع: ${details.location}`);
        
        // Add any other fields that might exist
        for (const [key, value] of Object.entries(details)) {
          if (!['crop_type', 'problem_description', 'farm_size', 'location'].includes(key)) {
            const arabicKey = key.replace(/_/g, ' ');
            lines.push(`${arabicKey}: ${value}`);
          }
        }
        
        return lines.length > 0 ? lines.join('\n') : 'لا توجد تفاصيل';
      }
      
      return String(details);
    };

    onMounted(() => {
      fetchRequests();
      fetchConsultants();
    });

    return {
      filters,
      searchQuery,
      selectedRequest,
      consultants,
      loading: computed(() => store.loading),
      error: computed(() => store.error),
      filteredRequests,
      pagination,
      pendingCount,
      inProgressCount,
      completedCount,
      fetchRequests,
      assignConsultant,
      acceptRequest,
      rejectRequest,
      deleteRequest,
      viewDetails,
      closeModal,
      resetFilters,
      changePage,
      getVisiblePages,
      getTypeLabel,
      getStatusLabel,
      formatDate,
      formatDetails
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
  flex-wrap: wrap;
  gap: 15px;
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

.header-stats {
  display: flex;
  gap: 15px;
  flex-wrap: wrap;
}

.stat-badge {
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 0.9rem;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 8px;
}

.stat-badge.pending {
  background: #fff3cd;
  color: #856404;
}

.stat-badge.in-progress {
  background: #cfe2ff;
  color: #084298;
}

.stat-badge.completed {
  background: #d1e7dd;
  color: #0f5132;
}

.agricultural-body {
  padding: 25px;
}

/* الفلاتر */
.filters-section {
  display: flex;
  gap: 15px;
  margin-bottom: 25px;
  flex-wrap: wrap;
  align-items: flex-end;
}

.filter-group {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.filter-group label {
  font-weight: 600;
  color: #2e7d32;
  font-size: 0.9rem;
}

.filter-select,
.filter-input {
  padding: 10px 15px;
  border: 2px solid #e8f5e9;
  border-radius: 8px;
  font-size: 0.9rem;
  transition: all 0.3s;
  min-width: 200px;
}

.filter-select:focus,
.filter-input:focus {
  outline: none;
  border-color: #4caf50;
  box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
}

/* الأزرار */
.agricultural-btn {
  padding: 10px 20px;
  border-radius: 8px;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: all 0.3s;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.secondary-btn {
  background: #f5f5f5;
  color: #616161;
}

.secondary-btn:hover {
  background: #eeeeee;
  transform: translateY(-2px);
}

/* الجدول */
.table-container {
  overflow-x: auto;
  border-radius: 12px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
}

.agricultural-table {
  width: 100%;
  border-collapse: collapse;
  background: white;
}

.agricultural-table thead {
  background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
}

.agricultural-table th {
  padding: 15px;
  text-align: right;
  font-weight: 700;
  color: #1b5e20;
  border-bottom: 2px solid #4caf50;
}

.agricultural-table td {
  padding: 15px;
  border-bottom: 1px solid #f5f5f5;
}

.agricultural-table tbody tr:hover {
  background: #f9fbe7;
  transition: background 0.3s;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #424242;
}

.user-info i {
  color: #4caf50;
}

/* Badges */
.type-badge,
.status-badge {
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 0.85rem;
  font-weight: 600;
  display: inline-block;
}

.type-badge.service {
  background: #e3f2fd;
  color: #1976d2;
}

.type-badge.agricultural {
  background: #f1f8e9;
  color: #558b2f;
}

.status-badge.pending {
  background: #fff3cd;
  color: #856404;
}

.status-badge.in_progress,
.status-badge.in-progress {
  background: #cfe2ff;
  color: #084298;
}

.status-badge.completed {
  background: #d1e7dd;
  color: #0f5132;
}

.status-badge.cancelled {
  background: #f8d7da;
  color: #842029;
}

/* Consultant Select */
.consultant-select {
  padding: 8px 12px;
  border: 2px solid #4caf50;
  border-radius: 6px;
  font-size: 0.85rem;
  cursor: pointer;
  background: white;
  transition: all 0.3s;
}

.consultant-select:hover {
  background: #f1f8e9;
}

.consultant-select.small {
  padding: 6px 10px;
  font-size: 0.8rem;
  min-width: 120px;
  margin-top: 5px;
}

.consultant-change {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.current-consultant {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #424242;
  font-weight: 600;
}

.current-consultant i {
  color: #4caf50;
}

/* Action Buttons */
.action-buttons {
  display: flex;
  gap: 8px;
}

.action-btn {
  padding: 8px 12px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s;
  font-size: 0.9rem;
}

.view-btn {
  background: #2196f3;
  color: white;
}

.view-btn:hover {
  background: #1976d2;
  transform: scale(1.1);
}

.delete-btn {
  background: #f44336;
  color: white;
}

.delete-btn:hover {
  background: #d32f2f;
  transform: scale(1.1);
}

.accept-btn {
  background: #4caf50;
  color: white;
}

.accept-btn:hover {
  background: #388e3c;
  transform: scale(1.1);
}

.reject-btn {
  background: #ff9800;
  color: white;
}

.reject-btn:hover {
  background: #f57c00;
  transform: scale(1.1);
}

/* Loading & Error */
.loading-container,
.error-container,
.no-data-container {
  text-align: center;
  padding: 60px 20px;
}

.spinner {
  width: 50px;
  height: 50px;
  border: 4px solid #e0e0e0;
  border-top: 4px solid #4caf50;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 0 auto 20px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.error-container {
  color: #d32f2f;
}

.error-container i {
  font-size: 48px;
  margin-bottom: 15px;
}

.no-data-container i {
  font-size: 64px;
  color: #bdbdbd;
  margin-bottom: 15px;
}

/* Modal */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.7);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  padding: 20px;
}

.modal-content {
  background: white;
  border-radius: 16px;
  max-width: 800px;
  width: 100%;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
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

.modal-header h3 {
  margin: 0;
  font-size: 1.3rem;
}

.close-btn {
  background: rgba(255, 255, 255, 0.2);
  border: none;
  color: white;
  width: 35px;
  height: 35px;
  border-radius: 50%;
  cursor: pointer;
  font-size: 1.2rem;
  transition: all 0.3s;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: rotate(90deg);
}

.modal-body {
  padding: 25px;
}

.detail-section {
  margin-bottom: 25px;
  padding: 20px;
  background: #f9fbe7;
  border-radius: 12px;
  border: 1px solid #e8f5e9;
}

.detail-section h4 {
  color: #1b5e20;
  margin: 0 0 15px 0;
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 1.1rem;
}

.detail-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 15px;
}

.detail-item {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.detail-item label {
  font-weight: 600;
  color: #558b2f;
  font-size: 0.9rem;
}

.details-content pre {
  background: white;
  padding: 15px;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
  overflow-x: auto;
  font-family: 'Courier New', monospace;
  font-size: 0.9rem;
  direction: ltr;
  text-align: left;
}

.notes-content {
  margin-top: 15px;
  padding: 15px;
  background: white;
  border-radius: 8px;
  border-left: 4px solid #4caf50;
}

.report-section {
  background: #e8f5e9;
  border: 2px solid #4caf50;
}

.report-content {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.report-item label {
  font-weight: 700;
  color: #1b5e20;
  display: block;
  margin-bottom: 8px;
}

.report-item h5 {
  color: #2e7d32;
  border-top: 1px solid #e0e0e0;
  display: flex;
  justify-content: flex-end;
}

.text-muted {
  color: #9e9e9e;
}

/* Pagination */
.pagination-container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  background: #f9fbe7;
  border-top: 2px solid #e8f5e9;
}

.pagination {
  display: flex;
  gap: 8px;
}

.pagination-btn {
  padding: 8px 12px;
  border: 2px solid #e0e0e0;
  background: white;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-weight: 600;
  color: #424242;
  min-width: 40px;
}

.pagination-btn:hover:not(:disabled) {
  border-color: #4caf50;
  background: #f1f8e9;
  transform: translateY(-2px);
}

.pagination-btn.active {
  background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
  color: white;
  border-color: #4caf50;
}

.pagination-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.pagination-info {
  color: #616161;
  font-size: 0.9rem;
  font-weight: 500;
}

/* Responsive */
@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
  }

  .filters-section {
    flex-direction: column;
  }

  .filter-select,
  .filter-input {
    width: 100%;
  }

  .table-container {
    font-size: 0.85rem;
  }

  .agricultural-table th,
  .agricultural-table td {
    padding: 10px;
  }

  .detail-grid {
    grid-template-columns: 1fr;
  }
}
</style>

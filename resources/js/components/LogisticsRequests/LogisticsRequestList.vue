<template>
  <div class="agricultural-card" dir="rtl">
    <div class="card-header agricultural-header">
      <div class="header-content">
        <div class="title-section">
          <i class="fas fa-truck agricultural-icon"></i>
          <h3 class="card-title">طلبات الخدمات اللوجستية</h3>
        </div>
        <div class="info-badge">
          <i class="fas fa-info-circle"></i>
          <span>طلبات النقل والتبريد والتغليف من التطبيق</span>
        </div>
      </div>
    </div>

    <div class="card-body agricultural-body">
      <!-- Filters -->
      <div class="filters-container">
        <div class="search-section">
          <div class="filter-group">
            <label class="filter-label">الحالة</label>
            <select class="filter-select" v-model="statusFilter" @change="fetchRequests">
              <option value="">جميع الحالات</option>
              <option value="pending">قيد الانتظار</option>
              <option value="new">جديد</option>
              <option value="responded">تمت الاستجابة</option>
              <option value="in_progress">قيد التنفيذ</option>
              <option value="completed">مكتمل</option>
              <option value="cancelled">ملغي</option>
            </select>
          </div>
          <div class="filter-group">
            <label class="filter-label">نوع الطالب</label>
            <select class="filter-select" v-model="requesterTypeFilter" @change="fetchRequests">
              <option value="">الكل</option>
              <option value="farmer">مزارعين</option>
              <option value="buyer">مشترين</option>
            </select>
          </div>
          <button class="refresh-btn" @click="fetchRequests" title="تحديث">
            <i class="fas fa-sync-alt"></i>
          </button>
        </div>
      </div>

      <!-- Stats Summary -->
      <div class="stats-summary" v-if="!loading">
        <div class="stat-card stat-total">
          <i class="fas fa-truck"></i>
          <div class="stat-content">
            <span class="stat-value">{{ totalRequests }}</span>
            <span class="stat-label">إجمالي الطلبات</span>
          </div>
        </div>
        <div class="stat-card stat-pending">
          <i class="fas fa-clock"></i>
          <div class="stat-content">
            <span class="stat-value">{{ pendingCount }}</span>
            <span class="stat-label">قيد الانتظار</span>
          </div>
        </div>
        <div class="stat-card stat-responded">
          <i class="fas fa-check"></i>
          <div class="stat-content">
            <span class="stat-value">{{ respondedCount }}</span>
            <span class="stat-label">تمت الاستجابة</span>
          </div>
        </div>
        <div class="stat-card stat-completed">
          <i class="fas fa-check-double"></i>
          <div class="stat-content">
            <span class="stat-value">{{ completedCount }}</span>
            <span class="stat-label">مكتمل</span>
          </div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="loading-container">
        <div class="spinner">
          <div class="spinner-circle"></div>
        </div>
        <p class="loading-text">جاري تحميل الطلبات...</p>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="error-container">
        <i class="fas fa-exclamation-triangle error-icon"></i>
        <p class="error-text">{{ error }}</p>
        <button class="retry-btn" @click="fetchRequests">
          <i class="fas fa-redo"></i>
          إعادة المحاولة
        </button>
      </div>

      <!-- Empty State -->
      <div v-else-if="requests.length === 0" class="empty-state">
        <i class="fas fa-inbox empty-icon"></i>
        <h4>لا توجد طلبات</h4>
        <p>لم يتم العثور على طلبات خدمات لوجستية بالمعايير المحددة</p>
      </div>

      <!-- Requests Grid -->
      <div v-else class="requests-grid">
        <LogisticsCard
          v-for="request in requests"
          :key="request.id"
          :request="request"
          @respond="openResponseDialog"
        />
      </div>

      <!-- Pagination -->
      <div v-if="pagination && pagination.last_page > 1" class="pagination-container">
        <div class="pagination">
          <button 
            class="pagination-btn" 
            @click="changePage(1)" 
            :disabled="currentPage === 1"
          >
            <i class="fas fa-angle-double-right"></i>
          </button>
          <button 
            class="pagination-btn" 
            @click="changePage(currentPage - 1)" 
            :disabled="currentPage === 1"
          >
            <i class="fas fa-angle-right"></i>
          </button>
          
          <button 
            v-for="page in getVisiblePages()" 
            :key="page" 
            class="pagination-btn" 
            :class="{ active: page === currentPage }"
            @click="changePage(page)"
          >
            {{ page }}
          </button>
          
          <button 
            class="pagination-btn" 
            @click="changePage(currentPage + 1)" 
            :disabled="currentPage === pagination.last_page"
          >
            <i class="fas fa-angle-left"></i>
          </button>
          <button 
            class="pagination-btn" 
            @click="changePage(pagination.last_page)" 
            :disabled="currentPage === pagination.last_page"
          >
            <i class="fas fa-angle-double-left"></i>
          </button>
        </div>
        <div class="pagination-info">
          صفحة {{ currentPage }} من {{ pagination.last_page }} ({{ pagination.total }} طلب)
        </div>
      </div>
    </div>

    </div>
</template>

<script setup>
import { useLogisticsRequestsStore } from '@/stores/logisticsRequests';
import { ref, onMounted, computed } from 'vue';
import LogisticsCard from './LogisticsCard.vue';

const logisticsStore = useLogisticsRequestsStore();
const statusFilter = ref('');
const requesterTypeFilter = ref('');
const pagination = ref(null);
const currentPage = ref(1);

const requests = computed(() => logisticsStore.allRequests);
const loading = computed(() => logisticsStore.isLoading);
const error = computed(() => logisticsStore.getError);

// Stats
const totalRequests = computed(() => requests.value.length);

const pendingCount = computed(() => 
  requests.value.filter(r => ['pending', 'new'].includes(r.status)).length
);

const respondedCount = computed(() => 
  requests.value.filter(r => r.status === 'responded').length
);

const completedCount = computed(() => 
  requests.value.filter(r => r.status === 'completed').length
);

const fetchRequests = async () => {
  try {
    const response = await logisticsStore.fetchRequests({
      status: statusFilter.value,
      requester_type: requesterTypeFilter.value,
      page: currentPage.value
    });
    
    // Update pagination from response
    if (response && response.meta) {
      pagination.value = {
        current_page: response.meta.current_page,
        last_page: response.meta.last_page,
        per_page: response.meta.per_page,
        total: response.meta.total
      };
    }
  } catch (err) {
    console.error('Error fetching requests:', err);
  }
};

const changePage = (page) => {
  if (page >= 1 && pagination.value && page <= pagination.value.last_page) {
    currentPage.value = page;
    fetchRequests();
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }
};

const getVisiblePages = () => {
  if (!pagination.value) return [];
  
  const pages = [];
  const total = pagination.value.last_page;
  const current = currentPage.value;
  
  if (total <= 7) {
    for (let i = 1; i <= total; i++) {
      pages.push(i);
    }
  } else {
    if (current <= 4) {
      for (let i = 1; i <= 5; i++) pages.push(i);
      pages.push('...');
      pages.push(total);
    } else if (current >= total - 3) {
      pages.push(1);
      pages.push('...');
      for (let i = total - 4; i <= total; i++) pages.push(i);
    } else {
      pages.push(1);
      pages.push('...');
      for (let i = current - 1; i <= current + 1; i++) pages.push(i);
      pages.push('...');
      pages.push(total);
    }
  }
  
  return pages;
};

const openResponseDialog = async (requestId) => {
  const request = requests.value.find(r => r.id === requestId);
  if (!request) return;
  
  // طلب التكلفة المقدرة
  const cost = window.prompt(
    `الاستجابة لطلب #${request.id}\nالخدمات: ${request.services ? request.services.join(', ') : ''}\n\nالتكلفة المقدرة (ريال):`,
    ''
  );
  
  if (!cost || isNaN(cost) || parseFloat(cost) <= 0) {
    alert('يجب إدخال تكلفة صحيحة');
    return;
  }
  
  // طلب تاريخ التنفيذ
  const executionDate = window.prompt(
    'تاريخ التنفيذ المتوقع (YYYY-MM-DD):',
    new Date().toISOString().split('T')[0]
  );
  
  // طلب الملاحظات
  const notes = window.prompt(
   'ملاحظات وتفاصيل الاستجابة (سيتم إرسالها للطالب):',
    ''
  );
  
  if (!notes || notes.trim() === '') {
    alert('يجب إدخال ملاحظات الاستجابة');
    return;
  }
  
  if (notes.length > 1000) {
    alert('الملاحظات يجب ألا تتجاوز 1000 حرف');
    return;
  }
  
  try {
    const responseData = {
      estimated_cost: parseFloat(cost),
      execution_date: executionDate || null,
      admin_response: notes.trim()
    };
    
    await logisticsStore.respondToRequest(requestId, responseData);
    alert('تم إرسال الاستجابة بنجاح\nسيتم إرسال إشعار للطالب');
    fetchRequests();
  } catch (err) {
    alert('حدث خطأ أثناء إرسال الاستجابة. الرجاء المحاولة مرة أخرى.');
  }
};

onMounted(() => {
  fetchRequests();
});
</script>

<style scoped>
/* Main Card */
.agricultural-card {
  border-radius: 16px;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
  overflow: hidden;
  background: #ffffff;
  border: 1px solid #fff3e0;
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

.info-badge {
  background: rgba(255, 255, 255, 0.2);
  padding: 8px 16px;
  border-radius: 20px;
  display: flex;
  align-items: center;
  gap: 8px;
  color: white;
  font-size: 0.9rem;
}

.agricultural-icon {
  font-size: 28px;
  color: #ffe0b2;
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

/* Filters */
.filters-container {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  margin-bottom: 25px;
  gap: 20px;
  flex-wrap: wrap;
}

.search-section {
  display: flex;
  gap: 15px;
  align-items: flex-end;
  flex: 1;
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
  border-color: #ff9800;
  outline: none;
}

.refresh-btn {
  padding: 10px 15px;
  background: #fff3e0;
  color: #f57c00;
  border: 2px solid #f57c00;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-size: 1rem;
}

.refresh-btn:hover {
  background: #ffb74d;
}

/* Stats Summary */
.stats-summary {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 15px;
  margin-bottom: 25px;
}

.stat-card {
  display: flex;
  align-items: center;
  gap: 15px;
  padding: 15px 20px;
  border-radius: 12px;
  border: 2px solid;
}

.stat-card i {
  font-size: 2rem;
}

.stat-content {
  display: flex;
  flex-direction: column;
}

.stat-value {
  font-size: 1.5rem;
  font-weight: 700;
}

.stat-label {
  font-size: 0.85rem;
  opacity: 0.8;
}

.stat-total {
  background: #fff3e0;
  border-color: #ff9800;
  color: #e65100;
}

.stat-pending {
  background: #fff9c4;
  border-color: #fbc02d;
  color: #f57f17;
}

.stat-responded {
  background: #e3f2fd;
  border-color: #2196f3;
  color: #1565c0;
}

.stat-completed {
  background: #e8f5e9;
  border-color: #4caf50;
  color: #2e7d32;
}

/* Loading, Error, Empty States */
.loading-container,
.error-container,
.empty-state {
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
  border-top: 4px solid #ff9800;
  border-radius: 50%;
  animation: spin 1s linear infinite;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.loading-text {
  margin-top: 15px;
  color: #757575;
  font-size: 1rem;
}

.error-icon {
  font-size: 3rem;
  color: #f44336;
  margin-bottom: 15px;
}

.error-text {
  color: #757575;
  font-size: 1rem;
  margin-bottom: 20px;
}

.retry-btn {
  padding: 10px 20px;
  background: #ff9800;
  color: white;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 600;
  transition: all 0.3s ease;
}

.retry-btn:hover {
  background: #f57c00;
}

.empty-icon {
  font-size: 4rem;
  color: #bdbdbd;
  margin-bottom: 20px;
}

.empty-state h4 {
  color: #424242;
  margin-bottom: 10px;
}

.empty-state p {
  color: #757575;
}

/* Requests Grid */
.requests-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
  gap: 25px;
}

/* Responsive */
@media (max-width: 1200px) {
  .requests-grid {
    grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  }
}

@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .filters-container {
    flex-direction: column;
    align-items: stretch;
  }
  
  .search-section {
    flex-direction: column;
  }
  
  .requests-grid {
    grid-template-columns: 1fr;
  }
  
  .stats-summary {
    grid-template-columns: 1fr;
  }
}

/* Pagination */
.pagination-container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  background: #fff3e0;
  border-top: 2px solid #ffe0b2;
  margin-top: 25px;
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
  border-color: #ff9800;
  background: #fff3e0;
  transform: translateY(-2px);
}

.pagination-btn.active {
  background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
  color: white;
  border-color: #ff9800;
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
</style>

<template>
  <div class="agricultural-card" dir="rtl">
    <div class="card-header agricultural-header">
      <div class="header-content">
        <div class="title-section">
          <i class="fas fa-shopping-basket agricultural-icon"></i>
          <h3 class="card-title">سجل الطلبات</h3>
        </div>
        <div class="info-badge">
          <i class="fas fa-info-circle"></i>
          <span>جميع طلبات الشراء من التطبيق</span>
        </div>
      </div>
    </div>

    <div class="card-body agricultural-body">
      <!-- Filters -->
      <div class="filters-container">
        <div class="search-section">
          <div class="filter-group">
            <label class="filter-label">الحالة</label>
            <select class="filter-select" v-model="statusFilter" @change="fetchOrders">
              <option value="">جميع الحالات</option>
              <option value="pending">قيد الانتظار</option>
              <option value="confirmed">مؤكد</option>
              <option value="processing">قيد التجهيز</option>
              <option value="shipped">قيد التوصيل</option>
              <option value="delivered">تم التوصيل</option>
              <option value="completed">مكتمل</option>
              <option value="cancelled">ملغي</option>
            </select>
          </div>
          <button class="refresh-btn" @click="fetchOrders" title="تحديث">
            <i class="fas fa-sync-alt"></i>
          </button>
        </div>
      </div>

      <!-- Stats Summary -->
      <div class="stats-summary" v-if="!loading">
        <div class="stat-card stat-total">
          <i class="fas fa-shopping-basket"></i>
          <div class="stat-content">
            <span class="stat-value">{{ totalOrders }}</span>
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
        <div class="stat-card stat-completed">
          <i class="fas fa-check-circle"></i>
          <div class="stat-content">
            <span class="stat-value">{{ completedCount }}</span>
            <span class="stat-label">مكتمل</span>
          </div>
        </div>
        <div class="stat-card stat-revenue">
          <i class="fas fa-coins"></i>
          <div class="stat-content">
            <span class="stat-value">{{ totalRevenue }} ريال</span>
            <span class="stat-label">إجمالي المبيعات</span>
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
        <button class="retry-btn" @click="fetchOrders">
          <i class="fas fa-redo"></i>
          إعادة المحاولة
        </button>
      </div>

      <!-- Empty State -->
      <div v-else-if="orders.length === 0" class="empty-state">
        <i class="fas fa-inbox empty-icon"></i>
        <h4>لا توجد طلبات</h4>
        <p>لم يتم العثور على طلبات بالمعايير المحددة</p>
      </div>

      <!-- Orders Grid -->
      <div v-else class="orders-grid">
        <OrderCard
          v-for="order in orders"
          :key="order.id"
          :order="order"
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
import { useOrdersStore } from '@/stores/orders';
import { ref, onMounted, computed } from 'vue';
import OrderCard from './OrderCard.vue';

const ordersStore = useOrdersStore();
const statusFilter = ref('');
const pagination = ref(null);
const currentPage = ref(1);

const orders = computed(() => ordersStore.allOrders);
const loading = computed(() => ordersStore.isLoading);
const error = computed(() => ordersStore.getError);

// Stats
const totalOrders = computed(() => orders.value.length);

const pendingCount = computed(() => 
  orders.value.filter(o => o.status === 'pending').length
);

const completedCount = computed(() => 
  orders.value.filter(o => ['completed', 'delivered'].includes(o.status)).length
);

const totalRevenue = computed(() => {
  return orders.value
    .filter(o => ['completed', 'delivered'].includes(o.status))
    .reduce((sum, order) => sum + parseFloat(order.total_price || 0), 0)
    .toFixed(2);
});

const fetchOrders = async () => {
  try {
    const response = await ordersStore.fetchOrders({
      status: statusFilter.value,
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
    console.error('Error fetching orders:', err);
  }
};

const changePage = (page) => {
  if (page >= 1 && pagination.value && page <= pagination.value.last_page) {
    currentPage.value = page;
    fetchOrders();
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

onMounted(() => {
  fetchOrders();
});
</script>

<style scoped>
/* Main Card */
.agricultural-card {
  border-radius: 16px;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
  overflow: hidden;
  background: #ffffff;
  border: 1px solid #e3f2fd;
}

.agricultural-header {
  background: linear-gradient(135deg, #1976d2 0%, #2196f3 100%);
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
  color: #bbdefb;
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
  min-width: 180px;
  transition: all 0.3s ease;
}

.filter-select:focus {
  border-color: #2196f3;
  outline: none;
}

.refresh-btn {
  padding: 10px 15px;
  background: #e3f2fd;
  color: #1976d2;
  border: 2px solid #bbdefb;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-size: 1rem;
}

.refresh-btn:hover {
  background: #bbdefb;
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
  background: #e3f2fd;
  border-color: #2196f3;
  color: #1565c0;
}

.stat-pending {
  background: #fff3e0;
  border-color: #ff9800;
  color: #e65100;
}

.stat-completed {
  background: #e8f5e9;
  border-color: #4caf50;
  color: #2e7d32;
}

.stat-revenue {
  background: #f3e5f5;
  border-color: #9c27b0;
  color: #6a1b9a;
}

/* Loading State */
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
  border-top: 4px solid #2196f3;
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

/* Error State */
.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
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
  background: #2196f3;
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
  background: #1976d2;
}

/* Empty State */
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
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

/* Orders Grid */
.orders-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
  gap: 25px;
}

/* Responsive */
@media (max-width: 1200px) {
  .orders-grid {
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
  
  .orders-grid {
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
  background: #e3f2fd;
  border-top: 2px solid #bbdefb;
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
  border-color: #2196f3;
  background: #e3f2fd;
  transform: translateY(-2px);
}

.pagination-btn.active {
  background: linear-gradient(135deg, #2196f3 0%, #42a5f5 100%);
  color: white;
  border-color: #2196f3;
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

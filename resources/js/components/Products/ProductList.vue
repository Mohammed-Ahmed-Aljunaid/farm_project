<template>
  <div class="agricultural-card" dir="rtl">
    <div class="card-header agricultural-header">
      <div class="header-content">
        <div class="title-section">
          <i class="fas fa-apple-alt agricultural-icon"></i>
          <h3 class="card-title">مراجعة طلبات المنتجات</h3>
        </div>
        <div class="info-badge">
          <i class="fas fa-info-circle"></i>
          <span>المنتجات المرسلة من التطبيق - للمراجعة والموافقة</span>
        </div>
      </div>
    </div>

    <div class="card-body agricultural-body">
      <!-- Filters -->
      <div class="filters-container">
        <div class="search-section">
          <div class="search-box">
            <input
              type="text"
              class="search-input"
              v-model="searchQuery"
              @keyup.enter="fetchProducts"
              placeholder="بحث عن منتج..."
            >
            <button class="search-btn" @click="fetchProducts">
              <i class="fas fa-search"></i>
            </button>
          </div>
        </div>

        <div class="filter-section">
          <div class="filter-group">
            <label class="filter-label">الحالة</label>
            <select class="filter-select" v-model="statusFilter" @change="fetchProducts">
              <option value="">جميع الحالات</option>
              <option value="pending">بانتظار الموافقة</option>
              <option value="approved">مقبول</option>
              <option value="rejected">مرفوض</option>
            </select>
          </div>
          <div class="filter-group">
            <label class="filter-label">النوع</label>
            <select class="filter-select" v-model="typeFilter" @change="fetchProducts">
              <option value="">جميع الأنواع</option>
              <option value="vegetables">خضروات</option>
              <option value="fruits">فواكه</option>
              <option value="dates">تمور</option>
              <option value="grains">حبوب</option>
            </select>
          </div>
          <button class="refresh-btn" @click="fetchProducts" title="تحديث">
            <i class="fas fa-sync-alt"></i>
          </button>
        </div>
      </div>

      <!-- Stats Summary -->
      <div class="stats-summary" v-if="!loading">
        <div class="stat-card stat-pending">
          <i class="fas fa-clock"></i>
          <div class="stat-content">
            <span class="stat-value">{{ pendingCount }}</span>
            <span class="stat-label">بانتظار المراجعة</span>
          </div>
        </div>
        <div class="stat-card stat-approved">
          <i class="fas fa-check-circle"></i>
          <div class="stat-content">
            <span class="stat-value">{{ approvedCount }}</span>
            <span class="stat-label">تمت الموافقة</span>
          </div>
        </div>
        <div class="stat-card stat-rejected">
          <i class="fas fa-times-circle"></i>
          <div class="stat-content">
            <span class="stat-value">{{ rejectedCount }}</span>
            <span class="stat-label">مرفوض</span>
          </div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="loading-container">
        <div class="spinner">
          <div class="spinner-circle"></div>
        </div>
        <p class="loading-text">جاري تحميل المنتجات...</p>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="error-container">
        <i class="fas fa-exclamation-triangle error-icon"></i>
        <p class="error-text">{{ error }}</p>
        <button class="retry-btn" @click="fetchProducts">
          <i class="fas fa-redo"></i>
          إعادة المحاولة
        </button>
      </div>

      <!-- Empty State -->
      <div v-else-if="products.length === 0" class="empty-state">
        <i class="fas fa-inbox empty-icon"></i>
        <h4>لا توجد منتجات</h4>
        <p>لم يتم العثور على منتجات بالمعايير المحددة</p>
      </div>

      <!-- Products Grid -->
      <div v-else class="products-grid">
        <ProductCard
          v-for="product in products"
          :key="product.id"
          :product="product"
          @approve="handleApprove"
          @reject="openRejectDialog"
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
          صفحة {{ currentPage }} من {{ pagination.last_page }} ({{ pagination.total }} منتج)
        </div>
      </div>
    </div>

    <!-- Reject Dialog -->
    <RejectDialog
      modal-id="rejectProductModal"
      :product="selectedProduct"
      @confirm="handleRejectConfirm"
    />
  </div>
</template>

<script setup>
import { useProductsStore } from '@/stores/products';
import { ref, onMounted, computed } from 'vue';
import ProductCard from './ProductCard.vue';
import RejectDialog from './RejectDialog.vue';
import { Modal } from 'bootstrap';

const productsStore = useProductsStore();
const searchQuery = ref('');
const statusFilter = ref('pending'); // Default to pending
const typeFilter = ref('');
const selectedProduct = ref(null);
const pagination = ref(null);
const currentPage = ref(1);

// Computed properties from store
const products = computed(() => productsStore.allProducts);
const loading = computed(() => productsStore.isLoading);
const error = computed(() => productsStore.getError);

// Stats
const pendingCount = computed(() => 
  products.value.filter(p => p.status === 'pending').length
);
const approvedCount = computed(() => 
  products.value.filter(p => p.status === 'approved').length
);
const rejectedCount = computed(() => 
  products.value.filter(p => p.status === 'rejected').length
);

const fetchProducts = async () => {
  try {
    const response = await productsStore.fetchProducts({
      search: searchQuery.value,
      status: statusFilter.value,
      type: typeFilter.value,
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
    console.error('Error fetching products:', err);
  }
};

const changePage = (page) => {
  if (page >= 1 && pagination.value && page <= pagination.value.last_page) {
    currentPage.value = page;
    fetchProducts();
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

const handleApprove = async (productId) => {
  if (confirm('هل أنت متأكد من قبول هذا المنتج؟\nسيتم إضافته للمتجر وإرسال إشعار للمزارع.')) {
    try {
      await productsStore.approveProduct(productId);
      
      // Show success message
      showNotification('success', 'تمت الموافقة على المنتج بنجاح', 'سيتم إرسال إشعار للمزارع');
      
      // Refresh products
      fetchProducts();
    } catch (err) {
      showNotification('error', 'حدث خطأ', 'فشل في قبول المنتج. الرجاء المحاولة مرة أخرى.');
    }
  }
};

const openRejectDialog = (productId) => {
  const product = products.value.find(p => p.id === productId);
  selectedProduct.value = product;
  
  const modal = new Modal(document.getElementById('rejectProductModal'));
  modal.show();
};

const handleRejectConfirm = async (reason) => {
  if (!selectedProduct.value) return;
  
  try {
    await productsStore.rejectProduct(selectedProduct.value.id, reason);
    
    // Close modal
    const modal = Modal.getInstance(document.getElementById('rejectProductModal'));
    if (modal) modal.hide();
    
    // Show success message
    showNotification('success', 'تم رفض المنتج', 'سيتم إرسال إشعار للمزارع بسبب الرفض');
    
    // Refresh products
    fetchProducts();
    
    // Clear selected product
    selectedProduct.value = null;
  } catch (err) {
    showNotification('error', 'حدث خطأ', 'فشل في رفض المنتج. الرجاء المحاولة مرة أخرى.');
  }
};

const showNotification = (type, title, message) => {
  // Simple alert for now - can be replaced with toast notification library
  alert(`${title}\n${message}`);
};

onMounted(() => {
  fetchProducts();
});
</script>

<style scoped>
/* Main Card */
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
  flex: 1;
  min-width: 250px;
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
  align-items: flex-end;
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
}

.refresh-btn {
  padding: 10px 15px;
  background: #e8f5e9;
  color: #2e7d32;
  border: 2px solid #c8e6c9;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-size: 1rem;
}

.refresh-btn:hover {
  background: #c8e6c9;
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

.stat-pending {
  background: #fff3e0;
  border-color: #ff9800;
  color: #e65100;
}

.stat-approved {
  background: #e8f5e9;
  border-color: #4caf50;
  color: #2e7d32;
}

.stat-rejected {
  background: #ffebee;
  border-color: #f44336;
  color: #c62828;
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
  background: #4caf50;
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
  background: #388e3c;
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

/* Products Grid */
.products-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
  gap: 25px;
}

/* Responsive */
@media (max-width: 1200px) {
  .products-grid {
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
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
  
  .filter-section {
    flex-wrap: wrap;
  }
  
  .products-grid {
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
  background: #f9fbe7;
  border-top: 2px solid #e8f5e9;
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
</style>

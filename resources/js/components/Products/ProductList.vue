<template>
  <div class="agricultural-card" dir="rtl">
    <div class="card-header agricultural-header">
      <div class="header-content">
        <div class="title-section">
          <i class="fas fa-apple-alt agricultural-icon"></i>
          <h3 class="card-title">مراجعة المنتجات</h3>
        </div>
        <div class="info-badge">
          <i class="fas fa-info-circle"></i>
          <span>المنتجات المضافة من التطبيق - للمراجعة والموافقة فقط</span>
        </div>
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
              <option value="">جميع الانواع</option>
              <option value="vegetables">خضروات</option>
              <option value="fruits">فواكه</option>
              <option value="dates">تمور</option>
            </select>
           </div>
        </div>
      </div>

      <div v-if="loading" class="loading-container">
        <div class="spinner">
          <div class="spinner-circle"></div>
        </div>
        <p class="loading-text">جاري تحميل المنتجات...</p>
      </div>

      <div v-else-if="error" class="error-container">
        <i class="fas fa-exclamation-triangle error-icon"></i>
        <p class="error-text">{{ error }}</p>
      </div>

      <div v-else class="table-container">
        <table class="agricultural-table">
          <thead>
            <tr>
              <th>#</th>
              <th>المنتج والمزارع</th>
              <th>السعر / الكمية</th>
              <th>النوع</th>
              <th>الحالة</th>
              <th>الإجراءات</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(product, index) in products" :key="product.id">
              <td class="index-cell">{{ index + 1 }}</td>
              <td class="user-cell">
                <div class="user-info">
                  <div class="user-avatar product-avatar">
                   <!-- Fallback icon if no image -->
                    <i class="fas fa-leaf"></i>
                  </div>
                  <div class="user-details">
                    <div class="user-name">{{ product.name }}</div>
                    <div class="user-meta">المزارع: {{ product.seller_id }}</div> 
                    <div class="user-meta text-xs text-gray-400">{{ product.sales_method === 'auction' ? 'مزاد علني' : 'بيع مباشر' }}</div>
                  </div>
                </div>
              </td>
              <td class="contact-cell">
                 <div class="contact-info">
                    <div class="contact-item">
                      <i class="fas fa-tag"></i>
                      <span>{{ product.price }} ريال</span>
                    </div>
                    <div class="contact-item">
                      <i class="fas fa-balance-scale"></i>
                      <span>{{ product.quantity }} {{ product.unit }}</span>
                    </div>
                  </div>
              </td>
              <td class="role-cell">
                 <div class="role-container">
                   <span class="role-badge" :style="{ backgroundColor: '#795548', color: 'white' }">
                     {{ product.type }}
                   </span>
                 </div>
              </td>
              <td class="status-cell">
                <div class="status-indicator">
                   <div class="status-dot" :class="{ 
                       'active': product.status === 'approved',
                       'pending': product.status === 'pending',
                       'rejected': product.status === 'rejected'
                   }"></div>
                   <span class="status-text">{{ getStatusLabel(product.status) }}</span>
                </div>
              </td>
              <td class="actions-cell">
                <div class="actions-menu">
                  <button v-if="product.status === 'pending'" class="action-btn toggle-btn active" @click="approveProduct(product.id)" title="قبول">
                    <i class="fas fa-check"></i>
                  </button>
                  <button v-if="product.status === 'pending'" class="action-btn delete-btn" @click="rejectProduct(product.id)" title="رفض">
                    <i class="fas fa-times"></i>
                  </button>
                  
                  <button class="action-btn view-btn" @click="openDetailsModal(product)" title="التفاصيل">
                      <i class="fas fa-eye"></i>
                    </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- Product Details Modal -->
    <ProductDetails
      :product="selectedProduct"
      modal-id="productDetailsModal"
      :can-edit="false"
      :can-delete="false"
    />
  </div>
</template>

<script setup>
import { useProductsStore } from '@/stores/products';
import { ref, onMounted, computed } from 'vue';
import ProductDetails from './ProductDetails.vue';
import { Modal } from 'bootstrap';

const productsStore = useProductsStore();
const searchQuery = ref('');
const statusFilter = ref('');
const typeFilter = ref('');
const selectedProduct = ref(null);

// Computed properties from store
const products = computed(() => productsStore.allProducts);
const loading = computed(() => productsStore.isLoading);
const error = computed(() => productsStore.getError);

const fetchProducts = () => {
    productsStore.fetchProducts({
        search: searchQuery.value,
        status: statusFilter.value,
        type: typeFilter.value
    });
};

const approveProduct = async (id) => {
    if(confirm('هل أنت متأكد من قبول هذا المنتج؟')) {
        try {
            await productsStore.approveProduct(id);
            alert('تم قبول المنتج بنجاح');
            fetchProducts();
        } catch (err) {
            alert('حدث خطأ أثناء قبول المنتج');
        }
    }
};

const rejectProduct = async (id) => {
    const reason = prompt('الرجاء إدخال سبب الرفض:');
    if (reason && reason.trim()) {
        try {
            await productsStore.rejectProduct(id, reason);
            alert('تم رفض المنتج');
            fetchProducts();
        } catch (err) {
            alert('حدث خطأ أثناء رفض المنتج');
        }
    }
};

// Keep old method for backward compatibility
const updateStatus = async (id, status) => {
    if(confirm('هل أنت متأكد من تغيير حالة المنتج؟')) {
        await productsStore.updateStatus(id, status);
    }
};

const getStatusLabel = (status) => {
    const labels = {
        'pending': 'بانتظار الموافقة',
        'approved': 'مقبول',
        'rejected': 'مرفوض'
    };
    return labels[status] || status;
};

const openDetailsModal = async (product) => {
  // Fetch full product details
  await productsStore.fetchProduct(product.id);
  selectedProduct.value = productsStore.getProduct;
  const modal = new Modal(document.getElementById('productDetailsModal'));
  modal.show();
};

onMounted(() => {
    fetchProducts();
});
</script>

<style scoped>
/* Copied and adapted from UserList.vue for consistency */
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

.user-cell {
  width: 250px;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.product-avatar {
    background: linear-gradient(135deg, #FFB74D 0%, #FF9800 100%); 
}

.user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 18px;
}

.user-details {
  display: flex;
  flex-direction: column;
}

.user-name {
  font-weight: 600;
  color: #212121;
  font-size: 0.95rem;
}

.user-meta {
  font-size: 0.8rem;
  color: #757575;
}

.contact-info {
    display: flex;
    flex-direction: column;
    gap: 6px;
}

.contact-item {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 0.9rem;
    color: #424242;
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
    background-color: #bdbdbd;
}

.status-dot.active { background-color: #4caf50; }
.status-dot.pending { background-color: #ff9800; }
.status-dot.rejected { background-color: #f44336; }

.status-text {
    font-size: 0.9rem;
    font-weight: 500;
    color: #616161;
}

.actions-menu {
    display: flex;
    gap: 5px;
}

.action-btn {
    width: 32px;
    height: 32px;
    border-radius: 6px;
    border: none;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.2s;
}

.toggle-btn { background: #e8f5e9; color: #2e7d32; }
.toggle-btn:hover { background: #c8e6c9; }

.delete-btn { background: #ffebee; color: #c62828; }
.delete-btn:hover { background: #ffcdd2; }

.view-btn { background: #e3f2fd; color: #1565c0; }
.view-btn:hover { background: #bbdefb; }

.role-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 600;
    text-align: center;
    min-width: 80px;
}
</style>

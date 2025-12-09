<template>
  <div class="agricultural-card" dir="rtl">
    <div class="card-header agricultural-header">
      <div class="header-content">
        <div class="title-section">
          <i class="fas fa-shopping-basket agricultural-icon"></i>
          <h3 class="card-title">سجل الطلبات</h3>
        </div>
      </div>
    </div>

    <div class="card-body agricultural-body">
      <div v-if="loading" class="loading-container">
        <div class="spinner">
          <div class="spinner-circle"></div>
        </div>
        <p class="loading-text">جاري تحميل الطلبات...</p>
      </div>

      <div v-else-if="error" class="error-container">
        <i class="fas fa-exclamation-triangle error-icon"></i>
        <p class="error-text">{{ error }}</p>
      </div>

      <div v-else class="table-container">
        <table class="agricultural-table">
          <thead>
            <tr>
              <th>رقم الطلب</th>
              <th>المشتري</th>
              <th>تفاصيل الشراء</th>
              <th>الإجمالي</th>
              <th>الحالة</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="order in orders" :key="order.id">
              <td class="index-cell">#{{ order.id }}</td>
              <td class="user-cell">
                 <div class="user-info">
                   <div class="user-avatar order-avatar">
                     <i class="fas fa-user-circle"></i>
                   </div>
                   <div class="user-details">
                     <div class="user-name">User ID: {{ order.buyer_id }}</div>
                   </div>
                 </div>
              </td>
              <td>
                 <div class="user-name">Product ID: {{ order.product_id }}</div>
                 <div class="user-meta">Quantity: {{ order.quantity }}</div>
              </td>
              <td class="contact-cell">
                 <span class="text-green-600 font-bold">{{ order.total_price }} ريال</span>
              </td>
              <td class="status-cell">
                <span class="role-badge" :style="{ backgroundColor: '#0288d1', color: 'white' }">
                    {{ order.status }}
                </span>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useOrdersStore } from '@/stores/orders';
import { ref, onMounted, computed } from 'vue';

const ordersStore = useOrdersStore();

const orders = computed(() => ordersStore.allOrders);
const loading = computed(() => ordersStore.isLoading);
const error = computed(() => ordersStore.getError);

onMounted(() => {
    ordersStore.fetchOrders();
});
</script>

<style scoped>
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

.order-avatar {
    background: linear-gradient(135deg, #42A5F5 0%, #2196F3 100%);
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

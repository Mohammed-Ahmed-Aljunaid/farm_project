<template>
  <div class="order-card" dir="rtl">
    <!-- Order Header -->
    <div class="order-header">
      <div class="order-number">
        <i class="fas fa-shopping-basket"></i>
        <span>طلب #{{ order.id }}</span>
      </div>
      <div class="order-date">
        <i class="fas fa-calendar-alt"></i>
        <span>{{ formatDate(order.created_at) }}</span>
      </div>
    </div>

    <!-- Product Section -->
    <div class="product-section">
      <div class="product-image-container">
        <img 
          :src="productImage" 
          :alt="productName"
          class="product-image"
          @error="handleImageError"
        >
      </div>
      <div class="product-info">
        <h4 class="product-name">{{ productName }}</h4>
        <div class="product-details">
          <div class="detail-row">
            <i class="fas fa-balance-scale"></i>
            <span>{{ order.quantity }} {{ productUnit }}</span>
          </div>
          <div class="detail-row">
            <i class="fas fa-tag"></i>
            <span>{{ pricePerUnit }} ريال / {{ productUnit }}</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Total Price -->
    <div class="total-section">
      <span class="total-label">الإجمالي:</span>
      <span class="total-amount">{{ order.total_price }} ريال</span>
    </div>

    <!-- Buyer Section -->
    <div class="person-section buyer-section">
      <div class="section-header">
        <i class="fas fa-user"></i>
        <span>المشتري</span>
      </div>
      <div class="person-info">
        <div class="person-avatar buyer-avatar">
          <i class="fas fa-shopping-cart"></i>
        </div>
        <div class="person-details">
          <div class="person-name">{{ buyerName }}</div>
          <div class="person-phone">
            <i class="fas fa-phone"></i>
            {{ buyerPhone }}
          </div>
        </div>
      </div>
    </div>

    <!-- Farmer Section -->
    <div class="person-section farmer-section">
      <div class="section-header">
        <i class="fas fa-user-tie"></i>
        <span>المزارع / البائع</span>
      </div>
      <div class="person-info">
        <div class="person-avatar farmer-avatar">
          <i class="fas fa-tractor"></i>
        </div>
        <div class="person-details">
          <div class="person-name">{{ farmerName }}</div>
          <div class="person-phone">
            <i class="fas fa-phone"></i>
            {{ farmerPhone }}
          </div>
        </div>
      </div>
    </div>

    <!-- Delivery Info -->
    <div class="delivery-section" v-if="order.delivery_method">
      <div class="delivery-item">
        <i class="fas fa-truck"></i>
        <span>{{ getDeliveryMethodLabel(order.delivery_method) }}</span>
      </div>
      <div class="delivery-item" v-if="order.contact_seller">
        <i class="fas fa-handshake"></i>
        <span>التواصل المباشر مع البائع</span>
      </div>
    </div>

    <!-- Status -->
    <div class="status-section">
      <div class="status-badge" :class="`status-${order.status}`">
        <i :class="getStatusIcon(order.status)"></i>
        <span>{{ getStatusLabel(order.status) }}</span>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed, ref } from 'vue';

const props = defineProps({
  order: {
    type: Object,
    required: true
  }
});

const imageError = ref(false);

// Computed properties
const productImage = computed(() => {
  if (imageError.value) {
    return '/images/default-product.jpg';
  }
  
  const product = props.order.product;
  if (product?.media && product.media.length > 0) {
    return product.media[0].original_url;
  }
  if (product?.image_url) {
    return product.image_url;
  }
  return '/images/default-product.jpg';
});

const productName = computed(() => {
  return props.order.product?.name || `منتج #${props.order.product_id}`;
});

const productUnit = computed(() => {
  return props.order.product?.unit || 'كجم';
});

const pricePerUnit = computed(() => {
  if (props.order.quantity && props.order.total_price) {
    return (props.order.total_price / props.order.quantity).toFixed(2);
  }
  return '0';
});

const buyerName = computed(() => {
  return props.order.buyer?.name || `مشتري #${props.order.buyer_id}`;
});

const buyerPhone = computed(() => {
  return props.order.buyer?.phone || 'غير متوفر';
});

const farmerName = computed(() => {
  const seller = props.order.product?.seller;
  return seller?.name || `مزارع #${props.order.product?.seller_id}`;
});

const farmerPhone = computed(() => {
  const seller = props.order.product?.seller;
  return seller?.phone || 'غير متوفر';
});

// Methods
const handleImageError = () => {
  imageError.value = true;
};

const getDeliveryMethodLabel = (method) => {
  const labels = {
    'logistics': 'توصيل عبر الخدمات اللوجستية',
    'pickup': 'استلام من المزرعة',
    'direct': 'توصيل مباشر'
  };
  return labels[method] || method;
};

const getStatusLabel = (status) => {
  const labels = {
    'pending': 'قيد الانتظار',
    'confirmed': 'مؤكد',
    'processing': 'قيد التجهيز',
    'shipped': 'قيد التوصيل',
    'delivered': 'تم التوصيل',
    'cancelled': 'ملغي',
    'completed': 'مكتمل'
  };
  return labels[status] || status;
};

const getStatusIcon = (status) => {
  const icons = {
    'pending': 'fas fa-clock',
    'confirmed': 'fas fa-check',
    'processing': 'fas fa-cog fa-spin',
    'shipped': 'fas fa-truck',
    'delivered': 'fas fa-check-circle',
    'cancelled': 'fas fa-times-circle',
    'completed': 'fas fa-check-double'
  };
  return icons[status] || 'fas fa-info-circle';
};

const formatDate = (date) => {
  if (!date) return '';
  const d = new Date(date);
  return d.toLocaleDateString('ar-SA', { 
    year: 'numeric', 
    month: 'long', 
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  });
};
</script>

<style scoped>
.order-card {
  background: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  border: 2px solid #e3f2fd;
  transition: all 0.3s ease;
}

.order-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 30px rgba(33, 150, 243, 0.15);
  border-color: #2196f3;
}

/* Order Header */
.order-header {
  background: linear-gradient(135deg, #1976d2 0%, #2196f3 100%);
  padding: 15px 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  color: white;
}

.order-number {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 700;
  font-size: 1.1rem;
}

.order-date {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 0.9rem;
  opacity: 0.95;
}

/* Product Section */
.product-section {
  display: flex;
  gap: 15px;
  padding: 20px;
  border-bottom: 2px solid #f5f5f5;
}

.product-image-container {
  width: 100px;
  height: 100px;
  border-radius: 12px;
  overflow: hidden;
  flex-shrink: 0;
  background: #f5f5f5;
}

.product-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.product-info {
  flex: 1;
}

.product-name {
  font-size: 1.1rem;
  font-weight: 700;
  color: #212121;
  margin: 0 0 10px 0;
}

.product-details {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.detail-row {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #616161;
  font-size: 0.95rem;
}

.detail-row i {
  color: #1976d2;
  width: 20px;
}

/* Total Section */
.total-section {
  padding: 15px 20px;
  background: #e3f2fd;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 2px solid #f5f5f5;
}

.total-label {
  font-size: 1rem;
  color: #424242;
  font-weight: 600;
}

.total-amount {
  font-size: 1.3rem;
  font-weight: 700;
  color: #1976d2;
}

/* Person Section */
.person-section {
  padding: 15px 20px;
  border-bottom: 2px solid #f5f5f5;
}

.section-header {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 0.9rem;
  font-weight: 600;
  color: #616161;
  margin-bottom: 12px;
}

.person-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.person-avatar {
  width: 45px;
  height: 45px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 1.2rem;
  flex-shrink: 0;
}

.buyer-avatar {
  background: linear-gradient(135deg, #42a5f5 0%, #2196f3 100%);
}

.farmer-avatar {
  background: linear-gradient(135deg, #66bb6a 0%, #4caf50 100%);
}

.person-details {
  flex: 1;
}

.person-name {
  font-weight: 600;
  color: #212121;
  font-size: 1rem;
  margin-bottom: 4px;
}

.person-phone {
  display: flex;
  align-items: center;
  gap: 6px;
  color: #616161;
  font-size: 0.9rem;
}

.person-phone i {
  color: #1976d2;
}

/* Delivery Section */
.delivery-section {
  padding: 15px 20px;
  background: #fff3e0;
  display: flex;
  flex-direction: column;
  gap: 8px;
  border-bottom: 2px solid #f5f5f5;
}

.delivery-item {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #e65100;
  font-size: 0.9rem;
  font-weight: 500;
}

.delivery-item i {
  width: 20px;
}

/* Status Section */
.status-section {
  padding: 15px 20px;
}

.status-badge {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 12px;
  border-radius: 10px;
  font-weight: 600;
  font-size: 1rem;
}

.status-pending {
  background: #fff3e0;
  color: #e65100;
  border: 2px solid #ffb74d;
}

.status-confirmed {
  background: #e8f5e9;
  color: #2e7d32;
  border: 2px solid #66bb6a;
}

.status-processing {
  background: #e3f2fd;
  color: #1565c0;
  border: 2px solid #42a5f5;
}

.status-shipped {
  background: #f3e5f5;
  color: #6a1b9a;
  border: 2px solid #ab47bc;
}

.status-delivered,
.status-completed {
  background: #e8f5e9;
  color: #1b5e20;
  border: 2px solid #4caf50;
}

.status-cancelled {
  background: #ffebee;
  color: #c62828;
  border: 2px solid #ef5350;
}

/* Responsive */
@media (max-width: 768px) {
  .product-section {
    flex-direction: column;
  }
  
  .product-image-container {
    width: 100%;
    height: 200px;
  }
}
</style>

<template>
  <div class="product-card" dir="rtl">
    <!-- Product Image -->
    <div class="product-image-container">
      <img 
        :src="productImage" 
        :alt="product.name"
        class="product-image"
        @error="handleImageError"
      >
      <div class="product-badge" :class="`badge-${product.type}`">
        {{ getTypeLabel(product.type) }}
      </div>
      <div class="product-method-badge" :class="product.sales_method === 'auction' ? 'badge-auction' : 'badge-store'">
        {{ product.sales_method === 'auction' ? '🔨 مزاد' : '🏪 متجر' }}
      </div>
    </div>

    <!-- Product Info -->
    <div class="product-content">
      <!-- Product Name & Description -->
      <div class="product-header">
        <h3 class="product-name">{{ product.name }}</h3>
        <p class="product-description" v-if="product.description">
          {{ product.description }}
        </p>
      </div>

      <!-- Product Details Grid -->
      <div class="product-details-grid">
        <div class="detail-item">
          <i class="fas fa-balance-scale detail-icon"></i>
          <div class="detail-content">
            <span class="detail-label">الكمية</span>
            <span class="detail-value">{{ product.quantity }} {{ product.unit }}</span>
          </div>
        </div>

        <div class="detail-item">
          <i class="fas fa-tag detail-icon"></i>
          <div class="detail-content">
            <span class="detail-label">{{ product.sales_method === 'auction' ? 'الحد الأدنى' : 'السعر' }}</span>
            <span class="detail-value">{{ getPrice }} ريال</span>
          </div>
        </div>

        <div class="detail-item">
          <i class="fas fa-map-marker-alt detail-icon"></i>
          <div class="detail-content">
            <span class="detail-label">الموقع</span>
            <span class="detail-value">{{ product.location }}</span>
          </div>
        </div>

        <div class="detail-item" v-if="product.land_area">
          <i class="fas fa-seedling detail-icon"></i>
          <div class="detail-content">
            <span class="detail-label">مساحة الأرض</span>
            <span class="detail-value">{{ product.land_area }} م²</span>
          </div>
        </div>
      </div>

      <!-- Auction Info (if applicable) -->
      <div v-if="product.sales_method === 'auction' && product.auction_end" class="auction-info">
        <i class="fas fa-clock"></i>
        <span>ينتهي المزاد: {{ formatDate(product.auction_end) }}</span>
      </div>

      <!-- Farmer Info -->
      <div class="farmer-section">
        <div class="farmer-header">
          <i class="fas fa-user-tie"></i>
          <span>معلومات المزارع</span>
        </div>
        <div class="farmer-info">
          <div class="farmer-avatar">
            <i class="fas fa-user"></i>
          </div>
          <div class="farmer-details">
            <div class="farmer-name">{{ farmerName }}</div>
            <div class="farmer-phone">
              <i class="fas fa-phone"></i>
              {{ farmerPhone }}
            </div>
          </div>
        </div>
      </div>

      <!-- Request Date -->
      <div class="request-date">
        <i class="fas fa-calendar-alt"></i>
        <span>تاريخ الطلب: {{ formatDate(product.created_at) }}</span>
      </div>

      <!-- Action Buttons -->
      <div class="action-buttons" v-if="product.status === 'pending'">
        <button class="btn-approve" @click="handleApprove" :disabled="loading">
          <i class="fas fa-check-circle"></i>
          <span>قبول المنتج</span>
        </button>
        <button class="btn-reject" @click="handleReject" :disabled="loading">
          <i class="fas fa-times-circle"></i>
          <span>رفض المنتج</span>
        </button>
      </div>

      <!-- Status Badge (for approved/rejected) -->
      <div v-else class="status-badge-large" :class="`status-${product.status}`">
        <i :class="getStatusIcon(product.status)"></i>
        <span>{{ getStatusLabel(product.status) }}</span>
        <div v-if="product.rejection_reason && product.status === 'rejected'" class="rejection-reason">
          <small>السبب: {{ product.rejection_reason }}</small>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed, ref } from 'vue';

const props = defineProps({
  product: {
    type: Object,
    required: true
  }
});

const emit = defineEmits(['approve', 'reject']);

const loading = ref(false);
const imageError = ref(false);

// Computed properties
const productImage = computed(() => {
  if (imageError.value) {
    return '/images/default-product.jpg';
  }
  // Check if product has media from Spatie
  if (props.product.media && props.product.media.length > 0) {
    return props.product.media[0].original_url;
  }
  // Fallback to image_url if exists
  if (props.product.image_url) {
    return props.product.image_url;
  }
  return '/images/default-product.jpg';
});

const farmerName = computed(() => {
  return props.product.seller?.name || `مزارع #${props.product.seller_id}`;
});

const farmerPhone = computed(() => {
  return props.product.seller?.phone || 'غير متوفر';
});

const getPrice = computed(() => {
  if (props.product.sales_method === 'auction') {
    return props.product.min_bid || 0;
  }
  return props.product.price || 0;
});

// Methods
const handleImageError = () => {
  imageError.value = true;
};

const handleApprove = () => {
  emit('approve', props.product.id);
};

const handleReject = () => {
  emit('reject', props.product.id);
};

const getTypeLabel = (type) => {
  const labels = {
    'vegetables': '🥬 خضروات',
    'fruits': '🍎 فواكه',
    'dates': '🌴 تمور',
    'grains': '🌾 حبوب'
  };
  return labels[type] || type;
};

const getStatusLabel = (status) => {
  const labels = {
    'pending': 'بانتظار المراجعة',
    'approved': 'تمت الموافقة',
    'rejected': 'مرفوض'
  };
  return labels[status] || status;
};

const getStatusIcon = (status) => {
  const icons = {
    'approved': 'fas fa-check-circle',
    'rejected': 'fas fa-times-circle',
    'pending': 'fas fa-clock'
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
.product-card {
  background: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
  border: 2px solid #e8f5e9;
  height: 100%;
  display: flex;
  flex-direction: column;
}

.product-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 30px rgba(46, 125, 50, 0.15);
  border-color: #4caf50;
}

/* Product Image */
.product-image-container {
  position: relative;
  width: 100%;
  height: 220px;
  overflow: hidden;
  background: linear-gradient(135deg, #f5f5f5 0%, #e0e0e0 100%);
}

.product-image {
  width: 100%;
  height: 100%;
  object-fit: contain; /* عرض الصورة كاملة بدون قص */
  transition: transform 0.3s ease;
}

.product-card:hover .product-image {
  transform: scale(1.05);
}

.product-badge {
  position: absolute;
  top: 12px;
  right: 12px;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 0.85rem;
  font-weight: 600;
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.badge-vegetables { color: #2e7d32; }
.badge-fruits { color: #d32f2f; }
.badge-dates { color: #795548; }
.badge-grains { color: #f57c00; }

.product-method-badge {
  position: absolute;
  top: 12px;
  left: 12px;
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 0.8rem;
  font-weight: 600;
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
}

.badge-auction { color: #ff6f00; }
.badge-store { color: #1976d2; }

/* Product Content */
.product-content {
  padding: 20px;
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.product-header {
  border-bottom: 2px solid #f0f0f0;
  padding-bottom: 12px;
}

.product-name {
  font-size: 1.3rem;
  font-weight: 700;
  color: #212121;
  margin: 0 0 8px 0;
}

.product-description {
  font-size: 0.9rem;
  color: #757575;
  margin: 0;
  line-height: 1.5;
}

/* Product Details Grid */
.product-details-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 12px;
}

.detail-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px;
  background: #f9fbe7;
  border-radius: 10px;
  border-right: 3px solid #aed581;
}

.detail-icon {
  font-size: 1.2rem;
  color: #558b2f;
  min-width: 24px;
}

.detail-content {
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.detail-label {
  font-size: 0.75rem;
  color: #757575;
  font-weight: 500;
}

.detail-value {
  font-size: 0.95rem;
  color: #212121;
  font-weight: 600;
}

/* Auction Info */
.auction-info {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px;
  background: #fff3e0;
  border-radius: 8px;
  border-right: 3px solid #ff9800;
  font-size: 0.9rem;
  color: #e65100;
  font-weight: 500;
}

/* Farmer Section */
.farmer-section {
  background: #e8f5e9;
  border-radius: 12px;
  padding: 14px;
  border: 1px solid #c8e6c9;
}

.farmer-header {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 0.85rem;
  color: #2e7d32;
  font-weight: 600;
  margin-bottom: 10px;
}

.farmer-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.farmer-avatar {
  width: 45px;
  height: 45px;
  border-radius: 50%;
  background: linear-gradient(135deg, #66bb6a 0%, #4caf50 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 1.2rem;
  box-shadow: 0 2px 8px rgba(76, 175, 80, 0.3);
}

.farmer-details {
  flex: 1;
}

.farmer-name {
  font-size: 1rem;
  font-weight: 600;
  color: #1b5e20;
  margin-bottom: 4px;
}

.farmer-phone {
  font-size: 0.9rem;
  color: #558b2f;
  display: flex;
  align-items: center;
  gap: 6px;
}

/* Request Date */
.request-date {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 0.85rem;
  color: #757575;
  padding: 8px;
  background: #fafafa;
  border-radius: 6px;
}

/* Action Buttons */
.action-buttons {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 10px;
  margin-top: auto;
}

.btn-approve,
.btn-reject {
  padding: 12px 20px;
  border: none;
  border-radius: 10px;
  font-size: 0.95rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
}

.btn-approve {
  background: linear-gradient(135deg, #66bb6a 0%, #4caf50 100%);
  color: white;
  box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
}

.btn-approve:hover:not(:disabled) {
  background: linear-gradient(135deg, #4caf50 0%, #388e3c 100%);
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(76, 175, 80, 0.4);
}

.btn-reject {
  background: linear-gradient(135deg, #ef5350 0%, #e53935 100%);
  color: white;
  box-shadow: 0 4px 12px rgba(244, 67, 54, 0.3);
}

.btn-reject:hover:not(:disabled) {
  background: linear-gradient(135deg, #e53935 0%, #c62828 100%);
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(244, 67, 54, 0.4);
}

.btn-approve:disabled,
.btn-reject:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

/* Status Badge Large */
.status-badge-large {
  padding: 14px;
  border-radius: 10px;
  text-align: center;
  font-weight: 600;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  margin-top: auto;
}

.status-badge-large i {
  font-size: 2rem;
}

.status-approved {
  background: #e8f5e9;
  color: #2e7d32;
  border: 2px solid #4caf50;
}

.status-rejected {
  background: #ffebee;
  color: #c62828;
  border: 2px solid #f44336;
}

.rejection-reason {
  margin-top: 8px;
  padding: 8px;
  background: rgba(0, 0, 0, 0.05);
  border-radius: 6px;
  width: 100%;
}

.rejection-reason small {
  color: #d32f2f;
  font-size: 0.85rem;
}

/* Responsive */
@media (max-width: 768px) {
  .product-details-grid {
    grid-template-columns: 1fr;
  }
  
  .action-buttons {
    grid-template-columns: 1fr;
  }
}
</style>

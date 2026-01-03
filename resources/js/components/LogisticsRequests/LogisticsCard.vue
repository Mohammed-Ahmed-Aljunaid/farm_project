<template>
  <div class="logistics-card" dir="rtl">
    <!-- Request Header -->
    <div class="request-header">
      <div class="request-number">
        <i class="fas fa-truck"></i>
        <span>طلب لوجستي #{{ request.id }}</span>
      </div>
      <div class="request-date">
        <i class="fas fa-calendar-alt"></i>
        <span>{{ formatDate(request.created_at) }}</span>
      </div>
    </div>

    <!-- Requester Section -->
    <div class="requester-section">
      <div class="section-header">
        <i class="fas fa-user-circle"></i>
        <span>معلومات الطالب</span>
      </div>
      <div class="requester-info">
        <div class="requester-avatar" :class="`avatar-${request.requester_type}`">
          <i :class="getRequesterIcon(request.requester_type)"></i>
        </div>
        <div class="requester-details">
          <div class="requester-name">{{ request.requester_name || 'غير محدد' }}</div>
          <div class="requester-meta">
            <span class="requester-type-badge" :class="`type-${request.requester_type}`">
              {{ getRequesterTypeLabel(request.requester_type) }}
            </span>
          </div>
          <div class="requester-phone">
            <i class="fas fa-phone"></i>
            {{ request.requester_phone || 'غير متوفر' }}
          </div>
        </div>
      </div>
    </div>

    <!-- Order & Product Section -->
    <div class="order-section" v-if="request.order">
      <div class="section-header">
        <i class="fas fa-shopping-basket"></i>
        <span>بيانات الطلب والمنتج</span>
      </div>
      <div class="order-content">
        <div class="order-info-row">
          <span class="label">رقم الطلب:</span>
          <span class="value">#{{ request.order.id }}</span>
        </div>
        <div class="order-info-row" v-if="request.order.product">
          <span class="label">المنتج:</span>
          <span class="value">{{ request.order.product.name }}</span>
        </div>
        <div class="order-info-row" v-if="request.order.quantity">
          <span class="label">الكمية:</span>
          <span class="value">{{ request.order.quantity }} {{ request.order.product?.unit || 'كجم' }}</span>
        </div>
        <div class="order-info-row" v-if="request.order.total_price">
          <span class="label">قيمة الطلب:</span>
          <span class="value price">{{ request.order.total_price }} ريال</span>
        </div>
      </div>
    </div>

    <!-- Services Section -->
    <div class="services-section">
      <div class="section-header">
        <i class="fas fa-boxes"></i>
        <span>الخدمات المطلوبة</span>
      </div>
      <div class="services-grid">
        <div class="service-item" :class="{ active: request.needs_transport }">
          <i class="fas fa-truck-moving"></i>
          <span>نقل</span>
          <i :class="request.needs_transport ? 'fas fa-check-circle check' : 'fas fa-times-circle cross'"></i>
        </div>
        <div class="service-item" :class="{ active: request.needs_cooling }">
          <i class="fas fa-snowflake"></i>
          <span>تبريد</span>
          <i :class="request.needs_cooling ? 'fas fa-check-circle check' : 'fas fa-times-circle cross'"></i>
        </div>
        <div class="service-item" :class="{ active: request.needs_packaging }">
          <i class="fas fa-box"></i>
          <span>تغليف</span>
          <i :class="request.needs_packaging ? 'fas fa-check-circle check' : 'fas fa-times-circle cross'"></i>
        </div>
      </div>
    </div>

    <!-- Location Section -->
    <div class="location-section" v-if="request.pickup_location || request.delivery_location">
      <div class="location-item">
        <div class="location-label">
          <i class="fas fa-map-marker-alt"></i>
          <span>من:</span>
        </div>
        <div class="location-value">{{ request.pickup_location || 'غير محدد' }}</div>
      </div>
      <div class="location-arrow">
        <i class="fas fa-arrow-down"></i>
      </div>
      <div class="location-item">
        <div class="location-label">
          <i class="fas fa-map-marker-alt"></i>
          <span>إلى:</span>
        </div>
        <div class="location-value">{{ request.delivery_location || 'غير محدد' }}</div>
      </div>
    </div>

    <!-- Details Section -->
    <div class="details-section">
      <div class="detail-row" v-if="request.estimated_weight">
        <i class="fas fa-weight-hanging"></i>
        <span>الوزن المقدر: {{ request.estimated_weight }} كجم</span>
      </div>
      <div class="detail-row" v-if="request.requested_date">
        <i class="fas fa-calendar-check"></i>
        <span>التاريخ المطلوب: {{ formatDate(request.requested_date) }}</span>
      </div>
      <div class="detail-row" v-if="request.type">
        <i class="fas fa-tag"></i>
        <span>النوع: {{ request.type }}</span>
      </div>
    </div>

    <!-- Admin Response Section -->
    <div class="response-section" v-if="request.admin_response">
      <div class="section-header">
        <i class="fas fa-reply"></i>
        <span>استجابة المسؤول</span>
      </div>
      <div class="response-content">
        <p>{{ request.admin_response }}</p>
        <div class="response-cost" v-if="request.estimated_cost">
          <i class="fas fa-coins"></i>
          <span>التكلفة المقدرة: {{ request.estimated_cost }} ريال</span>
        </div>
      </div>
    </div>

    <!-- Status & Actions -->
    <div class="footer-section">
      <div class="status-badge" :class="`status-${request.status}`">
        <i :class="getStatusIcon(request.status)"></i>
        <span>{{ getStatusLabel(request.status) }}</span>
      </div>
      
      <button 
        v-if="request.status === 'pending' || request.status === 'new'"
        class="btn-respond"
        @click="$emit('respond', request.id)"
      >
        <i class="fas fa-reply"></i>
        <span>إضافة استجابة</span>
      </button>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue';

const props = defineProps({
  request: {
    type: Object,
    required: true
  }
});

const emit = defineEmits(['respond']);

// Methods
const getRequesterIcon = (type) => {
  return type === 'farmer' ? 'fas fa-tractor' : 'fas fa-shopping-cart';
};

const getRequesterTypeLabel = (type) => {
  const labels = {
    'farmer': 'مزارع / بائع',
    'buyer': 'مشتري'
  };
  return labels[type] || type;
};

const getStatusLabel = (status) => {
  const labels = {
    'pending': 'قيد الانتظار',
    'new': 'جديد',
    'responded': 'تمت الاستجابة',
    'in_progress': 'قيد التنفيذ',
    'completed': 'مكتمل',
    'cancelled': 'ملغي'
  };
  return labels[status] || status;
};

const getStatusIcon = (status) => {
  const icons = {
    'pending': 'fas fa-clock',
    'new': 'fas fa-star',
    'responded': 'fas fa-check',
    'in_progress': 'fas fa-cog fa-spin',
    'completed': 'fas fa-check-double',
    'cancelled': 'fas fa-times-circle'
  };
  return icons[status] || 'fas fa-info-circle';
};

const formatDate = (date) => {
  if (!date) return '';
  const d = new Date(date);
  return d.toLocaleDateString('ar-SA', { 
    year: 'numeric', 
    month: 'long', 
    day: 'numeric'
  });
};
</script>

<style scoped>
.logistics-card {
  background: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  border: 2px solid #fff3e0;
  transition: all 0.3s ease;
}

.logistics-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 30px rgba(255, 152, 0, 0.15);
  border-color: #ff9800;
}

/* Request Header */
.request-header {
  background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
  padding: 15px 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  color: white;
}

.request-number {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 700;
  font-size: 1.1rem;
}

.request-date {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 0.9rem;
  opacity: 0.95;
}

/* Requester Section */
.requester-section {
  padding: 20px;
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

.requester-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.requester-avatar {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 1.3rem;
  flex-shrink: 0;
}

.avatar-farmer {
  background: linear-gradient(135deg, #66bb6a 0%, #4caf50 100%);
}

.avatar-buyer {
  background: linear-gradient(135deg, #42a5f5 0%, #2196f3 100%);
}

.requester-details {
  flex: 1;
}

.requester-name {
  font-weight: 700;
  color: #212121;
  font-size: 1.1rem;
  margin-bottom: 6px;
}

.requester-meta {
  margin-bottom: 6px;
}

.requester-type-badge {
  display: inline-block;
  padding: 4px 10px;
  border-radius: 12px;
  font-size: 0.8rem;
  font-weight: 600;
}

.type-farmer {
  background: #e8f5e9;
  color: #2e7d32;
}

.type-buyer {
  background: #e3f2fd;
  color: #1565c0;
}

.requester-phone {
  display: flex;
  align-items: center;
  gap: 6px;
  color: #616161;
  font-size: 0.95rem;
}

.requester-phone i {
  color: #66bb6a;
}

/* Order Section */
.order-section {
  padding: 20px;
  background: #e3f2fd;
  border-bottom: 2px solid #f5f5f5;
}

.order-content {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.order-info-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px 12px;
  background: white;
  border-radius: 8px;
  border: 1px solid #bbdefb;
}

.order-info-row .label {
  font-weight: 600;
  color: #616161;
  font-size: 0.9rem;
}

.order-info-row .value {
  font-weight: 700;
  color: #212121;
  font-size: 0.95rem;
}

.order-info-row .value.price {
  color: #1976d2;
  font-size: 1.1rem;
}

/* Services Section */
.services-section {
  padding: 20px;
  background: #fffbf5;
  border-bottom: 2px solid #f5f5f5;
}

.services-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 12px;
}

.service-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  padding: 15px;
  border-radius: 12px;
  background: white;
  border: 2px solid #e0e0e0;
  transition: all 0.3s ease;
}

.service-item.active {
  border-color: #66bb6a;
  background: #e8f5e9;
}

.service-item i:first-child {
  font-size: 1.5rem;
  color: #bdbdbd;
}

.service-item.active i:first-child {
  color: #66bb6a;
}

.service-item span {
  font-size: 0.9rem;
  font-weight: 600;
  color: #616161;
}

.service-item .check {
  color: #4caf50;
  font-size: 1.2rem;
}

.service-item .cross {
  color: #bdbdbd;
  font-size: 1.2rem;
}

/* Location Section */
.location-section {
  padding: 20px;
  border-bottom: 2px solid #f5f5f5;
}

.location-item {
  display: flex;
  gap: 10px;
  margin-bottom: 10px;
}

.location-label {
  display: flex;
  align-items: center;
  gap: 6px;
  font-weight: 600;
  color: #616161;
  min-width: 60px;
}

.location-label i {
  color: #66bb6a;
}

.location-value {
  flex: 1;
  color: #212121;
  background: #f5f5f5;
  padding: 8px 12px;
  border-radius: 8px;
}

.location-arrow {
  text-align: center;
  color: #66bb6a;
  font-size: 1.2rem;
  margin: 5px 0;
}

/* Details Section */
.details-section {
  padding: 15px 20px;
  background: #fafafa;
  border-bottom: 2px solid #f5f5f5;
}

.detail-row {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #616161;
  font-size: 0.95rem;
  margin-bottom: 8px;
}

.detail-row:last-child {
  margin-bottom: 0;
}

.detail-row i {
  color: #66bb6a;
  width: 20px;
}

/* Response Section */
.response-section {
  padding: 20px;
  background: #e8f5e9;
  border-bottom: 2px solid #f5f5f5;
}

.response-content p {
  color: #212121;
  margin: 0 0 10px 0;
  line-height: 1.6;
}

.response-cost {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 700;
  color: #2e7d32;
  font-size: 1.1rem;
}

.response-cost i {
  color: #ffc107;
}

/* Footer Section */
.footer-section {
  padding: 15px 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 10px;
}

.status-badge {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 16px;
  border-radius: 10px;
  font-weight: 600;
  font-size: 0.95rem;
  flex: 1;
}

.status-pending,
.status-new {
  background: #fff3e0;
  color: #e65100;
  border: 2px solid #ffb74d;
}

.status-responded {
  background: #e3f2fd;
  color: #1565c0;
  border: 2px solid #42a5f5;
}

.status-accepted {
  background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
  color: #1b5e20;
  border: 2px solid #4caf50;
  box-shadow: 0 2px 8px rgba(76, 175, 80, 0.2);
}

.status-rejected {
  background: #ffebee;
  color: #c62828;
  border: 2px solid #ef5350;
}

.status-in_progress {
  background: #f3e5f5;
  color: #6a1b9a;
  border: 2px solid #ab47bc;
}

.status-completed {
  background: #e8f5e9;
  color: #2e7d32;
  border: 2px solid #66bb6a;
}

.status-cancelled {
  background: #ffebee;
  color: #c62828;
  border: 2px solid #ef5350;
}

.btn-respond {
  padding: 10px 20px;
  background: linear-gradient(135deg, #66bb6a 0%, #4caf50 100%);
  color: white;
  border: none;
  border-radius: 10px;
  font-weight: 600;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 8px;
  transition: all 0.3s ease;
  white-space: nowrap;
}

.btn-respond:hover {
  background: linear-gradient(135deg, #4caf50 0%, #388e3c 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
}

/* Responsive */
@media (max-width: 768px) {
  .services-grid {
    grid-template-columns: 1fr;
  }
  
  .footer-section {
    flex-direction: column;
  }
  
  .status-badge,
  .btn-respond {
    width: 100%;
    justify-content: center;
  }
}
</style>

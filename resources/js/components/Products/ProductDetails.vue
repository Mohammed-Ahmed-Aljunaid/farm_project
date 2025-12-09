<template>
  <div class="modal fade agricultural-modal" :id="modalId" tabindex="-1" role="dialog" aria-hidden="true" dir="rtl">
    <div class="modal-dialog modal-lg" role="document">
      <div class="modal-content">
        <div class="modal-header agricultural-modal-header">
          <div class="modal-title-container">
            <i class="fas fa-info-circle modal-icon"></i>
            <h5 class="modal-title">تفاصيل المنتج</h5>
          </div>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>

        <div class="modal-body agricultural-modal-body" v-if="product">
          <div class="product-details-grid">
            <!-- معلومات أساسية -->
            <div class="details-section">
              <h6 class="section-title">
                <i class="fas fa-tag"></i>
                المعلومات الأساسية
              </h6>
              <div class="details-row">
                <span class="detail-label">اسم المنتج:</span>
                <span class="detail-value">{{ product.name }}</span>
              </div>
              <div class="details-row">
                <span class="detail-label">النوع:</span>
                <span class="detail-value">{{ translateType(product.type) }}</span>
              </div>
              <div class="details-row">
                <span class="detail-label">الحالة:</span>
                <span class="status-badge" :class="`status-${product.status}`">
                  {{ translateStatus(product.status) }}
                </span>
              </div>
            </div>

            <!-- معلومات البيع -->
            <div class="details-section">
              <h6 class="section-title">
                <i class="fas fa-shopping-cart"></i>
                معلومات البيع
              </h6>
              <div class="details-row">
                <span class="detail-label">السعر:</span>
                <span class="detail-value price">{{ product.price }} ريال</span>
              </div>
              <div class="details-row">
                <span class="detail-label">الكمية:</span>
                <span class="detail-value">{{ product.quantity }} {{ product.unit }}</span>
              </div>
              <div class="details-row">
                <span class="detail-label">طريقة البيع:</span>
                <span class="detail-value">{{ product.sales_method === 'store' ? 'بيع مباشر' : 'مزاد علني' }}</span>
              </div>
            </div>

            <!-- معلومات البائع -->
            <div class="details-section" v-if="product.seller">
              <h6 class="section-title">
                <i class="fas fa-user"></i>
                معلومات البائع
              </h6>
              <div class="details-row">
                <span class="detail-label">الاسم:</span>
                <span class="detail-value">{{ product.seller.name || 'غير متوفر' }}</span>
              </div>
              <div class="details-row">
                <span class="detail-label">رقم الهاتف:</span>
                <span class="detail-value">{{ product.seller.phone || 'غير متوفر' }}</span>
              </div>
            </div>

            <!-- الوصف -->
            <div class="details-section full-width" v-if="product.description">
              <h6 class="section-title">
                <i class="fas fa-align-right"></i>
                الوصف
              </h6>
              <p class="description-text">{{ product.description }}</p>
            </div>

            <!-- صورة المنتج -->
            <div class="details-section full-width" v-if="product.image">
              <h6 class="section-title">
                <i class="fas fa-image"></i>
                صورة المنتج
              </h6>
              <div class="product-image-container">
                <img :src="product.image" :alt="product.name" class="product-image">
              </div>
            </div>
          </div>

          <div class="modal-footer">
            <button type="button" class="agricultural-btn secondary-btn" data-dismiss="modal">إغلاق</button>
            <button type="button" class="agricultural-btn primary-btn" @click="editProduct" v-if="canEdit">
              <i class="fas fa-edit"></i>
              تعديل
            </button>
            <button type="button" class="agricultural-btn danger-btn" @click="confirmDelete" v-if="canDelete">
              <i class="fas fa-trash"></i>
              حذف
            </button>
          </div>
        </div>

        <div class="modal-body text-center" v-else>
          <div class="spinner">
            <div class="spinner-circle"></div>
          </div>
          <p>جاري تحميل التفاصيل...</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, watch } from 'vue';
import { Modal } from 'bootstrap';

const props = defineProps({
  product: Object,
  modalId: {
    type: String,
    default: 'productDetailsModal'
  },
  canEdit: {
    type: Boolean,
    default: true
  },
  canDelete: {
    type: Boolean,
    default: true
  }
});

const emit = defineEmits(['edit', 'delete']);

const translateType = (type) => {
  const types = {
    'vegetables': 'خضروات',
    'fruits': 'فواكه',
    'dates': 'تمور'
  };
  return types[type] || type;
};

const translateStatus = (status) => {
  const statuses = {
    'pending': 'معلق',
    'approved': 'مقبول',
    'rejected': 'مرفوض'
  };
  return statuses[status] || status;
};

const editProduct = () => {
  const modal = Modal.getInstance(document.getElementById(props.modalId));
  if (modal) modal.hide();
  emit('edit', props.product);
};

const confirmDelete = () => {
  if (confirm('هل أنت متأكد من حذف هذا المنتج؟')) {
    const modal = Modal.getInstance(document.getElementById(props.modalId));
    if (modal) modal.hide();
    emit('delete', props.product.id);
  }
};
</script>

<style scoped>
.agricultural-modal .modal-content {
  border-radius: 12px;
  border: none;
}

.agricultural-modal-header {
  background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
  color: white;
  padding: 20px 25px;
  border-radius: 12px 12px 0 0;
}

.modal-title-container {
  display: flex;
  align-items: center;
  gap: 12px;
}

.modal-icon {
  font-size: 24px;
}

.agricultural-modal-body {
  padding: 25px;
}

.product-details-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 25px;
}

.details-section {
  background: #f9f9f9;
  padding: 20px;
  border-radius: 10px;
  border: 1px solid #e8f5e9;
}

.details-section.full-width {
  grid-column: 1 / -1;
}

.section-title {
  color: #2e7d32;
  font-weight: 600;
  margin-bottom: 15px;
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 1rem;
}

.details-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px 0;
  border-bottom: 1px solid #e0e0e0;
}

.details-row:last-child {
  border-bottom: none;
}

.detail-label {
  font-weight: 600;
  color: #616161;
  font-size: 0.9rem;
}

.detail-value {
  color: #212121;
  font-size: 0.95rem;
}

.detail-value.price {
  color: #2e7d32;
  font-weight: 700;
  font-size: 1.1rem;
}

.status-badge {
  padding: 5px 12px;
  border-radius: 20px;
  font-size: 0.85rem;
  font-weight: 600;
}

.status-pending {
  background: #fff3cd;
  color: #856404;
}

.status-approved {
  background: #d4edda;
  color: #155724;
}

.status-rejected {
  background: #f8d7da;
  color: #721c24;
}

.description-text {
  color: #424242;
  line-height: 1.6;
  margin: 0;
}

.product-image-container {
  text-align: center;
  padding: 15px;
}

.product-image {
  max-width: 100%;
  max-height: 300px;
  border-radius: 10px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.spinner {
  width: 50px;
  height: 50px;
  margin: 20px auto;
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

.modal-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  padding-top: 20px;
  border-top: 1px solid #e0e0e0;
  margin-top: 20px;
}

.agricultural-btn {
  border-radius: 8px;
  padding: 10px 20px;
  font-weight: 600;
  border: none;
  transition: all 0.3s ease;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.primary-btn {
  background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
  color: white;
}

.primary-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
}

.secondary-btn {
  background: #f5f5f5;
  color: #616161;
}

.secondary-btn:hover {
  background: #eeeeee;
}

.danger-btn {
  background: linear-gradient(135deg, #f44336 0%, #e57373 100%);
  color: white;
}

.danger-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(244, 67, 54, 0.3);
}

@media (max-width: 768px) {
  .product-details-grid {
    grid-template-columns: 1fr;
  }
}
</style>

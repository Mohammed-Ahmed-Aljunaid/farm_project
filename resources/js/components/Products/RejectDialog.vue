<template>
  <div class="modal fade" :id="modalId" tabindex="-1" aria-hidden="true" dir="rtl">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content reject-modal">
        <div class="modal-header reject-header">
          <h5 class="modal-title">
            <i class="fas fa-times-circle"></i>
            رفض المنتج
          </h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        
        <div class="modal-body">
          <div class="product-preview" v-if="product">
            <div class="preview-image">
              <img :src="getProductImage" alt="Product">
            </div>
            <div class="preview-info">
              <h6>{{ product.name }}</h6>
              <p>{{ product.seller?.name || 'مزارع' }}</p>
            </div>
          </div>

          <div class="form-group">
            <label for="rejectionReason" class="form-label">
              <i class="fas fa-comment-alt"></i>
              سبب الرفض <span class="required">*</span>
            </label>
            <textarea
              id="rejectionReason"
              v-model="reason"
              class="form-control rejection-textarea"
              rows="4"
              placeholder="الرجاء إدخال سبب رفض هذا المنتج..."
              :class="{ 'is-invalid': showError }"
            ></textarea>
            <div class="invalid-feedback" v-if="showError">
              يرجى إدخال سبب الرفض
            </div>
            <div class="char-count" :class="{ 'text-danger': reason.length > 500 }">
              {{ reason.length }} / 500 حرف
            </div>
          </div>

          <div class="alert alert-warning" role="alert">
            <i class="fas fa-exclamation-triangle"></i>
            <strong>تنبيه:</strong> سيتم إرسال إشعار للمزارع بسبب الرفض
          </div>
        </div>
        
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
            <i class="fas fa-arrow-right"></i>
            إلغاء
          </button>
          <button 
            type="button" 
            class="btn btn-danger" 
            @click="handleReject"
            :disabled="!reason.trim() || reason.length > 500 || loading"
          >
            <span v-if="loading">
              <i class="fas fa-spinner fa-spin"></i>
              جاري الرفض...
            </span>
            <span v-else>
              <i class="fas fa-times-circle"></i>
              تأكيد الرفض
            </span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch } from 'vue';

const props = defineProps({
  modalId: {
    type: String,
    default: 'rejectProductModal'
  },
  product: {
    type: Object,
    default: null
  }
});

const emit = defineEmits(['confirm']);

const reason = ref('');
const showError = ref(false);
const loading = ref(false);

const getProductImage = computed(() => {
  if (props.product?.media && props.product.media.length > 0) {
    return props.product.media[0].original_url;
  }
  if (props.product?.image_url) {
    return props.product.image_url;
  }
  return '/images/default-product.jpg';
});

const handleReject = () => {
  if (!reason.value.trim()) {
    showError.value = true;
    return;
  }
  
  if (reason.value.length > 500) {
    return;
  }

  emit('confirm', reason.value);
  resetForm();
};

const resetForm = () => {
  reason.value = '';
  showError.value = false;
  loading.value = false;
};

// Reset form when modal is closed
watch(() => props.product, () => {
  resetForm();
});
</script>

<style scoped>
.reject-modal {
  border-radius: 16px;
  overflow: hidden;
  border: none;
}

.reject-header {
  background: linear-gradient(135deg, #ef5350 0%, #e53935 100%);
  color: white;
  border: none;
  padding: 20px 25px;
}

.reject-header .modal-title {
  display: flex;
  align-items: center;
  gap: 10px;
  font-weight: 700;
  font-size: 1.3rem;
}

.reject-header .btn-close {
  filter: brightness(0) invert(1);
  opacity: 0.8;
}

.reject-header .btn-close:hover {
  opacity: 1;
}

.modal-body {
  padding: 25px;
}

.product-preview {
  display: flex;
  align-items: center;
  gap: 15px;
  padding: 15px;
  background: #f5f5f5;
  border-radius: 12px;
  margin-bottom: 20px;
}

.preview-image {
  width: 60px;
  height: 60px;
  border-radius: 10px;
  overflow: hidden;
  flex-shrink: 0;
}

.preview-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.preview-info h6 {
  margin: 0 0 5px 0;
  font-weight: 600;
  color: #212121;
}

.preview-info p {
  margin: 0;
  font-size: 0.9rem;
  color: #757575;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  font-weight: 600;
  color: #424242;
  margin-bottom: 10px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.required {
  color: #f44336;
}

.rejection-textarea {
  border: 2px solid #e0e0e0;
  border-radius: 10px;
  padding: 12px;
  font-size: 0.95rem;
  transition: all 0.3s ease;
  resize: vertical;
}

.rejection-textarea:focus {
  border-color: #ef5350;
  box-shadow: 0 0 0 3px rgba(239, 83, 80, 0.1);
}

.rejection-textarea.is-invalid {
  border-color: #f44336;
}

.char-count {
  text-align: left;
  font-size: 0.85rem;
  color: #757575;
  margin-top: 5px;
}

.alert {
  border-radius: 10px;
  border: none;
  display: flex;
  align-items: center;
  gap: 10px;
}

.alert-warning {
  background: #fff3e0;
  color: #e65100;
}

.modal-footer {
  border-top: 1px solid #e0e0e0;
  padding: 15px 25px;
  display: flex;
  gap: 10px;
  justify-content: flex-end;
}

.btn {
  padding: 10px 20px;
  border-radius: 8px;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 8px;
  transition: all 0.3s ease;
}

.btn-secondary {
  background: #e0e0e0;
  border: none;
  color: #424242;
}

.btn-secondary:hover {
  background: #bdbdbd;
}

.btn-danger {
  background: linear-gradient(135deg, #ef5350 0%, #e53935 100%);
  border: none;
}

.btn-danger:hover:not(:disabled) {
  background: linear-gradient(135deg, #e53935 0%, #c62828 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(244, 67, 54, 0.3);
}

.btn-danger:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}
</style>

<template>
  <div class="modal fade" :id="modalId" tabindex="-1" aria-hidden="true" dir="rtl">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content response-modal">
        <div class="modal-header response-header">
          <h5 class="modal-title">
            <i class="fas fa-reply"></i>
            الاستجابة لطلب لوجستي
          </h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        
        <div class="modal-body">
          <!-- Request Preview -->
          <div class="request-preview" v-if="request">
            <div class="preview-header">
              <i class="fas fa-truck"></i>
              <span>طلب #{{ request.id }}</span>
            </div>
            <div class="preview-info">
              <div class="info-row">
                <strong>الطالب:</strong>
                <span>{{ request.requester_name }} ({{ getRequesterTypeLabel(request.requester_type) }})</span>
              </div>
              <div class="info-row">
                <strong>الخدمات:</strong>
                <span>{{ getServicesText }}</span>
              </div>
            </div>
          </div>

          <!-- Response Form -->
          <div class="form-section">
            <div class="form-group">
              <label class="form-label">
                <i class="fas fa-coins"></i>
                التكلفة المقدرة <span class="required">*</span>
              </label>
              <div class="input-group">
                <input
                  type="number"
                  v-model="formData.estimated_cost"
                  class="form-control"
                  placeholder="أدخل التكلفة المقدرة"
                  step="0.01"
                  min="0"
                  :class="{ 'is-invalid': errors.estimated_cost }"
                >
                <span class="input-group-text">ريال</span>
              </div>
              <div class="invalid-feedback" v-if="errors.estimated_cost">
                {{ errors.estimated_cost }}
              </div>
            </div>

            <div class="form-group">
              <label class="form-label">
                <i class="fas fa-calendar-check"></i>
                تاريخ التنفيذ المتوقع
              </label>
              <input
                type="date"
                v-model="formData.execution_date"
                class="form-control"
              >
            </div>

            <div class="form-group">
              <label class="form-label">
                <i class="fas fa-comment-alt"></i>
                ملاحظات وتفاصيل الاستجابة <span class="required">*</span>
              </label>
              <textarea
                v-model="formData.admin_response"
                class="form-control response-textarea"
                rows="5"
                placeholder="أدخل تفاصيل الاستجابة، مثل: موعد التنفيذ، الشروط، التفاصيل الإضافية..."
                :class="{ 'is-invalid': errors.admin_response }"
              ></textarea>
              <div class="invalid-feedback" v-if="errors.admin_response">
                {{ errors.admin_response }}
              </div>
              <div class="char-count" :class="{ 'text-danger': formData.admin_response.length > 1000 }">
                {{ formData.admin_response.length }} / 1000 حرف
              </div>
            </div>

            <div class="alert alert-info" role="alert">
              <i class="fas fa-info-circle"></i>
              <strong>تنبيه:</strong> سيتم إرسال إشعار للطالب بالاستجابة والتكلفة المقدرة
            </div>
          </div>
        </div>
        
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
            <i class="fas fa-times"></i>
            إلغاء
          </button>
          <button 
            type="button" 
            class="btn btn-primary" 
            @click="handleSubmit"
            :disabled="!isValid || loading"
          >
            <span v-if="loading">
              <i class="fas fa-spinner fa-spin"></i>
              جاري الإرسال...
            </span>
            <span v-else>
              <i class="fas fa-paper-plane"></i>
              إرسال الاستجابة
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
    default: 'responseLogisticsModal'
  },
  request: {
    type: Object,
    default: null
  }
});

const emit = defineEmits(['confirm']);

const formData = ref({
  estimated_cost: '',
  execution_date: '',
  admin_response: ''
});

const errors = ref({
  estimated_cost: '',
  admin_response: ''
});

const loading = ref(false);

const getServicesText = computed(() => {
  if (!props.request) return '';
  
  const services = [];
  if (props.request.needs_transport) services.push('نقل');
  if (props.request.needs_cooling) services.push('تبريد');
  if (props.request.needs_packaging) services.push('تغليف');
  
  return services.length > 0 ? services.join(' + ') : 'لا توجد خدمات محددة';
});

const isValid = computed(() => {
  return formData.value.estimated_cost && 
         formData.value.admin_response && 
         formData.value.admin_response.length <= 1000;
});

const getRequesterTypeLabel = (type) => {
  const labels = {
    'farmer': 'مزارع',
    'buyer': 'مشتري'
  };
  return labels[type] || type;
};

const validate = () => {
  errors.value = {
    estimated_cost: '',
    admin_response: ''
  };
  
  let isValid = true;
  
  if (!formData.value.estimated_cost || formData.value.estimated_cost <= 0) {
    errors.value.estimated_cost = 'يرجى إدخال تكلفة صحيحة';
    isValid = false;
  }
  
  if (!formData.value.admin_response || formData.value.admin_response.trim().length === 0) {
    errors.value.admin_response = 'يرجى إدخال تفاصيل الاستجابة';
    isValid = false;
  }
  
  if (formData.value.admin_response.length > 1000) {
    errors.value.admin_response = 'النص طويل جداً (الحد الأقصى 1000 حرف)';
    isValid = false;
  }
  
  return isValid;
};

const handleSubmit = () => {
  if (!validate()) {
    return;
  }
  
  emit('confirm', {
    estimated_cost: formData.value.estimated_cost,
    admin_response: formData.value.admin_response,
    execution_date: formData.value.execution_date
  });
  
  resetForm();
};

const resetForm = () => {
  formData.value = {
    estimated_cost: '',
    execution_date: '',
    admin_response: ''
  };
  errors.value = {
    estimated_cost: '',
    admin_response: ''
  };
  loading.value = false;
};

// Reset form when modal is closed or request changes
watch(() => props.request, () => {
  resetForm();
});
</script>

<style scoped>
.response-modal {
  border-radius: 16px;
  overflow: hidden;
  border: none;
}

.response-header {
  background: linear-gradient(135deg, #f57c00 0%, #ff9800 100%);
  color: white;
  border: none;
  padding: 20px 25px;
}

.response-header .modal-title {
  display: flex;
  align-items: center;
  gap: 10px;
  font-weight: 700;
  font-size: 1.3rem;
}

.response-header .btn-close {
  filter: brightness(0) invert(1);
  opacity: 0.8;
}

.response-header .btn-close:hover {
  opacity: 1;
}

.modal-body {
  padding: 25px;
}

/* Request Preview */
.request-preview {
  background: #fff3e0;
  border-radius: 12px;
  padding: 15px;
  margin-bottom: 20px;
  border: 2px solid #ffb74d;
}

.preview-header {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 700;
  color: #e65100;
  margin-bottom: 10px;
  font-size: 1.1rem;
}

.preview-info {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.info-row {
  display: flex;
  gap: 8px;
  font-size: 0.95rem;
}

.info-row strong {
  color: #e65100;
  min-width: 80px;
}

.info-row span {
  color: #424242;
}

/* Form Section */
.form-section {
  margin-top: 20px;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  font-weight: 600;
  color: #424242;
  margin-bottom: 8px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.form-label i {
  color: #ff9800;
}

.required {
  color: #f44336;
}

.form-control {
  border: 2px solid #e0e0e0;
  border-radius: 10px;
  padding: 10px 12px;
  font-size: 0.95rem;
  transition: all 0.3s ease;
}

.form-control:focus {
  border-color: #ff9800;
  box-shadow: 0 0 0 3px rgba(255, 152, 0, 0.1);
}

.form-control.is-invalid {
  border-color: #f44336;
}

.input-group {
  display: flex;
}

.input-group .form-control {
  border-top-left-radius: 0;
  border-bottom-left-radius: 0;
}

.input-group-text {
  background: #f5f5f5;
  border: 2px solid #e0e0e0;
  border-right: none;
  border-radius: 10px 0 0 10px;
  padding: 10px 15px;
  font-weight: 600;
  color: #616161;
}

.response-textarea {
  resize: vertical;
  min-height: 120px;
}

.invalid-feedback {
  display: block;
  color: #f44336;
  font-size: 0.85rem;
  margin-top: 5px;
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
  padding: 12px 15px;
}

.alert-info {
  background: #e3f2fd;
  color: #1565c0;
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
  border: none;
}

.btn-secondary {
  background: #e0e0e0;
  color: #424242;
}

.btn-secondary:hover {
  background: #bdbdbd;
}

.btn-primary {
  background: linear-gradient(135deg, #ff9800 0%, #f57c00 100%);
  color: white;
}

.btn-primary:hover:not(:disabled) {
  background: linear-gradient(135deg, #f57c00 0%, #e65100 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 152, 0, 0.3);
}

.btn-primary:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}
</style>

<template>
  <div class="modal fade agricultural-modal" :id="modalId" tabindex="-1" role="dialog" aria-hidden="true" dir="rtl">
    <div class="modal-dialog modal-lg" role="document">
      <div class="modal-content">
        <div class="modal-header agricultural-modal-header">
          <div class="modal-title-container">
            <i class="fas fa-apple-alt modal-icon"></i>
            <h5 class="modal-title">
              {{ isEditing ? 'تعديل المنتج' : 'إضافة منتج جديد' }}
            </h5>
          </div>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>

        <div class="modal-body agricultural-modal-body">
          <form @submit.prevent="saveProduct">
            <div class="form-grid">
              <!-- اسم المنتج -->
              <div class="form-group">
                <label for="name">اسم المنتج *</label>
                <div class="input-container">
                  <i class="fas fa-tag input-icon"></i>
                  <input type="text" class="form-input" id="name" v-model="form.name" required>
                </div>
              </div>

              <!-- نوع المنتج -->
              <div class="form-group">
                <label for="type">نوع المنتج *</label>
                <div class="input-container">
                  <i class="fas fa-list input-icon"></i>
                  <select class="form-input" id="type" v-model="form.type" required>
                    <option value="">اختر النوع</option>
                    <option value="vegetables">خضروات</option>
                    <option value="fruits">فواكه</option>
                    <option value="dates">تمور</option>
                  </select>
                </div>
              </div>

              <!-- السعر -->
              <div class="form-group">
                <label for="price">السعر (ريال) *</label>
                <div class="input-container">
                  <i class="fas fa-money-bill input-icon"></i>
                  <input type="number" step="0.01" class="form-input" id="price" v-model="form.price" required>
                </div>
              </div>

              <!-- الكمية -->
              <div class="form-group">
                <label for="quantity">الكمية *</label>
                <div class="input-container">
                  <i class="fas fa-balance-scale input-icon"></i>
                  <input type="number" step="0.01" class="form-input" id="quantity" v-model="form.quantity" required>
                </div>
              </div>

              <!-- الوحدة -->
              <div class="form-group">
                <label for="unit">الوحدة *</label>
                <div class="input-container">
                  <i class="fas fa-ruler input-icon"></i>
                  <select class="form-input" id="unit" v-model="form.unit" required>
                    <option value="">اختر الوحدة</option>
                    <option value="kg">كيلوجرام</option>
                    <option value="ton">طن</option>
                    <option value="piece">قطعة</option>
                    <option value="box">صندوق</option>
                  </select>
                </div>
              </div>

              <!-- طريقة البيع -->
              <div class="form-group">
                <label for="sales_method">طريقة البيع *</label>
                <div class="input-container">
                  <i class="fas fa-shopping-cart input-icon"></i>
                  <select class="form-input" id="sales_method" v-model="form.sales_method" required>
                    <option value="store">بيع مباشر</option>
                    <option value="auction">مزاد علني</option>
                  </select>
                </div>
              </div>

              <!-- الوصف -->
              <div class="form-group full-width">
                <label for="description">الوصف</label>
                <div class="input-container">
                  <i class="fas fa-align-right input-icon"></i>
                  <textarea class="form-input" id="description" v-model="form.description" rows="3"></textarea>
                </div>
              </div>
            </div>

            <div class="modal-footer">
              <button type="button" class="agricultural-btn secondary-btn" data-dismiss="modal">إلغاء</button>
              <button type="submit" class="agricultural-btn primary-btn" :disabled="loading">
                <i class="fas fa-save" v-if="!loading"></i>
                <i class="fas fa-spinner fa-spin" v-else></i>
                {{ loading ? 'جاري الحفظ...' : 'حفظ المنتج' }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { reactive, ref, watch } from 'vue';
import { useProductsStore } from '@/stores/products';
import { Modal } from 'bootstrap';

const props = defineProps({
  product: Object,
  modalId: {
    type: String,
    default: 'productModal'
  }
});

const emit = defineEmits(['saved', 'error']);

const productsStore = useProductsStore();
const loading = ref(false);
const isEditing = ref(false);

const form = reactive({
  name: '',
  type: '',
  price: '',
  quantity: '',
  unit: '',
  sales_method: 'store',
  description: ''
});

const resetForm = () => {
  isEditing.value = false;
  Object.assign(form, {
    name: '',
    type: '',
    price: '',
    quantity: '',
    unit: '',
    sales_method: 'store',
    description: ''
  });
};

// مراقبة تغييرات المنتج (للتعديل)
watch(() => props.product, (newProduct) => {
  if (newProduct) {
    isEditing.value = true;
    Object.assign(form, {
      name: newProduct.name || '',
      type: newProduct.type || '',
      price: newProduct.price || '',
      quantity: newProduct.quantity || '',
      unit: newProduct.unit || '',
      sales_method: newProduct.sales_method || 'store',
      description: newProduct.description || ''
    });
  } else {
    resetForm();
  }
}, { immediate: true });

const saveProduct = async () => {
  loading.value = true;
  
  try {
    if (isEditing.value && props.product?.id) {
      await productsStore.updateProduct(props.product.id, form);
    } else {
      await productsStore.createProduct(form);
    }
    
    // إغلاق Modal
    const modal = Modal.getInstance(document.getElementById(props.modalId));
    if (modal) modal.hide();
    
    resetForm();
    emit('saved');
  } catch (error) {
    emit('error', error);
  } finally {
    loading.value = false;
  }
};

// إعادة تعيين النموذج عند إغلاق Modal
const modalElement = document.getElementById(props.modalId);
if (modalElement) {
  modalElement.addEventListener('hidden.bs.modal', resetForm);
}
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

.form-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 20px;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.form-group.full-width {
  grid-column: 1 / -1;
}

.form-group label {
  font-weight: 600;
  color: #424242;
  font-size: 0.95rem;
}

.input-container {
  position: relative;
}

.input-icon {
  position: absolute;
  right: 15px;
  top: 50%;
  transform: translateY(-50%);
  color: #4caf50;
  font-size: 1rem;
}

.form-input {
  width: 100%;
  padding: 12px 45px 12px 15px;
  border: 2px solid #e0e0e0;
  border-radius: 8px;
  font-size: 0.95rem;
  transition: all 0.3s ease;
  box-sizing: border-box;
}

.form-input:focus {
  outline: none;
  border-color: #4caf50;
  box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
}

textarea.form-input {
  resize: vertical;
  padding-top: 12px;
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  padding-top: 20px;
  border-top: 1px solid #e0e0e0;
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
  box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
}

.primary-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(76, 175, 80, 0.4);
}

.primary-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.secondary-btn {
  background: #f5f5f5;
  color: #616161;
}

.secondary-btn:hover {
  background: #eeeeee;
}

@media (max-width: 768px) {
  .form-grid {
    grid-template-columns: 1fr;
  }
}
</style>

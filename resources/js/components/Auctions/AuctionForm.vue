<template>
  <div class="auction-form">
    <!-- رأس الصفحة -->
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h2 class="h3 mb-1">{{ isEditing ? 'تعديل المزاد' : 'إنشاء مزاد جديد' }}</h2>
        <p class="text-muted">{{ isEditing ? 'تعديل بيانات المزاد' : 'إضافة مزاد جديد لبيع المنتجات الزراعية' }}</p>
      </div>
      <div>
        <button
          @click="$router.go(-1)"
          class="btn btn-outline-secondary"
        >
          <i class="fas fa-arrow-right"></i>
          رجوع
        </button>
      </div>
    </div>

    <div class="row">
      <div class="col-lg-8">
        <!-- نموذج المزاد -->
        <div class="card">
          <div class="card-header">
            <h5 class="card-title mb-0">
              <i class="fas fa-gavel text-primary"></i>
              بيانات المزاد
            </h5>
          </div>
          <div class="card-body">
            <form @submit.prevent="submitForm">
              <div class="row g-3">
                <!-- العنوان -->
                <div class="col-12">
                  <label for="title" class="form-label required">عنوان المزاد</label>
                  <input
                    id="title"
                    v-model="form.title"
                    type="text"
                    class="form-control"
                    :class="{ 'is-invalid': errors.title }"
                    placeholder="أدخل عنوان المزاد..."
                    maxlength="255"
                  />
                  <div v-if="errors.title" class="invalid-feedback">
                    {{ errors.title[0] }}
                  </div>
                </div>

                <!-- الوصف -->
                <div class="col-12">
                  <label for="description" class="form-label required">وصف المزاد</label>
                  <textarea
                    id="description"
                    v-model="form.description"
                    class="form-control"
                    :class="{ 'is-invalid': errors.description }"
                    rows="4"
                    placeholder="اكتب وصفاً مفصلاً للمنتج المعروض في المزاد..."
                  ></textarea>
                  <div v-if="errors.description" class="invalid-feedback">
                    {{ errors.description[0] }}
                  </div>
                </div>

                <!-- نوع المنتج -->
                <div class="col-md-6">
                  <label for="product_type" class="form-label required">نوع المنتج</label>
                  <select
                    id="product_type"
                    v-model="form.product_type"
                    class="form-select"
                    :class="{ 'is-invalid': errors.product_type }"
                  >
                    <option value="">اختر نوع المنتج</option>
                    <option value="fruits">فواكه</option>
                    <option value="vegetables">خضروات</option>
                    <option value="grains">حبوب</option>
                    <option value="livestock">مواشي</option>
                    <option value="dairy">ألبان</option>
                    <option value="other">أخرى</option>
                  </select>
                  <div v-if="errors.product_type" class="invalid-feedback">
                    {{ errors.product_type[0] }}
                  </div>
                </div>

                <!-- الموقع -->
                <div class="col-md-6">
                  <label for="location" class="form-label">الموقع</label>
                  <input
                    id="location"
                    v-model="form.location"
                    type="text"
                    class="form-control"
                    :class="{ 'is-invalid': errors.location }"
                    placeholder="المحافظة، المديرية..."
                  />
                  <div v-if="errors.location" class="invalid-feedback">
                    {{ errors.location[0] }}
                  </div>
                </div>

                <!-- الكمية والوحدة -->
                <div class="col-md-6">
                  <label for="quantity" class="form-label required">الكمية</label>
                  <input
                    id="quantity"
                    v-model.number="form.quantity"
                    type="number"
                    step="0.01"
                    min="0.01"
                    class="form-control"
                    :class="{ 'is-invalid': errors.quantity }"
                    placeholder="0"
                  />
                  <div v-if="errors.quantity" class="invalid-feedback">
                    {{ errors.quantity[0] }}
                  </div>
                </div>

                <div class="col-md-6">
                  <label for="unit" class="form-label required">الوحدة</label>
                  <select
                    id="unit"
                    v-model="form.unit"
                    class="form-select"
                    :class="{ 'is-invalid': errors.unit }"
                  >
                    <option value="">اختر الوحدة</option>
                    <option value="كيلو">كيلو</option>
                    <option value="طن">طن</option>
                    <option value="صندوق">صندوق</option>
                    <option value="كيس">كيس</option>
                    <option value="قطعة">قطعة</option>
                    <option value="لتر">لتر</option>
                    <option value="جالون">جالون</option>
                  </select>
                  <div v-if="errors.unit" class="invalid-feedback">
                    {{ errors.unit[0] }}
                  </div>
                </div>

                <!-- السعر الأساسي -->
                <div class="col-md-6">
                  <label for="starting_price" class="form-label required">السعر الأساسي (ريال)</label>
                  <input
                    id="starting_price"
                    v-model.number="form.starting_price"
                    type="number"
                    step="0.01"
                    min="0.01"
                    class="form-control"
                    :class="{ 'is-invalid': errors.starting_price }"
                    placeholder="0.00"
                  />
                  <div v-if="errors.starting_price" class="invalid-feedback">
                    {{ errors.starting_price[0] }}
                  </div>
                </div>

                <!-- الحد الأدنى للزيادة -->
                <div class="col-md-6">
                  <label for="minimum_increment" class="form-label">الحد الأدنى للزيادة (ريال)</label>
                  <input
                    id="minimum_increment"
                    v-model.number="form.minimum_increment"
                    type="number"
                    step="0.01"
                    min="1"
                    class="form-control"
                    :class="{ 'is-invalid': errors.minimum_increment }"
                    placeholder="10.00"
                  />
                  <div class="form-text">القيمة الافتراضية هي 10 ريال</div>
                  <div v-if="errors.minimum_increment" class="invalid-feedback">
                    {{ errors.minimum_increment[0] }}
                  </div>
                </div>

                <!-- تاريخ البداية -->
                <div class="col-md-6">
                  <label for="start_date" class="form-label required">تاريخ بداية المزاد</label>
                  <input
                    id="start_date"
                    v-model="form.start_date"
                    type="datetime-local"
                    class="form-control"
                    :class="{ 'is-invalid': errors.start_date }"
                    :min="getCurrentDateTime()"
                  />
                  <div v-if="errors.start_date" class="invalid-feedback">
                    {{ errors.start_date[0] }}
                  </div>
                </div>

                <!-- تاريخ النهاية -->
                <div class="col-md-6">
                  <label for="end_date" class="form-label required">تاريخ نهاية المزاد</label>
                  <input
                    id="end_date"
                    v-model="form.end_date"
                    type="datetime-local"
                    class="form-control"
                    :class="{ 'is-invalid': errors.end_date }"
                    :min="form.start_date || getCurrentDateTime()"
                  />
                  <div v-if="errors.end_date" class="invalid-feedback">
                    {{ errors.end_date[0] }}
                  </div>
                </div>

                <!-- الصور -->
                <div class="col-12">
                  <label class="form-label">صور المنتج</label>
                  <div class="mb-3">
                    <input
                      type="file"
                      multiple
                      accept="image/*"
                      class="form-control"
                      @change="handleFileUpload"
                    />
                    <div class="form-text">يمكنك رفع عدة صور للمنتج (اختياري)</div>
                  </div>

                  <!-- معاينة الصور -->
                  <div v-if="form.images && form.images.length > 0" class="row g-2">
                    <div
                      v-for="(image, index) in form.images"
                      :key="index"
                      class="col-md-3"
                    >
                      <div class="image-preview position-relative">
                        <img
                          :src="image"
                          alt="صورة المنتج"
                          class="img-fluid rounded"
                          style="height: 120px; object-fit: cover; width: 100%"
                        />
                        <button
                          type="button"
                          @click="removeImage(index)"
                          class="btn btn-danger btn-sm position-absolute top-0 end-0 m-1"
                          style="border-radius: 50%; width: 24px; height: 24px; padding: 0;"
                        >
                          <i class="fas fa-times" style="font-size: 0.75rem;"></i>
                        </button>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- أزرار الحفظ -->
                <div class="col-12">
                  <hr />
                  <div class="d-flex gap-2 justify-content-end">
                    <button
                      type="button"
                      @click="$router.go(-1)"
                      class="btn btn-outline-secondary"
                    >
                      <i class="fas fa-times"></i>
                      إلغاء
                    </button>
                    <button
                      type="submit"
                      class="btn btn-primary"
                      :disabled="submitting"
                    >
                      <i v-if="submitting" class="fas fa-spinner fa-spin"></i>
                      <i v-else class="fas fa-save"></i>
                      {{ isEditing ? 'حفظ التعديلات' : 'إنشاء المزاد' }}
                    </button>
                  </div>
                </div>
              </div>
            </form>
          </div>
        </div>
      </div>

      <!-- الشريط الجانبي -->
      <div class="col-lg-4">
        <!-- معلومات إضافية -->
        <div class="card">
          <div class="card-header">
            <h6 class="card-title mb-0">
              <i class="fas fa-info-circle text-info"></i>
              نصائح هامة
            </h6>
          </div>
          <div class="card-body">
            <ul class="list-unstyled mb-0">
              <li class="mb-2">
                <i class="fas fa-check-circle text-success"></i>
                اكتب عنواناً واضحاً ووصفاً مفصلاً للمنتج
              </li>
              <li class="mb-2">
                <i class="fas fa-check-circle text-success"></i>
                حدد السعر الأساسي بعناية
              </li>
              <li class="mb-2">
                <i class="fas fa-check-circle text-success"></i>
                اختر وقتاً مناسباً لبداية ونهاية المزاد
              </li>
              <li class="mb-2">
                <i class="fas fa-check-circle text-success"></i>
                أضف صوراً عالية الجودة للمنتج
              </li>
              <li class="mb-0">
                <i class="fas fa-check-circle text-success"></i>
                تأكد من صحة جميع المعلومات قبل النشر
              </li>
            </ul>
          </div>
        </div>

        <!-- معاينة المزاد -->
        <div v-if="form.title" class="card mt-4">
          <div class="card-header">
            <h6 class="card-title mb-0">
              <i class="fas fa-eye text-primary"></i>
              معاينة المزاد
            </h6>
          </div>
          <div class="card-body">
            <h6 class="fw-bold">{{ form.title || 'عنوان المزاد' }}</h6>
            <p class="text-muted small mb-2">{{ truncateText(form.description, 100) || 'وصف المزاد...' }}</p>

            <div class="row g-2 small">
              <div class="col-6">
                <strong>النوع:</strong>
                <br />
                <span class="badge bg-info">{{ getProductTypeLabel(form.product_type) || 'غير محدد' }}</span>
              </div>
              <div class="col-6">
                <strong>الكمية:</strong>
                <br />
                {{ form.quantity || '0' }} {{ form.unit || 'وحدة' }}
              </div>
              <div class="col-6">
                <strong>السعر الأساسي:</strong>
                <br />
                <span class="text-success fw-bold">{{ formatCurrency(form.starting_price) }}</span>
              </div>
              <div class="col-6">
                <strong>الموقع:</strong>
                <br />
                {{ form.location || 'غير محدد' }}
              </div>
            </div>

            <hr />

            <div class="small">
              <div class="mb-1">
                <strong>بداية المزاد:</strong> {{ formatDate(form.start_date) || 'غير محدد' }}
              </div>
              <div>
                <strong>نهاية المزاد:</strong> {{ formatDate(form.end_date) || 'غير محدد' }}
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useAuctionsStore } from '../../stores/auctions'

export default {
  name: 'AuctionForm',
  setup() {
    const router = useRouter()
    const route = useRoute()
    const auctionsStore = useAuctionsStore()

    // المتغيرات المتفاعلة
    const submitting = ref(false)
    const errors = ref({})

    // نموذج البيانات
    const form = reactive({
      title: '',
      description: '',
      product_type: '',
      quantity: null,
      unit: '',
      starting_price: null,
      minimum_increment: 10.00,
      start_date: '',
      end_date: '',
      location: '',
      images: []
    })

    // البيانات المحسوبة
    const isEditing = computed(() => !!route.params.id)
    const auctionId = computed(() => route.params.id)

    // الوظائف
    const getCurrentDateTime = () => {
      const now = new Date()
      now.setMinutes(now.getMinutes() - now.getTimezoneOffset())
      return now.toISOString().slice(0, 16)
    }

    const loadAuction = async () => {
      if (!isEditing.value) return

      try {
        const auction = await auctionsStore.fetchAuction(auctionId.value)

        // ملء النموذج بالبيانات الحالية
        Object.keys(form).forEach(key => {
          if (key === 'start_date' || key === 'end_date') {
            // تحويل التاريخ للصيغة المطلوبة للـ input datetime-local
            form[key] = auction[key] ? new Date(auction[key]).toISOString().slice(0, 16) : ''
          } else {
            form[key] = auction[key] || (key === 'images' ? [] : '')
          }
        })
      } catch (error) {
        console.error('خطأ في تحميل بيانات المزاد:', error)
        router.push({ name: 'auctions.index' })
      }
    }

    const handleFileUpload = (event) => {
      const files = Array.from(event.target.files)

      files.forEach(file => {
        if (file && file.type.startsWith('image/')) {
          const reader = new FileReader()
          reader.onload = (e) => {
            form.images.push(e.target.result)
          }
          reader.readAsDataURL(file)
        }
      })

      // إعادة تعيين قيمة input الملف
      event.target.value = ''
    }

    const removeImage = (index) => {
      form.images.splice(index, 1)
    }

    const validateForm = () => {
      errors.value = {}

      if (!form.title.trim()) {
        errors.value.title = ['العنوان مطلوب']
      }

      if (!form.description.trim()) {
        errors.value.description = ['الوصف مطلوب']
      }

      if (!form.product_type) {
        errors.value.product_type = ['نوع المنتج مطلوب']
      }

      if (!form.quantity || form.quantity <= 0) {
        errors.value.quantity = ['الكمية مطلوبة ويجب أن تكون أكبر من الصفر']
      }

      if (!form.unit) {
        errors.value.unit = ['الوحدة مطلوبة']
      }

      if (!form.starting_price || form.starting_price <= 0) {
        errors.value.starting_price = ['السعر الأساسي مطلوب ويجب أن يكون أكبر من الصفر']
      }

      if (!form.start_date) {
        errors.value.start_date = ['تاريخ البداية مطلوب']
      }

      if (!form.end_date) {
        errors.value.end_date = ['تاريخ النهاية مطلوب']
      }

      if (form.start_date && form.end_date && new Date(form.start_date) >= new Date(form.end_date)) {
        errors.value.end_date = ['تاريخ النهاية يجب أن يكون بعد تاريخ البداية']
      }

      if (form.minimum_increment && form.minimum_increment < 1) {
        errors.value.minimum_increment = ['الحد الأدنى للزيادة يجب أن يكون 1 ريال على الأقل']
      }

      return Object.keys(errors.value).length === 0
    }

    const submitForm = async () => {
      if (!validateForm()) {
        return
      }

      submitting.value = true
      errors.value = {}

      try {
        const formData = { ...form }

        if (isEditing.value) {
          await auctionsStore.updateAuction(auctionId.value, formData)
        } else {
          await auctionsStore.createAuction(formData)
        }

        router.push({ name: 'auctions.index' })
      } catch (error) {
        if (error.response?.data?.errors) {
          errors.value = error.response.data.errors
        } else {
          console.error('خطأ في حفظ المزاد:', error)
        }
      } finally {
        submitting.value = false
      }
    }

    // وظائف التنسيق
    const formatCurrency = (amount) => {
      if (!amount) return '0 ريال'
      return new Intl.NumberFormat('ar-YE', {
        style: 'currency',
        currency: 'YER'
      }).format(amount)
    }

    const formatDate = (date) => {
      if (!date) return ''
      return new Intl.DateTimeFormat('ar-YE', {
        year: 'numeric',
        month: 'short',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
      }).format(new Date(date))
    }

    const truncateText = (text, length) => {
      if (!text) return ''
      return text.length > length ? text.substring(0, length) + '...' : text
    }

    const getProductTypeLabel = (type) => {
      const types = {
        fruits: 'فواكه',
        vegetables: 'خضروات',
        grains: 'حبوب',
        livestock: 'مواشي',
        dairy: 'ألبان',
        other: 'أخرى'
      }
      return types[type] || ''
    }

    // دورة حياة المكون
    onMounted(() => {
      loadAuction()
    })

    return {
      // المتغيرات
      form,
      submitting,
      errors,
      isEditing,

      // الوظائف
      getCurrentDateTime,
      handleFileUpload,
      removeImage,
      submitForm,

      // وظائف التنسيق
      formatCurrency,
      formatDate,
      truncateText,
      getProductTypeLabel
    }
  }
}
</script>

<style scoped>
.auction-form {
  padding: 1rem 0;
}

.required::after {
  content: " *";
  color: #dc3545;
}

.image-preview {
  border: 2px dashed #dee2e6;
  border-radius: 0.375rem;
  overflow: hidden;
}

.image-preview:hover {
  border-color: #6c757d;
}

.card {
  box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
  border: 1px solid rgba(0, 0, 0, 0.125);
}

.btn-primary:disabled {
  opacity: 0.6;
}

@media (max-width: 768px) {
  .d-flex.justify-content-between {
    flex-direction: column;
    gap: 1rem;
  }
}
</style>

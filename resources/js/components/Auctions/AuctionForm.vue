<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-gavel agricultural-icon"></i>
            <h3 class="card-title">{{ isEditing ? 'تعديل المزاد' : 'إنشاء مزاد جديد' }}</h3>
            <p class="card-subtitle">{{ isEditing ? 'تعديل بيانات المزاد' : 'إضافة مزاد جديد لبيع المنتجات الزراعية' }}</p>
          </div>
          <div class="header-actions">
            <button
              @click="$router.go(-1)"
              class="agricultural-btn secondary-btn"
            >
              <i class="fas fa-arrow-right"></i>
              رجوع
            </button>
          </div>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <div class="form-container">
          <div class="row">
            <!-- النموذج الرئيسي -->
            <div class="col-lg-8">
              <div class="form-section">
                <div class="section-header">
                  <i class="fas fa-gavel section-icon"></i>
                  <h4 class="section-title">بيانات المزاد</h4>
                </div>

                <form @submit.prevent="submitForm" class="agricultural-form">
                  <div class="form-grid">
                    <!-- العنوان -->
                    <div class="form-group full-width">
                      <label for="title" class="form-label required">
                        <i class="fas fa-heading label-icon"></i>
                        عنوان المزاد
                      </label>
                      <div class="input-container">
                        <i class="fas fa-pen input-icon"></i>
                        <input
                          id="title"
                          v-model="form.title"
                          type="text"
                          class="form-input"
                          :class="{ 'error': errors.title }"
                          placeholder="أدخل عنوان المزاد..."
                          maxlength="255"
                        />
                      </div>
                      <div v-if="errors.title" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.title[0] }}
                      </div>
                    </div>

                    <!-- الوصف -->
                    <div class="form-group full-width">
                      <label for="description" class="form-label required">
                        <i class="fas fa-align-left label-icon"></i>
                        وصف المزاد
                      </label>
                      <div class="input-container">
                        <i class="fas fa-file-alt input-icon"></i>
                        <textarea
                          id="description"
                          v-model="form.description"
                          class="form-input textarea"
                          :class="{ 'error': errors.description }"
                          rows="5"
                          placeholder="اكتب وصفاً مفصلاً للمنتج المعروض في المزاد..."
                        ></textarea>
                      </div>
                      <div v-if="errors.description" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.description[0] }}
                      </div>
                    </div>

                    <!-- نوع المنتج والموقع -->
                    <div class="form-group">
                      <label for="product_type" class="form-label required">
                        <i class="fas fa-tag label-icon"></i>
                        نوع المنتج
                      </label>
                      <div class="input-container">
                        <i class="fas fa-box input-icon"></i>
                        <select
                          id="product_type"
                          v-model="form.product_type"
                          class="form-input"
                          :class="{ 'error': errors.product_type }"
                        >
                          <option value="">اختر نوع المنتج</option>
                          <option value="fruits">فواكه</option>
                          <option value="vegetables">خضروات</option>
                          <option value="grains">حبوب</option>
                          <option value="livestock">مواشي</option>
                          <option value="dairy">ألبان</option>
                          <option value="other">أخرى</option>
                        </select>
                      </div>
                      <div v-if="errors.product_type" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.product_type[0] }}
                      </div>
                    </div>

                    <div class="form-group">
                      <label for="location" class="form-label">
                        <i class="fas fa-map-marker-alt label-icon"></i>
                        الموقع
                      </label>
                      <div class="input-container">
                        <i class="fas fa-location-dot input-icon"></i>
                        <input
                          id="location"
                          v-model="form.location"
                          type="text"
                          class="form-input"
                          :class="{ 'error': errors.location }"
                          placeholder="المحافظة، المديرية..."
                        />
                      </div>
                      <div v-if="errors.location" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.location[0] }}
                      </div>
                    </div>

                    <!-- الكمية والوحدة -->
                    <div class="form-group">
                      <label for="quantity" class="form-label required">
                        <i class="fas fa-weight-scale label-icon"></i>
                        الكمية
                      </label>
                      <div class="input-container">
                        <i class="fas fa-hashtag input-icon"></i>
                        <input
                          id="quantity"
                          v-model.number="form.quantity"
                          type="number"
                          step="0.01"
                          min="0.01"
                          class="form-input"
                          :class="{ 'error': errors.quantity }"
                          placeholder="0"
                        />
                      </div>
                      <div v-if="errors.quantity" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.quantity[0] }}
                      </div>
                    </div>

                    <div class="form-group">
                      <label for="unit" class="form-label required">
                        <i class="fas fa-ruler label-icon"></i>
                        الوحدة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-balance-scale input-icon"></i>
                        <select
                          id="unit"
                          v-model="form.unit"
                          class="form-input"
                          :class="{ 'error': errors.unit }"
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
                      </div>
                      <div v-if="errors.unit" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.unit[0] }}
                      </div>
                    </div>

                    <!-- السعر الأساسي والحد الأدنى للزيادة -->
                    <div class="form-group">
                      <label for="starting_price" class="form-label required">
                        <i class="fas fa-money-bill-wave label-icon"></i>
                        السعر الأساسي
                      </label>
                      <div class="input-container">
                        <i class="fas fa-coins input-icon"></i>
                        <input
                          id="starting_price"
                          v-model.number="form.starting_price"
                          type="number"
                          step="0.01"
                          min="0.01"
                          class="form-input"
                          :class="{ 'error': errors.starting_price }"
                          placeholder="0.00"
                        />
                      </div>
                      <div class="input-hint">ريال يمني</div>
                      <div v-if="errors.starting_price" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.starting_price[0] }}
                      </div>
                    </div>

                    <div class="form-group">
                      <label for="minimum_increment" class="form-label">
                        <i class="fas fa-arrow-up label-icon"></i>
                        الحد الأدنى للزيادة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-plus-circle input-icon"></i>
                        <input
                          id="minimum_increment"
                          v-model.number="form.minimum_increment"
                          type="number"
                          step="0.01"
                          min="1"
                          class="form-input"
                          :class="{ 'error': errors.minimum_increment }"
                          placeholder="10.00"
                        />
                      </div>
                      <div class="input-hint">القيمة الافتراضية: 10 ريال</div>
                      <div v-if="errors.minimum_increment" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.minimum_increment[0] }}
                      </div>
                    </div>

                    <!-- تاريخ البداية والنهاية -->
                    <div class="form-group">
                      <label for="start_date" class="form-label required">
                        <i class="fas fa-calendar-plus label-icon"></i>
                        تاريخ البداية
                      </label>
                      <div class="input-container">
                        <i class="fas fa-clock input-icon"></i>
                        <input
                          id="start_date"
                          v-model="form.start_date"
                          type="datetime-local"
                          class="form-input"
                          :class="{ 'error': errors.start_date }"
                          :min="getCurrentDateTime()"
                        />
                      </div>
                      <div v-if="errors.start_date" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.start_date[0] }}
                      </div>
                    </div>

                    <div class="form-group">
                      <label for="end_date" class="form-label required">
                        <i class="fas fa-calendar-minus label-icon"></i>
                        تاريخ النهاية
                      </label>
                      <div class="input-container">
                        <i class="fas fa-hourglass-end input-icon"></i>
                        <input
                          id="end_date"
                          v-model="form.end_date"
                          type="datetime-local"
                          class="form-input"
                          :class="{ 'error': errors.end_date }"
                          :min="form.start_date || getCurrentDateTime()"
                        />
                      </div>
                      <div v-if="errors.end_date" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.end_date[0] }}
                      </div>
                    </div>

                    <!-- رفع الصور -->
                    <div class="form-group full-width">
                      <label class="form-label">
                        <i class="fas fa-images label-icon"></i>
                        صور المنتج
                      </label>
                      <div class="file-upload-container">
                        <input
                          type="file"
                          multiple
                          accept="image/*"
                          class="file-input"
                          @change="handleFileUpload"
                          id="imageUpload"
                        />
                        <label for="imageUpload" class="file-upload-label">
                          <i class="fas fa-cloud-upload-alt upload-icon"></i>
                          <span class="upload-text">رفع الصور</span>
                          <span class="upload-hint">يمكنك رفع عدة صور للمنتج</span>
                        </label>
                      </div>

                      <!-- معاينة الصور -->
                      <div v-if="form.images && form.images.length > 0" class="images-preview">
                        <h6 class="preview-title">الصور المرفوعة:</h6>
                        <div class="images-grid">
                          <div
                            v-for="(image, index) in form.images"
                            :key="index"
                            class="image-item"
                          >
                            <div class="image-container">
                              <img
                                :src="image"
                                alt="صورة المنتج"
                                class="preview-image"
                              />
                              <button
                                type="button"
                                @click="removeImage(index)"
                                class="remove-image-btn"
                                title="حذف الصورة"
                              >
                                <i class="fas fa-times"></i>
                              </button>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>

                    <!-- أزرار الحفظ -->
                    <div class="form-group full-width form-actions">
                      <div class="actions-container">
                        <button
                          type="button"
                          @click="$router.go(-1)"
                          class="agricultural-btn secondary-btn"
                        >
                          <i class="fas fa-times"></i>
                          إلغاء
                        </button>
                        <button
                          type="submit"
                          class="agricultural-btn primary-btn"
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

            <!-- الشريط الجانبي -->
            <div class="col-lg-4">
              <!-- نصائح هامة -->
              <div class="sidebar-card">
                <div class="card-header">
                  <i class="fas fa-lightbulb card-icon"></i>
                  <h5 class="card-title">نصائح هامة</h5>
                </div>
                <div class="card-body">
                  <ul class="tips-list">
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">اكتب عنواناً واضحاً ووصفاً مفصلاً للمنتج</span>
                    </li>
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">حدد السعر الأساسي بعناية</span>
                    </li>
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">اختر وقتاً مناسباً لبداية ونهاية المزاد</span>
                    </li>
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">أضف صوراً عالية الجودة للمنتج</span>
                    </li>
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">تأكد من صحة جميع المعلومات قبل النشر</span>
                    </li>
                  </ul>
                </div>
              </div>

              <!-- معاينة المزاد -->
              <div v-if="form.title" class="sidebar-card preview-card">
                <div class="card-header">
                  <i class="fas fa-eye card-icon"></i>
                  <h5 class="card-title">معاينة المزاد</h5>
                </div>
                <div class="card-body">
                  <div class="preview-content">
                    <h6 class="preview-auction-title">{{ form.title }}</h6>
                    <p class="preview-auction-description">{{ truncateText(form.description, 100) || 'وصف المزاد...' }}</p>

                    <div class="preview-details">
                      <div class="detail-item">
                        <span class="detail-label">النوع:</span>
                        <span class="detail-value badge" :class="getProductTypeClass(form.product_type)">
                          {{ getProductTypeLabel(form.product_type) || 'غير محدد' }}
                        </span>
                      </div>

                      <div class="detail-item">
                        <span class="detail-label">الكمية:</span>
                        <span class="detail-value">
                          {{ form.quantity || '0' }} {{ form.unit || 'وحدة' }}
                        </span>
                      </div>

                      <div class="detail-item">
                        <span class="detail-label">السعر الأساسي:</span>
                        <span class="detail-value price">{{ formatCurrency(form.starting_price) }}</span>
                      </div>

                      <div class="detail-item">
                        <span class="detail-label">الموقع:</span>
                        <span class="detail-value">{{ form.location || 'غير محدد' }}</span>
                      </div>
                    </div>

                    <div class="preview-dates">
                      <div class="date-item">
                        <i class="fas fa-calendar-alt date-icon"></i>
                        <div>
                          <div class="date-label">بداية المزاد:</div>
                          <div class="date-value">{{ formatDate(form.start_date) || 'غير محدد' }}</div>
                        </div>
                      </div>

                      <div class="date-item">
                        <i class="fas fa-calendar-times date-icon"></i>
                        <div>
                          <div class="date-label">نهاية المزاد:</div>
                          <div class="date-value">{{ formatDate(form.end_date) || 'غير محدد' }}</div>
                        </div>
                      </div>
                    </div>
                  </div>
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

      const submitting = ref(false)
      const errors = ref({})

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

      const isEditing = computed(() => !!route.params.id)
      const auctionId = computed(() => route.params.id)

      const getCurrentDateTime = () => {
        const now = new Date()
        now.setMinutes(now.getMinutes() - now.getTimezoneOffset())
        return now.toISOString().slice(0, 16)
      }

      const loadAuction = async () => {
        if (!isEditing.value) return

        try {
          const auction = await auctionsStore.fetchAuction(auctionId.value)
          Object.keys(form).forEach(key => {
            if (key === 'start_date' || key === 'end_date') {
              form[key] = auction[key] ? new Date(auction[key]).toISOString().slice(0, 16) : ''
            } else if (key === 'images') {
              // تحميل الصور من عدة مصادر محتملة
              form.images = []
              
              // 1. صور المزاد المباشرة
              if (auction.images && Array.isArray(auction.images) && auction.images.length > 0) {
                form.images = [...auction.images]
              }
              // 2. صور من media (Laravel Media Library)
              else if (auction.media && Array.isArray(auction.media) && auction.media.length > 0) {
                form.images = auction.media.map(media => media.original_url || media.url)
              }
              // 3. صور المنتج إذا كان المزاد مرتبط بمنتج
              else if (auction.product && auction.product.media && Array.isArray(auction.product.media) && auction.product.media.length > 0) {
                form.images = auction.product.media.map(media => media.original_url || media.url)
              }
              // 4. صورة واحدة من image_url
              else if (auction.image_url) {
                form.images = [auction.image_url]
              }
              // 5. صورة المنتج
              else if (auction.product && auction.product.image_url) {
                form.images = [auction.product.image_url]
              }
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
        event.target.value = ''
      }

      const removeImage = (index) => {
        form.images.splice(index, 1)
      }

      const validateForm = () => {
        errors.value = {}
        if (!form.title.trim()) errors.value.title = ['العنوان مطلوب']
        if (!form.description.trim()) errors.value.description = ['الوصف مطلوب']
        if (!form.product_type) errors.value.product_type = ['نوع المنتج مطلوب']
        if (!form.quantity || form.quantity <= 0) errors.value.quantity = ['الكمية مطلوبة ويجب أن تكون أكبر من الصفر']
        if (!form.unit) errors.value.unit = ['الوحدة مطلوبة']
        if (!form.starting_price || form.starting_price <= 0) errors.value.starting_price = ['السعر الأساسي مطلوب ويجب أن يكون أكبر من الصفر']
        if (!form.start_date) errors.value.start_date = ['تاريخ البداية مطلوب']
        if (!form.end_date) errors.value.end_date = ['تاريخ النهاية مطلوب']
        if (form.start_date && form.end_date && new Date(form.start_date) >= new Date(form.end_date)) {
          errors.value.end_date = ['تاريخ النهاية يجب أن يكون بعد تاريخ البداية']
        }
        if (form.minimum_increment && form.minimum_increment < 1) {
          errors.value.minimum_increment = ['الحد الأدنى للزيادة يجب أن يكون 1 ريال على الأقل']
        }
        return Object.keys(errors.value).length === 0
      }

      const submitForm = async () => {
        if (!validateForm()) return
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

      const getProductTypeClass = (type) => {
        const classes = {
          fruits: 'fruits-badge',
          vegetables: 'vegetables-badge',
          grains: 'grains-badge',
          livestock: 'livestock-badge',
          dairy: 'dairy-badge',
          other: 'other-badge'
        }
        return classes[type] || 'other-badge'
      }

      onMounted(() => {
        loadAuction()
      })

      return {
        form,
        submitting,
        errors,
        isEditing,
        getCurrentDateTime,
        handleFileUpload,
        removeImage,
        submitForm,
        formatCurrency,
        formatDate,
        truncateText,
        getProductTypeLabel,
        getProductTypeClass
      }
    }
  }
  </script>

  <style scoped>
  /* تصميم زراعي موحد - ألوان خضراء */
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
    flex-direction: column;
    gap: 5px;
  }

  .agricultural-icon {
    font-size: 28px;
    color: #c8e6c9;
    margin-bottom: 10px;
  }

  .card-title {
    color: white;
    font-weight: 700;
    font-size: 1.5rem;
    margin: 0;
  }

  .card-subtitle {
    color: #e3f2fd;
    font-size: 0.9rem;
    margin: 0;
  }

  .agricultural-body {
    padding: 25px;
  }

  /* أزرار زراعية */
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

  .secondary-btn {
    background: #f5f5f5;
    color: #616161;
  }

  .secondary-btn:hover:not(:disabled) {
    background: #eeeeee;
  }

  .agricultural-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
  }

  /* قسم النموذج */
  .form-container {
    background: white;
    border-radius: 12px;
  }

  .form-section {
    background: white;
    border-radius: 12px;
    padding: 25px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  }

  .section-header {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 25px;
    padding-bottom: 15px;
    border-bottom: 2px solid #e8f5e9;
  }

  .section-icon {
    font-size: 24px;
    color: #4caf50;
  }

  .section-title {
    color: #2e7d32;
    font-weight: 700;
    font-size: 1.2rem;
    margin: 0;
  }

  /* النموذج الزراعي */
  .agricultural-form {
    margin-top: 20px;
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

  .form-label {
    font-weight: 600;
    color: #424242;
    font-size: 0.9rem;
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .form-label.required::after {
    content: "*";
    color: #f44336;
    margin-right: 5px;
  }

  .label-icon {
    color: #4caf50;
    font-size: 14px;
    width: 16px;
  }

  .input-container {
    position: relative;
  }

  .input-icon {
    position: absolute;
    right: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #9e9e9e;
  }

  .form-input {
    width: 100%;
    padding: 12px 45px 12px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
    background: white;
  }

  .form-input:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
  }

  .form-input.error {
    border-color: #f44336;
  }

  .form-input.error:focus {
    box-shadow: 0 0 0 3px rgba(244, 67, 54, 0.2);
  }

  .form-input.textarea {
    min-height: 120px;
    resize: vertical;
    font-family: inherit;
  }

  .input-hint {
    font-size: 0.8rem;
    color: #9e9e9e;
    margin-top: 4px;
  }

  .error-message {
    display: flex;
    align-items: center;
    gap: 6px;
    color: #f44336;
    font-size: 0.85rem;
    margin-top: 4px;
  }

  /* رفع الملفات */
  .file-upload-container {
    position: relative;
  }

  .file-input {
    position: absolute;
    width: 0;
    height: 0;
    opacity: 0;
  }

  .file-upload-label {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 40px 20px;
    border: 2px dashed #4caf50;
    border-radius: 10px;
    background: #f1f8e9;
    cursor: pointer;
    transition: all 0.3s ease;
    text-align: center;
  }

  .file-upload-label:hover {
    background: #e8f5e9;
    border-color: #388e3c;
  }

  .upload-icon {
    font-size: 48px;
    color: #4caf50;
    margin-bottom: 10px;
  }

  .upload-text {
    font-weight: 600;
    color: #2e7d32;
    margin-bottom: 5px;
    font-size: 1.1rem;
  }

  .upload-hint {
    color: #757575;
    font-size: 0.9rem;
  }

  /* معاينة الصور */
  .images-preview {
    margin-top: 20px;
  }

  .preview-title {
    font-weight: 600;
    color: #424242;
    margin-bottom: 15px;
    font-size: 0.95rem;
  }

  .images-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 10px;
  }

  .image-item {
    aspect-ratio: 1/1;
  }

  .image-container {
    position: relative;
    width: 100%;
    height: 100%;
    border-radius: 8px;
    overflow: hidden;
  }

  .preview-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
  }

  .remove-image-btn {
    position: absolute;
    top: 5px;
    left: 5px;
    width: 30px;
    height: 30px;
    border-radius: 50%;
    background: rgba(244, 67, 54, 0.9);
    color: white;
    border: none;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
  }

  .remove-image-btn:hover {
    background: #d32f2f;
    transform: scale(1.1);
  }

  /* أزرار النموذج */
  .form-actions {
    margin-top: 20px;
    padding-top: 20px;
    border-top: 1px solid #f0f0f0;
  }

  .actions-container {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
  }

  /* الشريط الجانبي */
  .sidebar-card {
    background: white;
    border-radius: 12px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
    margin-bottom: 20px;
    overflow: hidden;
  }

  .sidebar-card .card-header {
    background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
    padding: 15px 20px;
    border-bottom: 1px solid #e0e0e0;
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .card-icon {
    color: #4caf50;
    font-size: 18px;
  }

  .card-title {
    color: #2e7d32;
    font-weight: 600;
    font-size: 1rem;
    margin: 0;
  }

  .sidebar-card .card-body {
    padding: 20px;
  }

  /* قائمة النصائح */
  .tips-list {
    list-style: none;
    padding: 0;
    margin: 0;
  }

  .tip-item {
    display: flex;
    align-items: flex-start;
    gap: 10px;
    margin-bottom: 15px;
  }

  .tip-item:last-child {
    margin-bottom: 0;
  }

  .tip-icon {
    color: #4caf50;
    font-size: 16px;
    margin-top: 2px;
    flex-shrink: 0;
  }

  .tip-text {
    color: #616161;
    font-size: 0.9rem;
    line-height: 1.5;
  }

  /* معاينة المزاد */
  .preview-card {
    background: linear-gradient(135deg, #f9fbe7 0%, #f1f8e9 100%);
  }

  .preview-content {
    display: flex;
    flex-direction: column;
    gap: 15px;
  }

  .preview-auction-title {
    color: #2e7d32;
    font-weight: 700;
    font-size: 1.1rem;
    margin: 0;
    text-align: center;
  }

  .preview-auction-description {
    color: #616161;
    font-size: 0.85rem;
    line-height: 1.5;
    text-align: center;
    margin: 0;
  }

  .preview-details {
    display: flex;
    flex-direction: column;
    gap: 10px;
  }

  .detail-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 8px 0;
    border-bottom: 1px dashed #e0e0e0;
  }

  .detail-item:last-child {
    border-bottom: none;
  }

  .detail-label {
    font-weight: 600;
    color: #424242;
    font-size: 0.85rem;
  }

  .detail-value {
    font-size: 0.85rem;
    color: #616161;
  }

  .detail-value.price {
    color: #2e7d32;
    font-weight: 700;
    font-size: 1rem;
  }

  .detail-value.badge {
    padding: 4px 8px;
    border-radius: 12px;
    font-size: 0.75rem;
    font-weight: 600;
  }

  .fruits-badge {
    background: linear-gradient(135deg, #f44336 0%, #ef5350 100%);
    color: white;
  }

  .vegetables-badge {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    color: white;
  }

  .grains-badge {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
    color: white;
  }

  .livestock-badge {
    background: linear-gradient(135deg, #795548 0%, #a1887f 100%);
    color: white;
  }

  .dairy-badge {
    background: linear-gradient(135deg, #2196f3 0%, #64b5f6 100%);
    color: white;
  }

  .other-badge {
    background: linear-gradient(135deg, #9e9e9e 0%, #e0e0e0 100%);
    color: white;
  }

  .preview-dates {
    display: flex;
    flex-direction: column;
    gap: 12px;
    margin-top: 10px;
    padding-top: 15px;
    border-top: 2px solid #e8f5e9;
  }

  .date-item {
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .date-icon {
    color: #4caf50;
    font-size: 16px;
    width: 20px;
  }

  .date-label {
    font-size: 0.8rem;
    color: #757575;
  }

  .date-value {
    font-size: 0.9rem;
    color: #424242;
    font-weight: 500;
  }

  /* تأثيرات حركية */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .agricultural-card {
    animation: fadeIn 0.6s ease-out;
  }

  .form-section,
  .sidebar-card {
    animation: fadeIn 0.5s ease-out;
  }

  /* تصميم متجاوب */
  @media (max-width: 992px) {
    .header-content {
      flex-direction: column;
      align-items: flex-start;
      gap: 15px;
    }

    .header-actions {
      width: 100%;
      justify-content: flex-start;
    }

    .form-grid {
      grid-template-columns: 1fr;
    }

    .images-grid {
      grid-template-columns: repeat(2, 1fr);
    }
  }

  @media (max-width: 768px) {
    .agricultural-body {
      padding: 15px;
    }

    .form-section,
    .sidebar-card {
      padding: 20px;
    }

    .actions-container {
      flex-direction: column;
    }

    .agricultural-btn {
      width: 100%;
      justify-content: center;
    }
  }

  @media (max-width: 576px) {
    .images-grid {
      grid-template-columns: 1fr;
    }

    .detail-item {
      flex-direction: column;
      align-items: flex-start;
      gap: 5px;
    }
  }
  </style>

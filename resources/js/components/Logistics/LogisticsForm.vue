<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-truck agricultural-icon"></i>
            <h3 class="card-title">{{ isEditing ? 'تعديل الخدمة اللوجستية' : 'إنشاء خدمة لوجستية جديدة' }}</h3>
            <p class="card-subtitle">{{ isEditing ? 'تعديل بيانات الخدمة اللوجستية' : 'إضافة خدمة لوجستية جديدة للنقل والتخزين' }}</p>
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
                  <i class="fas fa-truck section-icon"></i>
                  <h4 class="section-title">بيانات الخدمة اللوجستية</h4>
                </div>

                <form @submit.prevent="submitForm" class="agricultural-form">
                  <div class="form-grid">
                    <!-- اسم الخدمة -->
                    <div class="form-group full-width">
                      <label for="name" class="form-label required">
                        <i class="fas fa-tag label-icon"></i>
                        اسم الخدمة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-pen input-icon"></i>
                        <input
                          id="name"
                          v-model="form.name"
                          type="text"
                          class="form-input"
                          :class="{ 'error': errors.name }"
                          placeholder="أدخل اسم الخدمة..."
                          maxlength="255"
                        />
                      </div>
                      <div v-if="errors.name" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.name[0] }}
                      </div>
                    </div>

                    <!-- وصف الخدمة -->
                    <div class="form-group full-width">
                      <label for="description" class="form-label required">
                        <i class="fas fa-align-left label-icon"></i>
                        وصف الخدمة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-file-alt input-icon"></i>
                        <textarea
                          id="description"
                          v-model="form.description"
                          class="form-input textarea"
                          :class="{ 'error': errors.description }"
                          rows="5"
                          placeholder="اكتب وصفاً مفصلاً للخدمة اللوجستية..."
                        ></textarea>
                      </div>
                      <div v-if="errors.description" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.description[0] }}
                      </div>
                    </div>

                    <!-- نوع الخدمة ومقدم الخدمة -->
                    <div class="form-group">
                      <label for="service_type" class="form-label required">
                        <i class="fas fa-cogs label-icon"></i>
                        نوع الخدمة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-truck-loading input-icon"></i>
                        <select
                          id="service_type"
                          v-model="form.service_type"
                          class="form-input"
                          :class="{ 'error': errors.service_type }"
                        >
                          <option value="">اختر نوع الخدمة</option>
                          <option value="transport">نقل</option>
                          <option value="storage">تخزين</option>
                          <option value="packaging">تعبئة وتغليف</option>
                          <option value="delivery">توصيل</option>
                          <option value="cold_chain">سلسلة تبريد</option>
                          <option value="other">أخرى</option>
                        </select>
                      </div>
                      <div v-if="errors.service_type" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.service_type[0] }}
                      </div>
                    </div>

                    <div class="form-group">
                      <label for="provider_name" class="form-label required">
                        <i class="fas fa-building label-icon"></i>
                        اسم مقدم الخدمة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-user-tie input-icon"></i>
                        <input
                          id="provider_name"
                          v-model="form.provider_name"
                          type="text"
                          class="form-input"
                          :class="{ 'error': errors.provider_name }"
                          placeholder="اسم الشركة أو مقدم الخدمة..."
                          maxlength="255"
                        />
                      </div>
                      <div v-if="errors.provider_name" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.provider_name[0] }}
                      </div>
                    </div>

                    <!-- هاتف وإيميل مقدم الخدمة -->
                    <div class="form-group">
                      <label for="provider_phone" class="form-label required">
                        <i class="fas fa-phone label-icon"></i>
                        هاتف مقدم الخدمة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-mobile-alt input-icon"></i>
                        <input
                          id="provider_phone"
                          v-model="form.provider_phone"
                          type="tel"
                          class="form-input"
                          :class="{ 'error': errors.provider_phone }"
                          placeholder="779991596"
                          maxlength="20"
                        />
                      </div>
                      <div v-if="errors.provider_phone" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.provider_phone[0] }}
                      </div>
                    </div>

                    <div class="form-group">
                      <label for="provider_email" class="form-label">
                        <i class="fas fa-envelope label-icon"></i>
                        إيميل مقدم الخدمة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-at input-icon"></i>
                        <input
                          id="provider_email"
                          v-model="form.provider_email"
                          type="email"
                          class="form-input"
                          :class="{ 'error': errors.provider_email }"
                          placeholder="provider@example.com"
                        />
                      </div>
                      <div v-if="errors.provider_email" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.provider_email[0] }}
                      </div>
                    </div>

                    <!-- المناطق المغطاة -->
                    <div class="form-group full-width">
                      <label for="coverage_areas" class="form-label required">
                        <i class="fas fa-map-marked-alt label-icon"></i>
                        المناطق المغطاة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-globe-asia input-icon"></i>
                        <textarea
                          id="coverage_areas"
                          v-model="form.coverage_areas"
                          class="form-input textarea"
                          :class="{ 'error': errors.coverage_areas }"
                          rows="3"
                          placeholder="صنعاء، عدن، تعز، الحديدة، إب..."
                        ></textarea>
                      </div>
                      <div class="input-hint">اذكر المحافظات والمديريات التي تغطيها الخدمة</div>
                      <div v-if="errors.coverage_areas" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.coverage_areas[0] }}
                      </div>
                    </div>

                    <!-- السعر الأساسي ونوع التسعير -->
                    <div class="form-group">
                      <label for="base_price" class="form-label required">
                        <i class="fas fa-money-bill-wave label-icon"></i>
                        السعر الأساسي
                      </label>
                      <div class="input-container">
                        <i class="fas fa-coins input-icon"></i>
                        <input
                          id="base_price"
                          v-model.number="form.base_price"
                          type="number"
                          step="0.01"
                          min="0"
                          class="form-input"
                          :class="{ 'error': errors.base_price }"
                          placeholder="0.00"
                        />
                      </div>
                      <div class="input-hint">ريال يمني</div>
                      <div v-if="errors.base_price" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.base_price[0] }}
                      </div>
                    </div>

                    <div class="form-group">
                      <label for="pricing_type" class="form-label required">
                        <i class="fas fa-chart-line label-icon"></i>
                        نوع التسعير
                      </label>
                      <div class="input-container">
                        <i class="fas fa-percentage input-icon"></i>
                        <select
                          id="pricing_type"
                          v-model="form.pricing_type"
                          class="form-input"
                          :class="{ 'error': errors.pricing_type }"
                        >
                          <option value="">اختر نوع التسعير</option>
                          <option value="fixed">ثابت</option>
                          <option value="per_km">بالكيلومتر</option>
                          <option value="per_kg">بالكيلو</option>
                          <option value="per_hour">بالساعة</option>
                          <option value="negotiable">قابل للتفاوض</option>
                        </select>
                      </div>
                      <div v-if="errors.pricing_type" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.pricing_type[0] }}
                      </div>
                    </div>

                    <!-- أنواع المركبات -->
                    <div class="form-group full-width">
                      <label class="form-label">
                        <i class="fas fa-truck-moving label-icon"></i>
                        أنواع المركبات
                      </label>
                      <div class="vehicle-types-container">
                        <div class="vehicle-input-group">
                          <div class="input-container">
                            <i class="fas fa-plus-circle input-icon"></i>
                            <input
                              v-model="newVehicleType"
                              type="text"
                              class="form-input"
                              placeholder="نوع المركبة (مثل: شاحنة صغيرة، شاحنة كبيرة، مبردة...)"
                              @keyup.enter="addVehicleType"
                            />
                          </div>
                          <button
                            type="button"
                            @click="addVehicleType"
                            class="agricultural-btn primary-btn small-btn"
                          >
                            <i class="fas fa-plus"></i>
                            إضافة
                          </button>
                        </div>

                        <!-- عرض أنواع المركبات -->
                        <div v-if="form.vehicle_types && form.vehicle_types.length > 0" class="vehicle-types-list">
                          <div class="vehicles-grid">
                            <div
                              v-for="(vehicleType, index) in form.vehicle_types"
                              :key="index"
                              class="vehicle-type-item"
                            >
                              <div class="vehicle-type-content">
                                <i class="fas fa-truck vehicle-type-icon"></i>
                                <span class="vehicle-type-text">{{ vehicleType }}</span>
                              </div>
                              <button
                                type="button"
                                @click="removeVehicleType(index)"
                                class="vehicle-type-remove"
                                title="حذف نوع المركبة"
                              >
                                <i class="fas fa-times"></i>
                              </button>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>

                    <!-- الخيارات الإضافية -->
                    <div class="form-group full-width">
                      <label class="form-label">
                        <i class="fas fa-cogs label-icon"></i>
                        خيارات إضافية
                      </label>
                      <div class="options-grid">
                        <div class="option-item">
                          <div class="option-checkbox">
                            <input
                              id="temperature_controlled"
                              v-model="form.temperature_controlled"
                              type="checkbox"
                              class="checkbox-input"
                            />
                            <label for="temperature_controlled" class="checkbox-label">
                              <i class="fas fa-snowflake option-icon"></i>
                              <span class="option-text">نقل مبرد</span>
                            </label>
                          </div>
                        </div>

                        <div class="option-item">
                          <div class="option-checkbox">
                            <input
                              id="available_24_7"
                              v-model="form.available_24_7"
                              type="checkbox"
                              class="checkbox-input"
                            />
                            <label for="available_24_7" class="checkbox-label">
                              <i class="fas fa-clock option-icon"></i>
                              <span class="option-text">متاح 24/7</span>
                            </label>
                          </div>
                        </div>
                      </div>
                    </div>

                    <!-- ساعات العمل -->
                    <div class="form-group full-width" v-if="!form.available_24_7">
                      <label class="form-label">
                        <i class="fas fa-business-time label-icon"></i>
                        ساعات العمل
                      </label>
                      <div class="working-hours-grid">
                        <div class="time-input-group">
                          <div class="input-container">
                            <i class="fas fa-sun input-icon"></i>
                            <input
                              id="work_start"
                              v-model="workingHours.start"
                              type="time"
                              class="form-input"
                              placeholder="من الساعة"
                            />
                          </div>
                          <div class="time-label">من الساعة</div>
                        </div>

                        <div class="time-input-group">
                          <div class="input-container">
                            <i class="fas fa-moon input-icon"></i>
                            <input
                              id="work_end"
                              v-model="workingHours.end"
                              type="time"
                              class="form-input"
                              placeholder="إلى الساعة"
                            />
                          </div>
                          <div class="time-label">إلى الساعة</div>
                        </div>
                      </div>
                      <div class="input-hint">اتركها فارغة إذا كانت متغيرة</div>
                    </div>

                    <!-- الشروط والأحكام -->
                    <div class="form-group full-width">
                      <label for="terms_conditions" class="form-label">
                        <i class="fas fa-file-contract label-icon"></i>
                        الشروط والأحكام
                      </label>
                      <div class="input-container">
                        <i class="fas fa-gavel input-icon"></i>
                        <textarea
                          id="terms_conditions"
                          v-model="form.terms_conditions"
                          class="form-input textarea"
                          :class="{ 'error': errors.terms_conditions }"
                          rows="3"
                          placeholder="الشروط والأحكام الخاصة بالخدمة..."
                        ></textarea>
                      </div>
                      <div v-if="errors.terms_conditions" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.terms_conditions[0] }}
                      </div>
                    </div>

                    <!-- متطلبات خاصة -->
                    <div class="form-group full-width">
                      <label for="special_requirements" class="form-label">
                        <i class="fas fa-exclamation-triangle label-icon"></i>
                        متطلبات خاصة
                      </label>
                      <div class="input-container">
                        <i class="fas fa-clipboard-list input-icon"></i>
                        <textarea
                          id="special_requirements"
                          v-model="form.special_requirements"
                          class="form-input textarea"
                          :class="{ 'error': errors.special_requirements }"
                          rows="3"
                          placeholder="أي متطلبات خاصة أو تعليمات إضافية..."
                        ></textarea>
                      </div>
                      <div v-if="errors.special_requirements" class="error-message">
                        <i class="fas fa-exclamation-circle"></i>
                        {{ errors.special_requirements[0] }}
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
                          {{ isEditing ? 'حفظ التعديلات' : 'إنشاء الخدمة' }}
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
                      <span class="tip-text">اكتب اسماً واضحاً ووصفاً مفصلاً للخدمة</span>
                    </li>
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">حدد المناطق المغطاة بدقة</span>
                    </li>
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">اذكر أنواع المركبات المتاحة</span>
                    </li>
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">حدد السعر ونوع التسعير بوضوح</span>
                    </li>
                    <li class="tip-item">
                      <i class="fas fa-check-circle tip-icon"></i>
                      <span class="tip-text">تأكد من صحة معلومات التواصل</span>
                    </li>
                  </ul>
                </div>
              </div>

              <!-- معاينة الخدمة -->
              <div v-if="form.name" class="sidebar-card preview-card">
                <div class="card-header">
                  <i class="fas fa-eye card-icon"></i>
                  <h5 class="card-title">معاينة الخدمة</h5>
                </div>
                <div class="card-body">
                  <div class="preview-content">
                    <h6 class="preview-service-title">{{ form.name }}</h6>
                    <p class="preview-service-description">{{ truncateText(form.description, 100) || 'وصف الخدمة...' }}</p>

                    <div class="preview-details">
                      <div class="detail-item">
                        <span class="detail-label">النوع:</span>
                        <span class="detail-value badge" :class="getServiceTypeClass(form.service_type)">
                          {{ getServiceTypeLabel(form.service_type) || 'غير محدد' }}
                        </span>
                      </div>

                      <div class="detail-item">
                        <span class="detail-label">السعر الأساسي:</span>
                        <span class="detail-value price">{{ formatCurrency(form.base_price) }}</span>
                      </div>

                      <div class="detail-item">
                        <span class="detail-label">مقدم الخدمة:</span>
                        <span class="detail-value">{{ form.provider_name || 'غير محدد' }}</span>
                      </div>

                      <div class="detail-item">
                        <span class="detail-label">المناطق المغطاة:</span>
                        <span class="detail-value">{{ truncateText(form.coverage_areas, 80) || 'غير محدد' }}</span>
                      </div>
                    </div>

                    <div class="preview-options">
                      <div v-if="form.temperature_controlled" class="option-item">
                        <i class="fas fa-snowflake option-icon"></i>
                        <span class="option-text">نقل مبرد متاح</span>
                      </div>

                      <div v-if="form.available_24_7" class="option-item">
                        <i class="fas fa-clock option-icon"></i>
                        <span class="option-text">متاح على مدار 24 ساعة</span>
                      </div>

                      <div v-if="form.vehicle_types && form.vehicle_types.length > 0" class="option-item">
                        <i class="fas fa-truck option-icon"></i>
                        <span class="option-text">{{ form.vehicle_types.length }} أنواع مركبات</span>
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
  import { ref, reactive, computed, onMounted, watch } from 'vue'
  import { useRouter, useRoute } from 'vue-router'
  import { useLogisticsStore } from '../../stores/logistics'

  export default {
    name: 'LogisticsForm',
    setup() {
      const router = useRouter()
      const route = useRoute()
      const logisticsStore = useLogisticsStore()

      const submitting = ref(false)
      const errors = ref({})
      const newVehicleType = ref('')

      const form = reactive({
        name: '',
        description: '',
        service_type: '',
        provider_name: '',
        provider_phone: '',
        provider_email: '',
        coverage_areas: '',
        base_price: null,
        pricing_type: '',
        vehicle_types: [],
        temperature_controlled: false,
        available_24_7: false,
        terms_conditions: '',
        working_hours: null,
        special_requirements: ''
      })

      const workingHours = reactive({
        start: '',
        end: ''
      })

      const isEditing = computed(() => !!route.params.id)
      const serviceId = computed(() => route.params.id)

      watch(workingHours, (newVal) => {
        if (newVal.start && newVal.end) {
          form.working_hours = {
            start: newVal.start,
            end: newVal.end
          }
        } else {
          form.working_hours = null
        }
      }, { deep: true })

      const loadService = async () => {
        if (!isEditing.value) return

        try {
          const service = await logisticsStore.fetchService(serviceId.value)
          Object.keys(form).forEach(key => {
            if (key === 'working_hours' && service[key]) {
              workingHours.start = service[key].start || ''
              workingHours.end = service[key].end || ''
            } else {
              form[key] = service[key] || (key === 'vehicle_types' ? [] : '')
            }
          })
        } catch (error) {
          console.error('خطأ في تحميل بيانات الخدمة:', error)
          router.push({ name: 'logistics.index' })
        }
      }

      const addVehicleType = () => {
        if (newVehicleType.value.trim()) {
          if (!form.vehicle_types.includes(newVehicleType.value.trim())) {
            form.vehicle_types.push(newVehicleType.value.trim())
          }
          newVehicleType.value = ''
        }
      }

      const removeVehicleType = (index) => {
        form.vehicle_types.splice(index, 1)
      }

      const validateForm = () => {
        errors.value = {}
        if (!form.name.trim()) errors.value.name = ['اسم الخدمة مطلوب']
        if (!form.description.trim()) errors.value.description = ['وصف الخدمة مطلوب']
        if (!form.service_type) errors.value.service_type = ['نوع الخدمة مطلوب']
        if (!form.provider_name.trim()) errors.value.provider_name = ['اسم مقدم الخدمة مطلوب']
        if (!form.provider_phone.trim()) errors.value.provider_phone = ['هاتف مقدم الخدمة مطلوب']
        if (form.provider_email && !isValidEmail(form.provider_email)) {
          errors.value.provider_email = ['البريد الإلكتروني غير صحيح']
        }
        if (!form.coverage_areas.trim()) errors.value.coverage_areas = ['المناطق المغطاة مطلوبة']
        if (!form.base_price || form.base_price < 0) errors.value.base_price = ['السعر الأساسي مطلوب ويجب أن يكون أكبر من أو يساوي الصفر']
        if (!form.pricing_type) errors.value.pricing_type = ['نوع التسعير مطلوب']
        return Object.keys(errors.value).length === 0
      }

      const isValidEmail = (email) => {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
        return emailRegex.test(email)
      }

      const submitForm = async () => {
        if (!validateForm()) return
        submitting.value = true
        errors.value = {}

        try {
          const formData = { ...form }
          if (isEditing.value) {
            await logisticsStore.updateService(serviceId.value, formData)
          } else {
            await logisticsStore.createService(formData)
          }
          router.push({ name: 'logistics.index' })
        } catch (error) {
          if (error.response?.data?.errors) {
            errors.value = error.response.data.errors
          } else {
            console.error('خطأ في حفظ الخدمة:', error)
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

      const truncateText = (text, length) => {
        if (!text) return ''
        return text.length > length ? text.substring(0, length) + '...' : text
      }

      const getServiceTypeLabel = (type) => {
        const types = {
          transport: 'نقل',
          storage: 'تخزين',
          packaging: 'تعبئة وتغليف',
          delivery: 'توصيل',
          cold_chain: 'سلسلة تبريد',
          other: 'أخرى'
        }
        return types[type] || ''
      }

      const getServiceTypeClass = (type) => {
        const classes = {
          transport: 'transport-badge',
          storage: 'storage-badge',
          packaging: 'packaging-badge',
          delivery: 'delivery-badge',
          cold_chain: 'cold-chain-badge',
          other: 'other-badge'
        }
        return classes[type] || 'other-badge'
      }

      onMounted(() => {
        loadService()
      })

      return {
        form,
        workingHours,
        submitting,
        errors,
        newVehicleType,
        isEditing,
        addVehicleType,
        removeVehicleType,
        submitForm,
        formatCurrency,
        truncateText,
        getServiceTypeLabel,
        getServiceTypeClass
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

  .agricultural-btn.small-btn {
    padding: 8px 15px;
    font-size: 0.9rem;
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

  /* أنواع المركبات */
  .vehicle-types-container {
    margin-top: 5px;
  }

  .vehicle-input-group {
    display: grid;
    grid-template-columns: 1fr auto;
    gap: 10px;
    margin-bottom: 15px;
  }

  .vehicle-types-list {
    background: #f9fbe7;
    border-radius: 8px;
    padding: 15px;
    border: 1px solid #e8f5e9;
  }

  .vehicles-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
    gap: 10px;
  }

  .vehicle-type-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 10px;
    background: white;
    border-radius: 6px;
    border: 1px solid #e0e0e0;
    transition: all 0.3s ease;
  }

  .vehicle-type-item:hover {
    border-color: #4caf50;
    transform: translateY(-2px);
  }

  .vehicle-type-content {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .vehicle-type-icon {
    color: #4caf50;
    font-size: 14px;
  }

  .vehicle-type-text {
    font-size: 0.85rem;
    color: #424242;
  }

  .vehicle-type-remove {
    background: none;
    border: none;
    color: #f44336;
    cursor: pointer;
    padding: 4px;
    border-radius: 4px;
    transition: all 0.3s ease;
  }

  .vehicle-type-remove:hover {
    background: #ffebee;
  }

  /* الخيارات الإضافية */
  .options-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
    margin-top: 5px;
  }

  .option-item {
    background: #f9fbe7;
    border-radius: 8px;
    padding: 15px;
    border: 1px solid #e8f5e9;
  }

  .option-checkbox {
    display: flex;
    align-items: center;
  }

  .checkbox-input {
    display: none;
  }

  .checkbox-label {
    display: flex;
    align-items: center;
    gap: 10px;
    cursor: pointer;
    font-size: 0.9rem;
    color: #424242;
    font-weight: 500;
  }

  .checkbox-label::before {
    content: '';
    width: 20px;
    height: 20px;
    border: 2px solid #e0e0e0;
    border-radius: 4px;
    display: inline-block;
    transition: all 0.3s ease;
  }

  .checkbox-input:checked + .checkbox-label::before {
    background: #4caf50;
    border-color: #4caf50;
    background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='white'%3E%3Cpath d='M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z'/%3E%3C/svg%3E");
    background-size: 14px;
    background-repeat: no-repeat;
    background-position: center;
  }

  .option-icon {
    color: #4caf50;
    font-size: 16px;
    width: 20px;
  }

  .option-text {
    flex: 1;
  }

  /* ساعات العمل */
  .working-hours-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
    margin-top: 5px;
  }

  .time-input-group {
    display: flex;
    flex-direction: column;
    gap: 5px;
  }

  .time-label {
    font-size: 0.8rem;
    color: #757575;
    text-align: center;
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

  /* معاينة الخدمة */
  .preview-card {
    background: linear-gradient(135deg, #f9fbe7 0%, #f1f8e9 100%);
  }

  .preview-content {
    display: flex;
    flex-direction: column;
    gap: 15px;
  }

  .preview-service-title {
    color: #2e7d32;
    font-weight: 700;
    font-size: 1.1rem;
    margin: 0;
    text-align: center;
  }

  .preview-service-description {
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
    color: white;
  }

  .transport-badge {
    background: linear-gradient(135deg, #2196f3 0%, #64b5f6 100%);
  }

  .storage-badge {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
  }

  .packaging-badge {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
  }

  .delivery-badge {
    background: linear-gradient(135deg, #9c27b0 0%, #ba68c8 100%);
  }

  .cold-chain-badge {
    background: linear-gradient(135deg, #00bcd4 0%, #80deea 100%);
  }

  .other-badge {
    background: linear-gradient(135deg, #9e9e9e 0%, #e0e0e0 100%);
  }

  .preview-options {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-top: 10px;
    padding-top: 15px;
    border-top: 2px solid #e8f5e9;
  }

  .option-item {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 0.85rem;
    color: #616161;
  }

  .option-item i {
    color: #4caf50;
    font-size: 14px;
    width: 16px;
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

    .options-grid {
      grid-template-columns: 1fr;
    }

    .working-hours-grid {
      grid-template-columns: 1fr;
    }

    .vehicles-grid {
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

    .vehicle-input-group {
      grid-template-columns: 1fr;
    }

    .actions-container {
      flex-direction: column;
    }

    .agricultural-btn {
      width: 100%;
      justify-content: center;
    }

    .vehicles-grid {
      grid-template-columns: 1fr;
    }
  }

  @media (max-width: 576px) {
    .detail-item {
      flex-direction: column;
      align-items: flex-start;
      gap: 5px;
    }
  }
  </style>

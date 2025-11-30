 <template>
  <div class="logistics-form">
    <!-- رأس الصفحة -->
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h2 class="h3 mb-1">{{ isEditing ? 'تعديل الخدمة اللوجستية' : 'إنشاء خدمة لوجستية جديدة' }}</h2>
        <p class="text-muted">{{ isEditing ? 'تعديل بيانات الخدمة اللوجستية' : 'إضافة خدمة لوجستية جديدة للنقل والتخزين' }}</p>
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
        <!-- نموذج الخدمة اللوجستية -->
        <div class="card">
          <div class="card-header">
            <h5 class="card-title mb-0">
              <i class="fas fa-truck text-primary"></i>
              بيانات الخدمة اللوجستية
            </h5>
          </div>
          <div class="card-body">
            <form @submit.prevent="submitForm">
              <div class="row g-3">
                <!-- اسم الخدمة -->
                <div class="col-12">
                  <label for="name" class="form-label required">اسم الخدمة</label>
                  <input
                    id="name"
                    v-model="form.name"
                    type="text"
                    class="form-control"
                    :class="{ 'is-invalid': errors.name }"
                    placeholder="أدخل اسم الخدمة..."
                    maxlength="255"
                  />
                  <div v-if="errors.name" class="invalid-feedback">
                    {{ errors.name[0] }}
                  </div>
                </div>

                <!-- وصف الخدمة -->
                <div class="col-12">
                  <label for="description" class="form-label required">وصف الخدمة</label>
                  <textarea
                    id="description"
                    v-model="form.description"
                    class="form-control"
                    :class="{ 'is-invalid': errors.description }"
                    rows="4"
                    placeholder="اكتب وصفاً مفصلاً للخدمة اللوجستية..."
                  ></textarea>
                  <div v-if="errors.description" class="invalid-feedback">
                    {{ errors.description[0] }}
                  </div>
                </div>

                <!-- نوع الخدمة -->
                <div class="col-md-6">
                  <label for="service_type" class="form-label required">نوع الخدمة</label>
                  <select
                    id="service_type"
                    v-model="form.service_type"
                    class="form-select"
                    :class="{ 'is-invalid': errors.service_type }"
                  >
                    <option value="">اختر نوع الخدمة</option>
                    <option value="transport">نقل</option>
                    <option value="storage">تخزين</option>
                    <option value="packaging">تعبئة وتغليف</option>
                    <option value="delivery">توصيل</option>
                    <option value="cold_chain">سلسلة تبريد</option>
                    <option value="other">أخرى</option>
                  </select>
                  <div v-if="errors.service_type" class="invalid-feedback">
                    {{ errors.service_type[0] }}
                  </div>
                </div>

                <!-- اسم مقدم الخدمة -->
                <div class="col-md-6">
                  <label for="provider_name" class="form-label required">اسم مقدم الخدمة</label>
                  <input
                    id="provider_name"
                    v-model="form.provider_name"
                    type="text"
                    class="form-control"
                    :class="{ 'is-invalid': errors.provider_name }"
                    placeholder="اسم الشركة أو مقدم الخدمة..."
                    maxlength="255"
                  />
                  <div v-if="errors.provider_name" class="invalid-feedback">
                    {{ errors.provider_name[0] }}
                  </div>
                </div>

                <!-- هاتف مقدم الخدمة -->
                <div class="col-md-6">
                  <label for="provider_phone" class="form-label required">هاتف مقدم الخدمة</label>
                  <input
                    id="provider_phone"
                    v-model="form.provider_phone"
                    type="tel"
                    class="form-control"
                    :class="{ 'is-invalid': errors.provider_phone }"
                    placeholder="779991596"
                    maxlength="20"
                  />
                  <div v-if="errors.provider_phone" class="invalid-feedback">
                    {{ errors.provider_phone[0] }}
                  </div>
                </div>

                <!-- إيميل مقدم الخدمة -->
                <div class="col-md-6">
                  <label for="provider_email" class="form-label">إيميل مقدم الخدمة</label>
                  <input
                    id="provider_email"
                    v-model="form.provider_email"
                    type="email"
                    class="form-control"
                    :class="{ 'is-invalid': errors.provider_email }"
                    placeholder="provider@example.com"
                  />
                  <div v-if="errors.provider_email" class="invalid-feedback">
                    {{ errors.provider_email[0] }}
                  </div>
                </div>

                <!-- المناطق المغطاة -->
                <div class="col-12">
                  <label for="coverage_areas" class="form-label required">المناطق المغطاة</label>
                  <textarea
                    id="coverage_areas"
                    v-model="form.coverage_areas"
                    class="form-control"
                    :class="{ 'is-invalid': errors.coverage_areas }"
                    rows="3"
                    placeholder="صنعاء، عدن، تعز، الحديدة، إب..."
                  ></textarea>
                  <div class="form-text">اذكر المحافظات والمديريات التي تغطيها الخدمة</div>
                  <div v-if="errors.coverage_areas" class="invalid-feedback">
                    {{ errors.coverage_areas[0] }}
                  </div>
                </div>

                <!-- السعر الأساسي -->
                <div class="col-md-6">
                  <label for="base_price" class="form-label required">السعر الأساسي (ريال)</label>
                  <input
                    id="base_price"
                    v-model.number="form.base_price"
                    type="number"
                    step="0.01"
                    min="0"
                    class="form-control"
                    :class="{ 'is-invalid': errors.base_price }"
                    placeholder="0.00"
                  />
                  <div v-if="errors.base_price" class="invalid-feedback">
                    {{ errors.base_price[0] }}
                  </div>
                </div>

                <!-- نوع التسعير -->
                <div class="col-md-6">
                  <label for="pricing_type" class="form-label required">نوع التسعير</label>
                  <select
                    id="pricing_type"
                    v-model="form.pricing_type"
                    class="form-select"
                    :class="{ 'is-invalid': errors.pricing_type }"
                  >
                    <option value="">اختر نوع التسعير</option>
                    <option value="fixed">ثابت</option>
                    <option value="per_km">بالكيلومتر</option>
                    <option value="per_kg">بالكيلو</option>
                    <option value="per_hour">بالساعة</option>
                    <option value="negotiable">قابل للتفاوض</option>
                  </select>
                  <div v-if="errors.pricing_type" class="invalid-feedback">
                    {{ errors.pricing_type[0] }}
                  </div>
                </div>

                <!-- أنواع المركبات -->
                <div class="col-12">
                  <label class="form-label">أنواع المركبات</label>
                  <div class="mb-3">
                    <div class="input-group">
                      <input
                        v-model="newVehicleType"
                        type="text"
                        class="form-control"
                        placeholder="نوع المركبة (مثل: شاحنة صغيرة، شاحنة كبيرة، مبردة...)"
                        @keyup.enter="addVehicleType"
                      />
                      <button
                        type="button"
                        @click="addVehicleType"
                        class="btn btn-outline-primary"
                      >
                        <i class="fas fa-plus"></i>
                        إضافة
                      </button>
                    </div>
                  </div>

                  <!-- عرض أنواع المركبات -->
                  <div v-if="form.vehicle_types && form.vehicle_types.length > 0" class="mb-3">
                    <div class="d-flex flex-wrap gap-2">
                      <span
                        v-for="(vehicleType, index) in form.vehicle_types"
                        :key="index"
                        class="badge bg-secondary d-flex align-items-center gap-1"
                      >
                        {{ vehicleType }}
                        <button
                          type="button"
                          @click="removeVehicleType(index)"
                          class="btn-close btn-close-white"
                          style="font-size: 0.7em;"
                        ></button>
                      </span>
                    </div>
                  </div>
                </div>

                <!-- الخيارات الإضافية -->
                <div class="col-12">
                  <label class="form-label">خيارات إضافية</label>
                  <div class="row g-2">
                    <div class="col-md-6">
                      <div class="form-check">
                        <input
                          id="temperature_controlled"
                          v-model="form.temperature_controlled"
                          type="checkbox"
                          class="form-check-input"
                        />
                        <label for="temperature_controlled" class="form-check-label">
                          <i class="fas fa-snowflake text-info"></i>
                          نقل مبرد
                        </label>
                      </div>
                    </div>
                    <div class="col-md-6">
                      <div class="form-check">
                        <input
                          id="available_24_7"
                          v-model="form.available_24_7"
                          type="checkbox"
                          class="form-check-input"
                        />
                        <label for="available_24_7" class="form-check-label">
                          <i class="fas fa-clock text-warning"></i>
                          متاح 24/7
                        </label>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- ساعات العمل -->
                <div class="col-12" v-if="!form.available_24_7">
                  <label class="form-label">ساعات العمل</label>
                  <div class="row g-2">
                    <div class="col-md-6">
                      <label for="work_start" class="form-label small">من الساعة</label>
                      <input
                        id="work_start"
                        v-model="workingHours.start"
                        type="time"
                        class="form-control"
                      />
                    </div>
                    <div class="col-md-6">
                      <label for="work_end" class="form-label small">إلى الساعة</label>
                      <input
                        id="work_end"
                        v-model="workingHours.end"
                        type="time"
                        class="form-control"
                      />
                    </div>
                  </div>
                  <div class="form-text">اتركها فارغة إذا كانت متغيرة</div>
                </div>

                <!-- الشروط والأحكام -->
                <div class="col-12">
                  <label for="terms_conditions" class="form-label">الشروط والأحكام</label>
                  <textarea
                    id="terms_conditions"
                    v-model="form.terms_conditions"
                    class="form-control"
                    :class="{ 'is-invalid': errors.terms_conditions }"
                    rows="3"
                    placeholder="الشروط والأحكام الخاصة بالخدمة..."
                  ></textarea>
                  <div v-if="errors.terms_conditions" class="invalid-feedback">
                    {{ errors.terms_conditions[0] }}
                  </div>
                </div>

                <!-- متطلبات خاصة -->
                <div class="col-12">
                  <label for="special_requirements" class="form-label">متطلبات خاصة</label>
                  <textarea
                    id="special_requirements"
                    v-model="form.special_requirements"
                    class="form-control"
                    :class="{ 'is-invalid': errors.special_requirements }"
                    rows="3"
                    placeholder="أي متطلبات خاصة أو تعليمات إضافية..."
                  ></textarea>
                  <div v-if="errors.special_requirements" class="invalid-feedback">
                    {{ errors.special_requirements[0] }}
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
                      {{ isEditing ? 'حفظ التعديلات' : 'إنشاء الخدمة' }}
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
                اكتب اسماً واضحاً ووصفاً مفصلاً للخدمة
              </li>
              <li class="mb-2">
                <i class="fas fa-check-circle text-success"></i>
                حدد المناطق المغطاة بدقة
              </li>
              <li class="mb-2">
                <i class="fas fa-check-circle text-success"></i>
                اذكر أنواع المركبات المتاحة
              </li>
              <li class="mb-2">
                <i class="fas fa-check-circle text-success"></i>
                حدد السعر ونوع التسعير بوضوح
              </li>
              <li class="mb-0">
                <i class="fas fa-check-circle text-success"></i>
                تأكد من صحة معلومات التواصل
              </li>
            </ul>
          </div>
        </div>

        <!-- معاينة الخدمة-->
        <div v-if="form.name" class="card mt-4">
          <div class="card-header">
            <h6 class="card-title mb-0">
              <i class="fas fa-eye text-primary"></i>
              معاينة الخدمة
            </h6>
          </div>
          <div class="card-body">
            <h6 class="fw-bold">{{ form.name || 'اسم الخدمة' }}</h6>
            <p class="text-muted small mb-2">{{ truncateText(form.description, 100) || 'وصف الخدمة...' }}</p>

            <div class="row g-2 small">
              <div class="col-6">
                <strong>النوع:</strong>
                <br />
                <span class="badge bg-info">{{ getServiceTypeLabel(form.service_type) || 'غير محدد' }}</span>
              </div>
              <div class="col-6">
                <strong>السعر الأساسي:</strong>
                <br />
                <span class="text-success fw-bold">{{ formatCurrency(form.base_price) }}</span>
              </div>
              <div class="col-12">
                <strong>مقدم الخدمة:</strong>
                <br />
                {{ form.provider_name || 'غير محدد' }}
              </div>
              <div class="col-12">
                <strong>المناطق المغطاة:</strong>
                <br />
                {{ truncateText(form.coverage_areas, 80) || 'غير محدد' }}
              </div>
            </div>

            <hr />

            <div class="small">
              <div v-if="form.temperature_controlled" class="mb-1">
                <i class="fas fa-snowflake text-info"></i>
                نقل مبرد متاح
              </div>
              <div v-if="form.available_24_7">
                <i class="fas fa-clock text-warning"></i>
                متاح على مدار 24 ساعة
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

    // المتغيرات المتفاعلة
    const submitting = ref(false)
    const errors = ref({})
    const newVehicleType = ref('')

    // نموذج البيانات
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

    // البيانات المحسوبة
    const isEditing = computed(() => !!route.params.id)
    const serviceId = computed(() => route.params.id)

    // مراقبة تغييرات ساعات العمل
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

    // الوظائف
    const loadService = async () => {
      if (!isEditing.value) return

      try {
        const service = await logisticsStore.fetchService(serviceId.value)

        // ملء النموذج بالبيانات الحالية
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

      if (!form.name.trim()) {
        errors.value.name = ['اسم الخدمة مطلوب']
      }

      if (!form.description.trim()) {
        errors.value.description = ['وصف الخدمة مطلوب']
      }

      if (!form.service_type) {
        errors.value.service_type = ['نوع الخدمة مطلوب']
      }

      if (!form.provider_name.trim()) {
        errors.value.provider_name = ['اسم مقدم الخدمة مطلوب']
      }

      if (!form.provider_phone.trim()) {
        errors.value.provider_phone = ['هاتف مقدم الخدمة مطلوب']
      }

      if (form.provider_email && !isValidEmail(form.provider_email)) {
        errors.value.provider_email = ['البريد الإلكتروني غير صحيح']
      }

      if (!form.coverage_areas.trim()) {
        errors.value.coverage_areas = ['المناطق المغطاة مطلوبة']
      }

      if (!form.base_price || form.base_price < 0) {
        errors.value.base_price = ['السعر الأساسي مطلوب ويجب أن يكون أكبر من أو يساوي الصفر']
      }

      if (!form.pricing_type) {
        errors.value.pricing_type = ['نوع التسعير مطلوب']
      }

      return Object.keys(errors.value).length === 0
    }

    const isValidEmail = (email) => {
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return emailRegex.test(email)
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

    // وظائف التنسيق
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

    // دورة حياة المكون
    onMounted(() => {
      loadService()
    })

    return {
      // المتغيرات
      form,
      workingHours,
      submitting,
      errors,
      newVehicleType,
      isEditing,

      // الوظائف
      addVehicleType,
      removeVehicleType,
      submitForm,

      // وظائف التنسيق
      formatCurrency,
      truncateText,
      getServiceTypeLabel
    }
  }
}
</script>

<style scoped>
.logistics-form {
  padding: 1rem 0;
}

.required::after {
  content: " *";
  color: #dc3545;
}

.badge {
  font-size: 0.875em;
}

.form-check-label {
  font-weight: 500;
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



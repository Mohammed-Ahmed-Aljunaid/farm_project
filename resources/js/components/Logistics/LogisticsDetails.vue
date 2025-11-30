<template>
  <div class="logistics-details">
    <div class="page-header">
      <h1>تفاصيل الخدمة اللوجستية</h1>
      <div class="actions">
        <router-link :to="`/logistics/${service.id}/edit`" class="btn btn-primary" v-if="canEdit">
          <i class="fas fa-edit"></i>
          تعديل
        </router-link>
        <button @click="approveService" class="btn btn-success" v-if="canApprove && service.status === 'pending'">
          <i class="fas fa-check"></i>
          موافقة
        </button>
        <button @click="rejectService" class="btn btn-warning" v-if="canReject && service.status === 'pending'">
          <i class="fas fa-times"></i>
          رفض
        </button>
        <button @click="deleteService" class="btn btn-danger" v-if="canDelete">
          <i class="fas fa-trash"></i>
          حذف
        </button>
        <router-link to="/logistics" class="btn btn-secondary">
          <i class="fas fa-arrow-right"></i>
          العودة
        </router-link>
      </div>
    </div>

    <div v-if="loading" class="loading">
      <div class="spinner"></div>
      <p>جاري تحميل البيانات...</p>
    </div>

    <div v-else-if="error" class="error">
      {{ error }}
    </div>

    <div v-else-if="service" class="service-info">
      <div class="card">
        <div class="card-header">
          <h3>{{ service.name }}</h3>
          <div class="status-badge" :class="service.status">
            {{ getStatusLabel(service.status) }}
          </div>
        </div>

        <div class="card-body">
          <div class="row">
            <div class="col-md-6">
              <div class="info-group">
                <label>نوع الخدمة:</label>
                <p>{{ getServiceTypeLabel(service.service_type) }}</p>
              </div>

              <div class="info-group">
                <label>الوصف:</label>
                <p>{{ service.description }}</p>
              </div>

              <div class="info-group">
                <label>السعر:</label>
                <p class="price">{{ formatPrice(service.price) }} ريال</p>
              </div>

              <div class="info-group">
                <label>نطاق التغطية:</label>
                <p>{{ service.coverage_area }}</p>
              </div>

              <div class="info-group">
                <label>مدة التسليم المقدرة:</label>
                <p>{{ service.estimated_delivery_time }}</p>
              </div>
            </div>

            <div class="col-md-6">
              <div class="info-group">
                <label>مقدم الخدمة:</label>
                <p>{{ service.user?.name }}</p>
              </div>

              <div class="info-group">
                <label>البريد الإلكتروني:</label>
                <p>{{ service.user?.email }}</p>
              </div>

              <div class="info-group">
                <label>رقم الهاتف:</label>
                <p>{{ service.contact_phone || 'غير محدد' }}</p>
              </div>

              <div class="info-group">
                <label>العنوان:</label>
                <p>{{ service.contact_address || 'غير محدد' }}</p>
              </div>

              <div class="info-group">
                <label>تاريخ الإنشاء:</label>
                <p>{{ formatDate(service.created_at) }}</p>
              </div>

              <div class="info-group" v-if="service.approved_at">
                <label>تاريخ الموافقة:</label>
                <p>{{ formatDate(service.approved_at) }}</p>
              </div>
            </div>
          </div>

          <div v-if="service.additional_info" class="additional-info">
            <div class="info-group">
              <label>معلومات إضافية:</label>
              <p>{{ service.additional_info }}</p>
            </div>
          </div>

          <div v-if="service.terms_conditions" class="terms">
            <div class="info-group">
              <label>الشروط والأحكام:</label>
              <div class="terms-content">
                {{ service.terms_conditions }}
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="reviews-section" v-if="service.reviews && service.reviews.length > 0">
        <div class="card">
          <div class="card-header">
            <h3>التقييمات والمراجعات</h3>
            <div class="rating-summary">
              <div class="average-rating">
                <span class="rating-value">{{ calculateAverageRating() }}</span>
                <div class="stars">
                  <i v-for="n in 5" :key="n"
                     class="fas fa-star"
                     :class="{ active: n <= Math.round(calculateAverageRating()) }">
                  </i>
                </div>
                <span class="reviews-count">({{ service.reviews.length }} تقييم)</span>
              </div>
            </div>
          </div>

          <div class="card-body">
            <div class="reviews-list">
              <div
                v-for="review in service.reviews"
                :key="review.id"
                class="review-item"
              >
                <div class="review-header">
                  <div class="reviewer-info">
                    <i class="fas fa-user-circle"></i>
                    <span class="reviewer-name">{{ review.user?.name }}</span>
                  </div>
                  <div class="review-rating">
                    <div class="stars">
                      <i v-for="n in 5" :key="n"
                         class="fas fa-star"
                         :class="{ active: n <= review.rating }">
                      </i>
                    </div>
                  </div>
                  <div class="review-date">
                    {{ formatDate(review.created_at) }}
                  </div>
                </div>
                <div class="review-content">
                  {{ review.comment }}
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
import { ref, onMounted, computed } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useAuthStore } from '../../stores/auth';
import axios from 'axios';

export default {
  name: 'LogisticsDetails',

  setup() {
    const route = useRoute();
    const router = useRouter();
    const authStore = useAuthStore();

    const service = ref(null);
    const loading = ref(true);
    const error = ref(null);

    const canEdit = computed(() => {
      return authStore.isAdmin ||
             (service.value?.user_id === authStore.user?.id);
    });

    const canApprove = computed(() => {
      return authStore.isAdmin;
    });

    const canReject = computed(() => {
      return authStore.isAdmin;
    });

    const canDelete = computed(() => {
      return authStore.isAdmin ||
             (service.value?.user_id === authStore.user?.id);
    });

    const fetchService = async () => {
      try {
        loading.value = true;
        const response = await axios.get(`/api/logistics/${route.params.id}`);
        service.value = response.data;
      } catch (err) {
        error.value = 'حدث خطأ أثناء جلب بيانات الخدمة';
        console.error('Error fetching logistics service:', err);
      } finally {
        loading.value = false;
      }
    };

    const approveService = async () => {
      try {
        await axios.post(`/api/logistics/${service.value.id}/approve`);
        service.value.status = 'approved';
        service.value.approved_at = new Date().toISOString();
      } catch (err) {
        error.value = 'حدث خطأ أثناء الموافقة على الخدمة';
        console.error('Error approving service:', err);
      }
    };

    const rejectService = async () => {
      if (!confirm('هل أنت متأكد من رفض هذه الخدمة؟')) {
        return;
      }

      try {
        await axios.post(`/api/logistics/${service.value.id}/reject`);
        service.value.status = 'rejected';
      } catch (err) {
        error.value = 'حدث خطأ أثناء رفض الخدمة';
        console.error('Error rejecting service:', err);
      }
    };

    const deleteService = async () => {
      if (!confirm('هل أنت متأكد من حذف هذه الخدمة؟')) {
        return;
      }

      try {
        await axios.delete(`/api/logistics/${service.value.id}`);
        router.push('/logistics');
      } catch (err) {
        error.value = 'حدث خطأ أثناء حذف الخدمة';
        console.error('Error deleting service:', err);
      }
    };

    const calculateAverageRating = () => {
      if (!service.value?.reviews || service.value.reviews.length === 0) {
        return 0;
      }

      const total = service.value.reviews.reduce((sum, review) => sum + review.rating, 0);
      return (total / service.value.reviews.length).toFixed(1);
    };

    const formatPrice = (price) => {
      return new Intl.NumberFormat('ar-SA').format(price);
    };

    const formatDate = (dateString) => {
      return new Date(dateString).toLocaleDateString('ar-SA');
    };

    const getStatusLabel = (status) => {
      const labels = {
        'pending': 'قيد المراجعة',
        'approved': 'مقبول',
        'rejected': 'مرفوض',
        'suspended': 'موقوف'
      };
      return labels[status] || status;
    };

    const getServiceTypeLabel = (type) => {
      const labels = {
        'transport': 'نقل وتوصيل',
        'storage': 'تخزين',
        'packaging': 'تغليف',
        'processing': 'معالجة',
        'marketing': 'تسويق',
        'consulting': 'استشارات',
        'other': 'أخرى'
      };
      return labels[type] || type;
    };

    onMounted(() => {
      fetchService();
    });

    return {
      service,
      loading,
      error,
      canEdit,
      canApprove,
      canReject,
      canDelete,
      approveService,
      rejectService,
      deleteService,
      calculateAverageRating,
      formatPrice,
      formatDate,
      getStatusLabel,
      getServiceTypeLabel
    };
  }
};
</script>

<style scoped>
.logistics-details {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
}

.actions {
  display: flex;
  gap: 10px;
}

.service-info {
  margin-bottom: 30px;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.status-badge {
  padding: 5px 10px;
  border-radius: 15px;
  font-size: 12px;
  font-weight: bold;
}

.status-badge.approved {
  background-color: #d4edda;
  color: #155724;
}

.status-badge.pending {
  background-color: #fff3cd;
  color: #856404;
}

.status-badge.rejected {
  background-color: #f8d7da;
  color: #721c24;
}

.row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 30px;
}

.info-group {
  margin-bottom: 15px;
}

.info-group label {
  font-weight: bold;
  color: #495057;
  display: block;
  margin-bottom: 5px;
}

.info-group p {
  margin: 0;
  color: #6c757d;
}

.price {
  font-size: 18px;
  font-weight: bold;
  color: #28a745;
}

.additional-info, .terms {
  margin-top: 20px;
}

.terms-content {
  background-color: #f8f9fa;
  padding: 15px;
  border-radius: 5px;
  border: 1px solid #dee2e6;
  white-space: pre-line;
}

.reviews-section {
  margin-top: 30px;
}

.rating-summary {
  display: flex;
  align-items: center;
  gap: 15px;
}

.average-rating {
  display: flex;
  align-items: center;
  gap: 10px;
}

.rating-value {
  font-size: 24px;
  font-weight: bold;
  color: #ffc107;
}

.stars {
  display: flex;
  gap: 2px;
}

.stars i {
  color: #ddd;
  font-size: 16px;
}

.stars i.active {
  color: #ffc107;
}

.reviews-count {
  color: #6c757d;
  font-size: 14px;
}

.reviews-list {
  max-height: 400px;
  overflow-y: auto;
}

.review-item {
  padding: 15px;
  border-bottom: 1px solid #dee2e6;
}

.review-item:last-child {
  border-bottom: none;
}

.review-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.reviewer-info {
  display: flex;
  align-items: center;
  gap: 8px;
}

.reviewer-info i {
  font-size: 18px;
  color: #6c757d;
}

.reviewer-name {
  font-weight: 500;
}

.review-rating .stars i {
  font-size: 14px;
}

.review-date {
  font-size: 12px;
  color: #6c757d;
}

.review-content {
  color: #495057;
  line-height: 1.5;
}

@media (max-width: 768px) {
  .page-header {
    flex-direction: column;
    gap: 15px;
  }

  .row {
    grid-template-columns: 1fr;
  }

  .review-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }

  .rating-summary {
    flex-direction: column;
    align-items: flex-start;
  }
}
</style>

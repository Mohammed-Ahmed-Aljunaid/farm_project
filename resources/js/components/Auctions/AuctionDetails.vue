<template>
  <div class="auction-details">
    <div class="page-header">
      <h1>تفاصيل المزاد</h1>
      <div class="actions">
        <router-link :to="`/auctions/${auction.id}/edit`" class="btn btn-primary" v-if="canEdit">
          <i class="fas fa-edit"></i>
          تعديل
        </router-link>
        <button @click="deleteAuction" class="btn btn-danger" v-if="canDelete">
          <i class="fas fa-trash"></i>
          حذف
        </button>
        <router-link to="/auctions" class="btn btn-secondary">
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

    <div v-else-if="auction" class="auction-info">
      <div class="card">
        <div class="card-header">
          <h3>{{ auction.title }}</h3>
          <div class="status-badge" :class="auction.status">
            {{ getStatusLabel(auction.status) }}
          </div>
        </div>

        <div class="card-body">
          <div class="row">
            <div class="col-md-6">
              <div class="info-group">
                <label>الوصف:</label>
                <p>{{ auction.description }}</p>
              </div>

              <div class="info-group">
                <label>السعر الابتدائي:</label>
                <p class="price">{{ formatPrice(auction.starting_price) }} ريال</p>
              </div>

              <div class="info-group">
                <label>السعر الحالي:</label>
                <p class="price current">{{ formatPrice(auction.current_price) }} ريال</p>
              </div>

              <div class="info-group">
                <label>الكمية:</label>
                <p>{{ auction.quantity }} {{ auction.unit }}</p>
              </div>
            </div>

            <div class="col-md-6">
              <div class="info-group">
                <label>تاريخ البدء:</label>
                <p>{{ formatDate(auction.start_date) }}</p>
              </div>

              <div class="info-group">
                <label>تاريخ الانتهاء:</label>
                <p>{{ formatDate(auction.end_date) }}</p>
              </div>

              <div class="info-group">
                <label>المزارع:</label>
                <p>{{ auction.farmer?.name }}</p>
              </div>

              <div class="info-group">
                <label>المزرعة:</label>
                <p>{{ auction.farm?.name }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="bids-section" v-if="auction.bids && auction.bids.length > 0">
        <div class="card">
          <div class="card-header">
            <h3>العروض المقدمة</h3>
          </div>

          <div class="card-body">
            <div class="bids-list">
              <div
                v-for="bid in auction.bids"
                :key="bid.id"
                class="bid-item"
                :class="{ 'winning-bid': bid.is_winning }"
              >
                <div class="bid-user">
                  <i class="fas fa-user"></i>
                  {{ bid.user?.name }}
                </div>
                <div class="bid-amount">
                  {{ formatPrice(bid.amount) }} ريال
                </div>
                <div class="bid-date">
                  {{ formatDate(bid.created_at) }}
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
  name: 'AuctionDetails',

  setup() {
    const route = useRoute();
    const router = useRouter();
    const authStore = useAuthStore();

    const auction = ref(null);
    const loading = ref(true);
    const error = ref(null);

    const canEdit = computed(() => {
      return authStore.isAdmin ||
             (authStore.isFarmer && auction.value?.farmer_id === authStore.user?.id);
    });

    const canDelete = computed(() => {
      return authStore.isAdmin ||
             (authStore.isFarmer && auction.value?.farmer_id === authStore.user?.id);
    });

    const fetchAuction = async () => {
      try {
        loading.value = true;
        const response = await axios.get(`/api/auctions/${route.params.id}`);
        auction.value = response.data;
      } catch (err) {
        error.value = 'حدث خطأ أثناء جلب بيانات المزاد';
        console.error('Error fetching auction:', err);
      } finally {
        loading.value = false;
      }
    };

    const deleteAuction = async () => {
      if (!confirm('هل أنت متأكد من حذف هذا المزاد؟')) {
        return;
      }

      try {
        await axios.delete(`/api/auctions/${auction.value.id}`);
        router.push('/auctions');
      } catch (err) {
        error.value = 'حدث خطأ أثناء حذف المزاد';
        console.error('Error deleting auction:', err);
      }
    };

    const formatPrice = (price) => {
      return new Intl.NumberFormat('ar-SA').format(price);
    };

    const formatDate = (dateString) => {
      return new Date(dateString).toLocaleDateString('ar-SA');
    };

    const getStatusLabel = (status) => {
      const labels = {
        'draft': 'مسودة',
        'active': 'نشط',
        'ended': 'منتهي',
        'cancelled': 'ملغي'
      };
      return labels[status] || status;
    };

    onMounted(() => {
      fetchAuction();
    });

    return {
      auction,
      loading,
      error,
      canEdit,
      canDelete,
      deleteAuction,
      formatPrice,
      formatDate,
      getStatusLabel
    };
  }
};
</script>

<style scoped>
.auction-details {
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

.auction-info {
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

.status-badge.active {
  background-color: #d4edda;
  color: #155724;
}

.status-badge.ended {
  background-color: #f8d7da;
  color: #721c24;
}

.status-badge.draft {
  background-color: #fff3cd;
  color: #856404;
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

.price.current {
  color: #dc3545;
  font-size: 20px;
}

.bids-section {
  margin-top: 30px;
}

.bids-list {
  max-height: 400px;
  overflow-y: auto;
}

.bid-item {
  display: grid;
  grid-template-columns: 1fr auto auto;
  gap: 15px;
  padding: 15px;
  border-bottom: 1px solid #dee2e6;
  align-items: center;
}

.bid-item:last-child {
  border-bottom: none;
}

.bid-item.winning-bid {
  background-color: #d4edda;
  border: 1px solid #c3e6cb;
  border-radius: 5px;
  margin-bottom: 10px;
}

.bid-user {
  font-weight: 500;
}

.bid-amount {
  font-size: 16px;
  font-weight: bold;
  color: #28a745;
}

.bid-date {
  font-size: 14px;
  color: #6c757d;
}

@media (max-width: 768px) {
  .page-header {
    flex-direction: column;
    gap: 15px;
  }

  .row {
    grid-template-columns: 1fr;
  }

  .bid-item {
    grid-template-columns: 1fr;
    gap: 5px;
  }
}
</style>

<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-gavel agricultural-icon"></i>
            <h3 class="card-title">تفاصيل المزاد</h3>
            <div class="auction-status" v-if="auction">
              <span class="status-badge" :class="auction.auction_status || auction.status">
                {{ getStatusLabel(auction.auction_status || auction.status) }}
              </span>
            </div>
          </div>
          <div class="header-actions" v-if="auction">
            <router-link :to="`/auctions/${auction.id}/edit`"
                        class="agricultural-btn primary-btn"
                        v-if="canEdit">
              <i class="fas fa-edit"></i>
              تعديل
            </router-link>
            <button @click="deleteAuction"
                    class="agricultural-btn danger-btn"
                    v-if="canDelete">
              <i class="fas fa-trash-alt"></i>
              حذف
            </button>
            <router-link to="/auctions"
                        class="agricultural-btn secondary-btn">
              <i class="fas fa-arrow-right"></i>
              العودة للقائمة
            </router-link>
          </div>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <!-- حالة التحميل -->
        <div v-if="loading" class="loading-container">
          <div class="spinner">
            <div class="spinner-circle"></div>
          </div>
          <p class="loading-text">جاري تحميل البيانات...</p>
        </div>

        <!-- رسالة الخطأ -->
        <div v-else-if="error" class="error-container">
          <i class="fas fa-exclamation-triangle error-icon"></i>
          <p class="error-text">{{ error }}</p>
        </div>

        <!-- محتوى المزاد -->
        <div v-else-if="auction" class="auction-content">
          <!-- رأس المزاد -->
          <div class="auction-header">
            <div class="auction-title-section">
              <h1 class="auction-title">{{ auction.name }}</h1>
              <div class="auction-meta">
                <span class="meta-item">
                  <i class="fas fa-user-tie"></i>
                  {{ auction.seller?.name || 'غير محدد' }}
                </span>
                <span class="meta-item">
                  <i class="fas fa-map-marker-alt"></i>
                  {{ auction.location || 'غير محدد' }}
                </span>
                <span class="meta-item">
                  <i class="fas fa-calendar-alt"></i>
                  {{ formatDate(auction.created_at) }}
                </span>
              </div>
            </div>

            <div class="auction-stats">
              <div class="stat-item">
                <div class="stat-label">المزايدات</div>
                <div class="stat-value">{{ auction.total_bids || 0 }}</div>
              </div>
              <div class="stat-item">
                <div class="stat-label">المشاهدات</div>
                <div class="stat-value">{{ auction.views || 0 }}</div>
              </div>
            </div>
          </div>

          <!-- معلومات المزاد -->
          <div class="auction-info-grid">
            <!-- الوصف -->
            <div class="info-section">
              <div class="section-header">
                <i class="fas fa-align-left section-icon"></i>
                <h4 class="section-title">وصف المزاد</h4>
              </div>
              <div class="section-content">
                <p class="auction-description">{{ auction.description }}</p>
              </div>
            </div>

            <!-- معلومات المنتج -->
            <div class="info-section">
              <div class="section-header">
                <i class="fas fa-box section-icon"></i>
                <h4 class="section-title">معلومات المنتج</h4>
              </div>
              <div class="section-content">
                <div class="info-grid">
                  <div class="info-item">
                    <div class="info-label">
                      <i class="fas fa-tag"></i>
                      نوع المنتج
                    </div>
                    <div class="info-value">
                      <span class="type-badge" :class="getProductTypeClass(auction.product_type)">
                        {{ getProductTypeLabel(auction.product_type) }}
                      </span>
                    </div>
                  </div>

                  <div class="info-item">
                    <div class="info-label">
                      <i class="fas fa-weight-scale"></i>
                      الكمية
                    </div>
                    <div class="info-value">
                      {{ formatNumber(auction.quantity) }} {{ auction.unit }}
                    </div>
                  </div>

                  <div class="info-item">
                    <div class="info-label">
                      <i class="fas fa-leaf"></i>
                      المزرعة
                    </div>
                    <div class="info-value">{{ auction.farm?.name || 'غير محدد' }}</div>
                  </div>

                  <div class="info-item">
                    <div class="info-label">
                      <i class="fas fa-map-marker-alt"></i>
                      الموقع
                    </div>
                    <div class="info-value">{{ auction.location || 'غير محدد' }}</div>
                  </div>
                </div>
              </div>
            </div>

            <!-- معلومات المزاد المالية -->
            <div class="info-section">
              <div class="section-header">
                <i class="fas fa-money-bill-wave section-icon"></i>
                <h4 class="section-title">المعلومات المالية</h4>
              </div>
              <div class="section-content">
                <div class="pricing-grid">
                  <div class="price-item starting">
                    <div class="price-label">السعر الأساسي</div>
                    <div class="price-value">{{ formatPrice(auction.min_bid) }}</div>
                  </div>

                  <div class="price-item current" v-if="auction.highest_bid && auction.highest_bid > auction.min_bid">
                    <div class="price-label">أعلى مزايدة</div>
                    <div class="price-value">{{ formatPrice(auction.highest_bid) }}</div>
                  </div>

                  <div class="price-item winner" v-if="auction.current_winner">
                    <div class="price-label">
                      <i class="fas fa-trophy"></i>
                      الفائز
                    </div>
                    <div class="price-value">{{ auction.current_winner.name }}</div>
                  </div>

                  <div class="price-item increment">
                    <div class="price-label">الحد الأدنى للزيادة</div>
                    <div class="price-value">{{ formatPrice(auction.minimum_increment || 10) }}</div>
                  </div>
                </div>
              </div>
            </div>

            <!-- معلومات التوقيت -->
            <div class="info-section">
              <div class="section-header">
                <i class="fas fa-clock section-icon"></i>
                <h4 class="section-title">معلومات التوقيت</h4>
              </div>
              <div class="section-content">
                <div class="timeline">
                  <div class="time-item start">
                    <div class="time-icon">
                      <i class="fas fa-play-circle"></i>
                    </div>
                    <div class="time-details">
                      <div class="time-label">تاريخ البدء</div>
                      <div class="time-value">{{ formatDateTime(auction.auction_start) }}</div>
                    </div>
                  </div>

                  <div class="time-item end">
                    <div class="time-icon">
                      <i class="fas fa-flag-checkered"></i>
                    </div>
                    <div class="time-details">
                      <div class="time-label">تاريخ الانتهاء</div>
                      <div class="time-value">{{ formatDateTime(auction.auction_end) }}</div>
                    </div>
                  </div>

                  <div class="time-status" v-if="auction.status === 'active'">
                    <div class="remaining-time">
                      <i class="fas fa-hourglass-half"></i>
                      <span>الوقت المتبقي: {{ calculateRemainingTime(auction.auction_end) }}</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- المزايدات -->
          <div v-if="auction.bid_history && auction.bid_history.length > 0" class="bids-section">
            <div class="section-header">
              <i class="fas fa-gavel section-icon"></i>
              <h4 class="section-title">العروض المقدمة</h4>
              <div class="section-badge">{{ auction.total_bids || 0 }} مزايدة</div>
            </div>

            <div class="bids-container">
              <div class="bids-list">
                <div v-for="(bid, index) in auction.bid_history"
                     :key="bid.id"
                     class="bid-item"
                     :class="{ 'winning-bid': bid.is_winner, 'top-bid': index === 0 }">
                  <div class="bid-rank" v-if="index < 3">
                    <span class="rank-number">{{ index + 1 }}</span>
                  </div>

                  <div class="bid-user">
                    <div class="user-avatar">
                      <i class="fas fa-user"></i>
                    </div>
                    <div class="user-info">
                      <div class="user-name">{{ bid.buyer?.name || 'مستخدم' }}</div>
                      <div class="user-type">{{ getUserRoleLabel(bid.buyer?.role) }}</div>
                    </div>
                  </div>

                  <div class="bid-details">
                    <div class="bid-amount">{{ formatPrice(bid.amount) }}</div>
                    <div class="bid-time">{{ formatDateTime(bid.created_at) }}</div>
                  </div>

                  <div class="bid-status" v-if="bid.is_winning">
                    <span class="status-label winning">
                      <i class="fas fa-trophy"></i>
                      فائز حالياً
                    </span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- رسالة عدم وجود مزايدات -->
          <div v-else class="no-bids-container">
            <div class="no-bids-icon">
              <i class="fas fa-gavel"></i>
            </div>
            <h4 class="no-bids-title">لا توجد مزايدات</h4>
            <p class="no-bids-text">لم يتم تقديم أي عروض على هذا المزاد بعد</p>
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
        return new Intl.NumberFormat('ar-SA').format(price) + ' ريال';
      };

      const formatNumber = (number) => {
        return new Intl.NumberFormat('ar-SA').format(number);
      };

      const formatDate = (dateString) => {
        return new Date(dateString).toLocaleDateString('ar-SA', {
          year: 'numeric',
          month: 'long',
          day: 'numeric'
        });
      };

      const formatDateTime = (dateString) => {
        return new Date(dateString).toLocaleDateString('ar-SA', {
          year: 'numeric',
          month: 'long',
          day: 'numeric',
          hour: '2-digit',
          minute: '2-digit'
        });
      };

      const calculateRemainingTime = (endDate) => {
        const now = new Date();
        const end = new Date(endDate);
        const diff = end - now;

        if (diff <= 0) return 'انتهى';

        const days = Math.floor(diff / (1000 * 60 * 60 * 24));
        const hours = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
        const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));

        if (days > 0) return `${days} يوم ${hours} ساعة`;
        if (hours > 0) return `${hours} ساعة ${minutes} دقيقة`;
        return `${minutes} دقيقة`;
      };

      const getStatusLabel = (status) => {
        const labels = {
          'draft': 'مسودة',
          'pending': 'معلق',
          'active': 'نشط',
          'ended': 'منتهي',
          'completed': 'مكتمل',
          'cancelled': 'ملغي'
        };
        return labels[status] || status;
      };

      const getProductTypeLabel = (type) => {
        const types = {
          fruits: 'فواكه',
          vegetables: 'خضروات',
          grains: 'حبوب',
          livestock: 'مواشي',
          dairy: 'ألبان',
          other: 'أخرى'
        };
        return types[type] || type;
      };

      const getProductTypeClass = (type) => {
        const classes = {
          fruits: 'fruits-badge',
          vegetables: 'vegetables-badge',
          grains: 'grains-badge',
          livestock: 'livestock-badge',
          dairy: 'dairy-badge',
          other: 'other-badge'
        };
        return classes[type] || 'other-badge';
      };

      const getUserRoleLabel = (role) => {
        const roles = {
          admin: 'مدير',
          consultant: 'استشاري',
          farmer: 'مزارع',
          user: 'مستخدم'
        };
        return roles[role] || 'مستخدم';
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
        formatNumber,
        formatDate,
        formatDateTime,
        calculateRemainingTime,
        getStatusLabel,
        getProductTypeLabel,
        getProductTypeClass,
        getUserRoleLabel
      };
    }
  };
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
    align-items: center;
    gap: 15px;
    flex: 1;
  }

  .agricultural-icon {
    font-size: 28px;
    color: #c8e6c9;
  }

  .card-title {
    color: white;
    font-weight: 700;
    font-size: 1.5rem;
    margin: 0;
  }

  .auction-status {
    margin-right: 20px;
  }

  .status-badge {
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 0.85rem;
    font-weight: 600;
    color: white;
  }

  .status-badge.draft {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
  }

  .status-badge.pending {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
  }

  .status-badge.active {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
  }

  .status-badge.ended {
    background: linear-gradient(135deg, #f44336 0%, #ef5350 100%);
  }

  .status-badge.completed {
    background: linear-gradient(135deg, #2196f3 0%, #64b5f6 100%);
  }

  .status-badge.cancelled {
    background: linear-gradient(135deg, #9e9e9e 0%, #e0e0e0 100%);
  }

  .header-actions {
    display: flex;
    gap: 10px;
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

  .danger-btn {
    background: linear-gradient(135deg, #d32f2f 0%, #f44336 100%);
    color: white;
  }

  .danger-btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(244, 67, 54, 0.4);
  }

  .agricultural-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
  }

  /* تحميل */
  .loading-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
  }

  .spinner {
    width: 50px;
    height: 50px;
    position: relative;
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

  .loading-text {
    margin-top: 15px;
    color: #616161;
    font-weight: 500;
  }

  /* خطأ */
  .error-container {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 30px;
    background: #ffebee;
    border-radius: 10px;
    gap: 15px;
  }

  .error-icon {
    font-size: 24px;
    color: #f44336;
  }

  .error-text {
    color: #d32f2f;
    font-weight: 500;
  }

  /* رأس المزاد */
  .auction-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: 30px;
    padding-bottom: 20px;
    border-bottom: 2px solid #e8f5e9;
  }

  .auction-title-section {
    flex: 1;
  }

  .auction-title {
    color: #2e7d32;
    font-weight: 700;
    font-size: 1.8rem;
    margin-bottom: 10px;
  }

  .auction-meta {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
  }

  .meta-item {
    display: flex;
    align-items: center;
    gap: 6px;
    color: #757575;
    font-size: 0.9rem;
  }

  .meta-item i {
    color: #4caf50;
  }

  .auction-stats {
    display: flex;
    gap: 20px;
  }

  .stat-item {
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 15px 25px;
    background: #f9fbe7;
    border-radius: 10px;
    border: 1px solid #e8f5e9;
  }

  .stat-label {
    font-size: 0.85rem;
    color: #757575;
    margin-bottom: 5px;
  }

  .stat-value {
    font-size: 1.5rem;
    font-weight: 700;
    color: #2e7d32;
  }

  /* شبكة معلومات المزاد */
  .auction-info-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 25px;
    margin-bottom: 30px;
  }

  .info-section {
    background: white;
    border-radius: 12px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
    overflow: hidden;
  }

  .section-header {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 15px 20px;
    background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
    border-bottom: 1px solid #e0e0e0;
  }

  .section-icon {
    color: #4caf50;
    font-size: 18px;
  }

  .section-title {
    color: #2e7d32;
    font-weight: 600;
    font-size: 1rem;
    margin: 0;
  }

  .section-badge {
    margin-right: auto;
    padding: 4px 12px;
    background: #4caf50;
    color: white;
    border-radius: 12px;
    font-size: 0.85rem;
    font-weight: 500;
  }

  .section-content {
    padding: 20px;
  }

  .auction-description {
    color: #616161;
    line-height: 1.6;
    font-size: 0.95rem;
    margin: 0;
  }

  /* معلومات المنتج */
  .info-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
  }

  .info-item {
    display: flex;
    flex-direction: column;
    gap: 5px;
    padding: 10px;
    background: #f9fbe7;
    border-radius: 8px;
    border: 1px solid #e8f5e9;
  }

  .info-label {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 0.85rem;
    color: #757575;
    font-weight: 500;
  }

  .info-label i {
    color: #4caf50;
    font-size: 14px;
  }

  .info-value {
    font-weight: 600;
    color: #424242;
    font-size: 0.95rem;
  }

  .type-badge {
    display: inline-block;
    padding: 4px 8px;
    border-radius: 12px;
    font-size: 0.85rem;
    font-weight: 600;
    color: white;
  }

  .fruits-badge {
    background: linear-gradient(135deg, #f44336 0%, #ef5350 100%);
  }

  .vegetables-badge {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
  }

  .grains-badge {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
  }

  .livestock-badge {
    background: linear-gradient(135deg, #795548 0%, #a1887f 100%);
  }

  .dairy-badge {
    background: linear-gradient(135deg, #2196f3 0%, #64b5f6 100%);
  }

  .other-badge {
    background: linear-gradient(135deg, #9e9e9e 0%, #e0e0e0 100%);
  }

  /* المعلومات المالية */
  .pricing-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 15px;
  }

  .price-item {
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 20px 15px;
    border-radius: 10px;
    text-align: center;
  }

  .price-item.starting {
    background: linear-gradient(135deg, #f9fbe7 0%, #f1f8e9 100%);
    border: 2px solid #e8f5e9;
  }

  .price-item.current {
    background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
    border: 2px solid #4caf50;
  }

  .price-item.increment {
    background: linear-gradient(135deg, #fff3e0 0%, #ffecb3 100%);
    border: 2px solid #ff9800;
  }

  .price-label {
    font-size: 0.9rem;
    color: #616161;
    margin-bottom: 10px;
  }

  .price-value {
    font-size: 1.3rem;
    font-weight: 700;
  }

  .price-item.starting .price-value {
    color: #2e7d32;
  }

  .price-item.current .price-value {
    color: #4caf50;
    font-size: 1.5rem;
  }

  .price-item.increment .price-value {
    color: #ff9800;
  }

  /* الجدول الزمني */
  .timeline {
    display: flex;
    flex-direction: column;
    gap: 20px;
  }

  .time-item {
    display: flex;
    align-items: center;
    gap: 15px;
  }

  .time-icon {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 18px;
    color: white;
  }

  .time-item.start .time-icon {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
  }

  .time-item.end .time-icon {
    background: linear-gradient(135deg, #f44336 0%, #ef5350 100%);
  }

  .time-details {
    flex: 1;
  }

  .time-label {
    font-size: 0.85rem;
    color: #757575;
    margin-bottom: 2px;
  }

  .time-value {
    font-weight: 600;
    color: #424242;
    font-size: 0.95rem;
  }

  .time-status {
    margin-top: 10px;
    padding: 12px 15px;
    background: linear-gradient(135deg, #fff3e0 0%, #ffecb3 100%);
    border-radius: 8px;
    border: 1px solid #ff9800;
  }

  .remaining-time {
    display: flex;
    align-items: center;
    gap: 10px;
    color: #ff9800;
    font-weight: 600;
    font-size: 0.95rem;
  }

  .remaining-time i {
    font-size: 18px;
  }

  /* قسم المزايدات */
  .bids-section {
    margin-top: 30px;
  }

  .bids-container {
    background: white;
    border-radius: 12px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
    overflow: hidden;
  }

  .bids-list {
    padding: 20px;
  }

  .bid-item {
    display: grid;
    grid-template-columns: auto 1fr auto auto;
    gap: 15px;
    align-items: center;
    padding: 15px 20px;
    margin-bottom: 10px;
    background: #f9fbe7;
    border-radius: 10px;
    border: 1px solid #e8f5e9;
    transition: all 0.3s ease;
  }

  .bid-item:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  }

  .bid-item.winning-bid {
    background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
    border: 2px solid #4caf50;
  }

  .bid-item.top-bid {
    background: linear-gradient(135deg, #fff3e0 0%, #ffecb3 100%);
    border: 2px solid #ff9800;
  }

  .bid-rank {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-weight: 700;
    font-size: 1.2rem;
  }

  .bid-item.top-bid .bid-rank {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
  }

  .bid-user {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .user-avatar {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: linear-gradient(135deg, #81c784 0%, #aed581 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 18px;
  }

  .user-info {
    display: flex;
    flex-direction: column;
  }

  .user-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .user-type {
    font-size: 0.8rem;
    color: #757575;
  }

  .bid-details {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 5px;
  }

  .bid-amount {
    font-size: 1.3rem;
    font-weight: 700;
    color: #4caf50;
  }

  .bid-item.top-bid .bid-amount {
    color: #ff9800;
    font-size: 1.5rem;
  }

  .bid-time {
    font-size: 0.85rem;
    color: #757575;
  }

  .bid-status {
    display: flex;
    align-items: center;
  }

  .status-label.winning {
    display: flex;
    align-items: center;
    gap: 6px;
    padding: 6px 12px;
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
    color: white;
    border-radius: 12px;
    font-size: 0.85rem;
    font-weight: 500;
  }

  /* عدم وجود مزايدات */
  .no-bids-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
  }

  .no-bids-icon {
    font-size: 64px;
    color: #e0e0e0;
    margin-bottom: 20px;
  }

  .no-bids-title {
    color: #616161;
    font-weight: 600;
    margin-bottom: 10px;
    font-size: 1.3rem;
  }

  .no-bids-text {
    color: #9e9e9e;
    font-size: 0.95rem;
  }

  /* تأثيرات حركية */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .agricultural-card {
    animation: fadeIn 0.6s ease-out;
  }

  .auction-info-grid,
  .bids-container,
  .no-bids-container {
    animation: fadeIn 0.5s ease-out;
  }

  /* تصميم متجاوب */
  @media (max-width: 1200px) {
    .auction-info-grid {
      grid-template-columns: 1fr;
    }

    .pricing-grid {
      grid-template-columns: repeat(2, 1fr);
    }
  }

  @media (max-width: 992px) {
    .header-content {
      flex-direction: column;
      align-items: flex-start;
      gap: 15px;
    }

    .header-actions {
      width: 100%;
      justify-content: flex-start;
      flex-wrap: wrap;
    }

    .auction-header {
      flex-direction: column;
      gap: 20px;
    }

    .auction-stats {
      width: 100%;
      justify-content: center;
    }
  }

  @media (max-width: 768px) {
    .agricultural-body {
      padding: 15px;
    }

    .auction-title {
      font-size: 1.5rem;
    }

    .auction-meta {
      flex-direction: column;
      gap: 10px;
    }

    .info-grid {
      grid-template-columns: 1fr;
    }

    .pricing-grid {
      grid-template-columns: 1fr;
    }

    .bid-item {
      grid-template-columns: 1fr;
      text-align: center;
      gap: 10px;
    }

    .bid-user {
      justify-content: center;
    }

    .bid-details {
      order: -1;
    }

    .bid-rank {
      order: -2;
      margin: 0 auto;
    }
  }

  @media (max-width: 576px) {
    .header-actions {
      flex-direction: column;
    }

    .agricultural-btn {
      width: 100%;
      justify-content: center;
    }

    .stat-item {
      padding: 10px 15px;
    }
  }
  </style>

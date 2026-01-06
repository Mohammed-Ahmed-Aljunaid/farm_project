<template>
  <div class="live-auction-dashboard" dir="rtl">
    <!-- Header -->
    <div class="dashboard-header">
      <div class="header-content">
        <div class="title-section">
          <i class="fas fa-gavel animated-icon"></i>
          <h2 class="dashboard-title">لوحة المزادات الحية</h2>
          <span class="live-badge">
            <span class="pulse-dot"></span>
            مباشر
          </span>
        </div>
        <div class="refresh-section">
          <button class="refresh-btn" @click="fetchAuctions" :disabled="loading">
            <i class="fas fa-sync-alt" :class="{ 'fa-spin': loading }"></i>
            تحديث
          </button>
          <span class="last-update">آخر تحديث: {{ lastUpdate }}</span>
        </div>
      </div>
    </div>

    <!-- Stats Summary -->
    <div class="stats-grid">
      <div class="stat-card active">
        <i class="fas fa-fire"></i>
        <div class="stat-content">
          <span class="stat-value">{{ activeAuctions.length }}</span>
          <span class="stat-label">مزادات نشطة</span>
        </div>
      </div>
      <div class="stat-card bids">
        <i class="fas fa-hand-holding-usd"></i>
        <div class="stat-content">
          <span class="stat-value">{{ totalBids }}</span>
          <span class="stat-label">إجمالي المزايدات</span>
        </div>
      </div>
      <div class="stat-card value">
        <i class="fas fa-coins"></i>
        <div class="stat-content">
          <span class="stat-value">{{ totalValue }}</span>
          <span class="stat-label">القيمة الإجمالية</span>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading && activeAuctions.length === 0" class="loading-state">
      <div class="spinner"></div>
      <p>جاري تحميل المزادات...</p>
    </div>

    <!-- Empty State -->
    <div v-else-if="activeAuctions.length === 0" class="empty-state">
      <i class="fas fa-inbox"></i>
      <h3>لا توجد مزادات نشطة حالياً</h3>
      <p>سيتم عرض المزادات الحية هنا عند بدء المزايدة</p>
    </div>

    <!-- Active Auctions Grid -->
    <div v-else class="auctions-grid">
      <div 
        v-for="auction in activeAuctions" 
        :key="auction.id"
        class="auction-card"
        :class="{ 'ending-soon': isEndingSoon(auction) }"
      >
        <!-- Auction Header -->
        <div class="auction-header">
          <div class="auction-title">
            <i class="fas fa-gavel"></i>
            <h3>{{ auction.name }}</h3>
          </div>
          <div class="auction-id">#{{ auction.id }}</div>
        </div>

        <!-- Product Image -->
        <div class="auction-image">
          <img :src="auction.image_url || '/images/default-product.jpg'" :alt="auction.name">
          <div class="auction-badge">
            <i class="fas fa-fire"></i>
            نشط
          </div>
        </div>

        <!-- Auction Info -->
        <div class="auction-info">
          <div class="info-row">
            <span class="label">الكمية:</span>
            <span class="value">{{ auction.quantity }} {{ auction.unit }}</span>
          </div>
          <div class="info-row">
            <span class="label">الموقع:</span>
            <span class="value">{{ auction.location }}</span>
          </div>
          <div class="info-row">
            <span class="label">الحد الأدنى:</span>
            <span class="value price">{{ auction.min_bid }} ريال</span>
          </div>
        </div>

        <!-- Countdown Timer -->
        <div class="countdown-section" :class="{ 'urgent': isEndingSoon(auction) }">
          <i class="fas fa-clock"></i>
          <span class="countdown-label">ينتهي خلال:</span>
          <span class="countdown-timer">{{ getTimeRemaining(auction) }}</span>
        </div>

        <!-- Current Bid -->
        <div class="current-bid-section">
          <div class="bid-header">
            <i class="fas fa-trophy"></i>
            <span>أعلى مزايدة</span>
          </div>
          <div v-if="auction.highest_bid" class="bid-content">
            <div class="bid-amount">{{ auction.highest_bid.amount }} ريال</div>
            <div class="bidder-info">
              <i class="fas fa-user-circle"></i>
              <span>{{ auction.highest_bid.user?.name || 'مزايد' }}</span>
              <span class="bid-time">{{ formatTime(auction.highest_bid.created_at) }}</span>
            </div>
          </div>
          <div v-else class="no-bids">
            <i class="fas fa-info-circle"></i>
            <span>لا توجد مزايدات بعد</span>
          </div>
        </div>

        <!-- All Bids -->
        <div class="recent-bids" v-if="auction.bids && auction.bids.length > 0">
          <div class="bids-header">
            <i class="fas fa-list"></i>
            <span>جميع المزايدات ({{ auction.bids.length }})</span>
          </div>
          <div class="bids-list">
            <div 
              v-for="(bid, index) in getSortedBids(auction.bids)" 
              :key="bid.id"
              class="bid-item"
              :class="{ 'top-bid': index === 0 }"
            >
              <div class="bid-rank">
                <i :class="getBidIcon(index)"></i>
              </div>
              <div class="bid-details">
                <span class="bidder-name">{{ bid.user?.name || 'مزايد' }}</span>
                <span class="bid-amount">{{ bid.amount }} ريال</span>
              </div>
              <div class="bid-timestamp">{{ formatTime(bid.created_at) }}</div>
            </div>
          </div>
        </div>

        <!-- Winner Section (if auction ended) -->
        <div v-if="isAuctionEnded(auction) && auction.highest_bid" class="winner-section">
          <div class="winner-badge">
            <i class="fas fa-crown"></i>
            <span>الفائز</span>
          </div>
          <div class="winner-info">
            <div class="winner-name">{{ auction.highest_bid.user?.name }}</div>
            <div class="winning-bid">{{ auction.highest_bid.amount }} ريال</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted } from 'vue';
import axios from 'axios';

const activeAuctions = ref([]);
const loading = ref(false);
const lastUpdate = ref('');
let refreshInterval = null;

// Computed
const totalBids = computed(() => {
  return activeAuctions.value.reduce((sum, auction) => {
    return sum + (auction.bids?.length || 0);
  }, 0);
});

const totalValue = computed(() => {
  const total = activeAuctions.value.reduce((sum, auction) => {
    return sum + (auction.highest_bid?.amount || auction.min_bid || 0);
  }, 0);
  return total.toLocaleString('ar-SA');
});

// Methods
const fetchAuctions = async () => {
  loading.value = true;
  try {
    const response = await axios.get('/api/auctions/active');
    activeAuctions.value = response.data.data || response.data;
    lastUpdate.value = new Date().toLocaleTimeString('ar-SA');
  } catch (error) {
    console.error('Error fetching auctions:', error);
  } finally {
    loading.value = false;
  }
};

const getTimeRemaining = (auction) => {
  if (!auction.auction_end) return 'غير محدد';
  
  const now = new Date();
  const end = new Date(auction.auction_end);
  const diff = end - now;
  
  if (diff <= 0) return 'انتهى';
  
  const hours = Math.floor(diff / (1000 * 60 * 60));
  const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
  const seconds = Math.floor((diff % (1000 * 60)) / 1000);
  
  if (hours > 0) {
    return `${hours}س ${minutes}د`;
  } else if (minutes > 0) {
    return `${minutes}د ${seconds}ث`;
  } else {
    return `${seconds}ث`;
  }
};

const isEndingSoon = (auction) => {
  if (!auction.auction_end) return false;
  const now = new Date();
  const end = new Date(auction.auction_end);
  const diff = end - now;
  return diff > 0 && diff < 5 * 60 * 1000; // Less than 5 minutes
};

const isAuctionEnded = (auction) => {
  if (!auction.auction_end) return false;
  return new Date(auction.auction_end) <= new Date();
};

const formatTime = (timestamp) => {
  if (!timestamp) return '';
  const date = new Date(timestamp);
  return date.toLocaleTimeString('ar-SA', { 
    hour: '2-digit', 
    minute: '2-digit' 
  });
};

const getSortedBids = (bids) => {
  if (!bids || bids.length === 0) return [];
  return [...bids].sort((a, b) => b.amount - a.amount);
};

const getBidIcon = (index) => {
  const icons = [
    'fas fa-crown',
    'fas fa-medal',
    'fas fa-award'
  ];
  return icons[index] || 'fas fa-hand-holding-usd';
};

// Lifecycle
onMounted(() => {
  fetchAuctions();
  // Auto-refresh every 5 seconds
  refreshInterval = setInterval(() => {
    fetchAuctions();
  }, 5000);
});

onUnmounted(() => {
  if (refreshInterval) {
    clearInterval(refreshInterval);
  }
});
</script>

<style scoped>
.live-auction-dashboard {
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #5ca24b 100%);
  padding: 20px;
}

/* Header */
.dashboard-header {
  background: rgba(255, 255, 255, 0.95);
  border-radius: 20px;
  padding: 25px;
  margin-bottom: 25px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 15px;
}

.title-section {
  display: flex;
  align-items: center;
  gap: 15px;
}

.animated-icon {
  font-size: 2rem;
  color: #667eea;
  animation: swing 2s ease-in-out infinite;
}

@keyframes swing {
  0%, 100% { transform: rotate(0deg); }
  25% { transform: rotate(-15deg); }
  75% { transform: rotate(15deg); }
}

.dashboard-title {
  font-size: 1.8rem;
  font-weight: 800;
  color: #2d3748;
  margin: 0;
}

.live-badge {
  display: flex;
  align-items: center;
  gap: 8px;
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  color: white;
  padding: 8px 16px;
  border-radius: 20px;
  font-weight: 600;
  font-size: 0.9rem;
}

.pulse-dot {
  width: 10px;
  height: 10px;
  background: white;
  border-radius: 50%;
  animation: pulse 1.5s ease-in-out infinite;
}

@keyframes pulse {
  0%, 100% { transform: scale(1); opacity: 1; }
  50% { transform: scale(1.3); opacity: 0.7; }
}

.refresh-section {
  display: flex;
  align-items: center;
  gap: 15px;
}

.refresh-btn {
  padding: 10px 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 10px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.refresh-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
}

.last-update {
  color: #718096;
  font-size: 0.9rem;
}

/* Stats Grid */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-bottom: 25px;
}

.stat-card {
  background: white;
  border-radius: 15px;
  padding: 25px;
  display: flex;
  align-items: center;
  gap: 20px;
  box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
  transition: all 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
}

.stat-card i {
  font-size: 2.5rem;
}

.stat-card.active i {
  color: #f5576c;
}

.stat-card.bids i {
  color: #4facfe;
}

.stat-card.value i {
  color: #43e97b;
}

.stat-content {
  display: flex;
  flex-direction: column;
}

.stat-value {
  font-size: 2rem;
  font-weight: 800;
  color: #2d3748;
}

.stat-label {
  font-size: 0.9rem;
  color: #718096;
}

/* Auctions Grid */
.auctions-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
  gap: 25px;
}

.auction-card {
  background: white;
  border-radius: 20px;
  overflow: hidden;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
  transition: all 0.3s ease;
}

.auction-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
}

.auction-card.ending-soon {
  border: 3px solid #f5576c;
  animation: glow 1.5s ease-in-out infinite;
}

@keyframes glow {
  0%, 100% { box-shadow: 0 0 20px rgba(245, 87, 108, 0.5); }
  50% { box-shadow: 0 0 40px rgba(245, 87, 108, 0.8); }
}

.auction-header {
  padding: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.auction-title {
  display: flex;
  align-items: center;
  gap: 10px;
}

.auction-title h3 {
  margin: 0;
  font-size: 1.2rem;
  font-weight: 700;
}

.auction-id {
  background: rgba(255, 255, 255, 0.2);
  padding: 5px 12px;
  border-radius: 10px;
  font-weight: 600;
}

.auction-image {
  position: relative;
  height: 200px;
  overflow: hidden;
}

.auction-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.auction-badge {
  position: absolute;
  top: 15px;
  right: 15px;
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  color: white;
  padding: 8px 16px;
  border-radius: 20px;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 6px;
  animation: pulse 2s ease-in-out infinite;
}

.auction-info {
  padding: 20px;
  border-bottom: 2px solid #f7fafc;
}

.info-row {
  display: flex;
  justify-content: space-between;
  margin-bottom: 10px;
}

.info-row .label {
  color: #718096;
  font-weight: 600;
}

.info-row .value {
  color: #2d3748;
  font-weight: 700;
}

.info-row .value.price {
  color: #667eea;
  font-size: 1.1rem;
}

.countdown-section {
  padding: 15px 20px;
  background: #f7fafc;
  display: flex;
  align-items: center;
  gap: 10px;
  font-weight: 600;
  color: #2d3748;
}

.countdown-section.urgent {
  background: #fff5f5;
  color: #f5576c;
  animation: blink 1s ease-in-out infinite;
}

@keyframes blink {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.7; }
}

.countdown-timer {
  font-size: 1.2rem;
  font-weight: 800;
  margin-right: auto;
}

.current-bid-section {
  padding: 20px;
  background: linear-gradient(135deg, #ffeaa7 0%, #fdcb6e 100%);
}

.bid-header {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 700;
  color: #2d3748;
  margin-bottom: 10px;
}

.bid-amount {
  font-size: 2rem;
  font-weight: 800;
  color: #2d3748;
  margin-bottom: 8px;
}

.bidder-info {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #4a5568;
  font-size: 0.9rem;
}

.bid-time {
  margin-right: auto;
  color: #718096;
}

.no-bids {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #718096;
  font-style: italic;
}

.recent-bids {
  padding: 20px;
  background: #f7fafc;
}

.bids-header {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 700;
  color: #2d3748;
  margin-bottom: 15px;
}

.bids-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.bid-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px;
  background: white;
  border-radius: 10px;
  transition: all 0.3s ease;
}

.bid-item:hover {
  transform: translateX(-5px);
  box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
}

.bid-item.top-bid {
  background: linear-gradient(135deg, #ffeaa7 0%, #fdcb6e 100%);
  border: 2px solid #fdcb6e;
}

.bid-rank i {
  font-size: 1.2rem;
  color: #667eea;
}

.bid-item.top-bid .bid-rank i {
  color: #f39c12;
}

.bid-details {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.bidder-name {
  font-weight: 700;
  color: #2d3748;
}

.bid-amount {
  font-size: 1.1rem;
  color: #667eea;
  font-weight: 800;
}

.bid-timestamp {
  color: #718096;
  font-size: 0.85rem;
}

.winner-section {
  padding: 20px;
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
  text-align: center;
}

.winner-badge {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  color: white;
  font-weight: 700;
  font-size: 1.1rem;
  margin-bottom: 10px;
}

.winner-badge i {
  font-size: 1.5rem;
  animation: bounce 1s ease-in-out infinite;
}

@keyframes bounce {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-10px); }
}

.winner-name {
  font-size: 1.5rem;
  font-weight: 800;
  color: white;
  margin-bottom: 5px;
}

.winning-bid {
  font-size: 2rem;
  font-weight: 900;
  color: white;
}

/* Loading & Empty States */
.loading-state,
.empty-state {
  text-align: center;
  padding: 60px 20px;
  background: white;
  border-radius: 20px;
}

.spinner {
  width: 50px;
  height: 50px;
  border: 4px solid #e2e8f0;
  border-top: 4px solid #667eea;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 0 auto 20px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.empty-state i {
  font-size: 4rem;
  color: #cbd5e0;
  margin-bottom: 20px;
}

.empty-state h3 {
  color: #2d3748;
  margin-bottom: 10px;
}

.empty-state p {
  color: #718096;
}

/* Responsive */
@media (max-width: 768px) {
  .auctions-grid {
    grid-template-columns: 1fr;
  }
  
  .header-content {
    flex-direction: column;
    align-items: flex-start;
  }
}
</style>

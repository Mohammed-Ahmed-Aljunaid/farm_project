<template>
  <!-- لوحة تحكم منصة ثمور -->
  <div class="agricultural-card" dir="rtl">
    <div class="card-header agricultural-header">
      <div class="header-content">
        <div class="title-section">
          <i class="fas fa-chart-line agricultural-icon"></i>
          <h3 class="card-title">لوحة تحكم منصة ثمور</h3>
        </div>
      </div>
    </div>

    <div class="card-body agricultural-body">
      <!-- إحصائيات سريعة -->
      <div class="dashboard-stats">
        <!-- إجمالي المستخدمين -->
        <div class="stat-card stat-users">
          <div class="stat-icon-wrapper">
            <i class="fas fa-users stat-icon"></i>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.total_users || 0 }}</div>
            <div class="stat-label">إجمالي المستخدمين</div>
            <div class="stat-trend positive" v-if="stats.users_growth">
              <i class="fas fa-arrow-up"></i> {{ stats.users_growth }}%
            </div>
          </div>
        </div>

        <!-- المستخدمون النشطون -->
        <div class="stat-card stat-active">
          <div class="stat-icon-wrapper">
            <i class="fas fa-user-check stat-icon"></i>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.active_users || 0 }}</div>
            <div class="stat-label">المستخدمون النشطون</div>
            <div class="stat-percentage">{{ calculatePercentage(stats.active_users, stats.total_users) }}%</div>
          </div>
        </div>

        <!-- المزارعون -->
        <div class="stat-card stat-farmers">
          <div class="stat-icon-wrapper">
            <i class="fas fa-user-tie stat-icon"></i>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.farmers || 0 }}</div>
            <div class="stat-label">المزارعون</div>
          </div>
        </div>

        <!-- الاستشاريون -->
        <div class="stat-card stat-consultants">
          <div class="stat-icon-wrapper">
            <i class="fas fa-user-graduate stat-icon"></i>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.consultants || 0 }}</div>
            <div class="stat-label">الاستشاريون</div>
          </div>
        </div>

        <!-- المنتجات -->
        <div class="stat-card stat-products">
          <div class="stat-icon-wrapper">
            <i class="fas fa-apple-alt stat-icon"></i>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.products || 0 }}</div>
            <div class="stat-label">المنتجات</div>
          </div>
        </div>

        <!-- المزادات النشطة -->
        <div class="stat-card stat-auctions">
          <div class="stat-icon-wrapper">
            <i class="fas fa-gavel stat-icon"></i>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.active_auctions || 0 }}</div>
            <div class="stat-label">المزادات النشطة</div>
          </div>
        </div>

        <!-- طلبات النقل المعلقة -->
        <div class="stat-card stat-logistics">
          <div class="stat-icon-wrapper">
            <i class="fas fa-truck stat-icon"></i>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.pending_logistics || 0 }}</div>
            <div class="stat-label">طلبات النقل المعلقة</div>
          </div>
        </div>

        <!-- الطلبات -->
        <div class="stat-card stat-orders">
          <div class="stat-icon-wrapper">
            <i class="fas fa-shopping-basket stat-icon"></i>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.orders || 0 }}</div>
            <div class="stat-label">إجمالي الطلبات</div>
          </div>
        </div>
      </div>

      <!-- المخططات البيانية -->
      <div class="dashboard-charts">
        <!-- توزيع المستخدمين حسب الدور -->
        <div class="chart-container">
          <h3>توزيع المستخدمين حسب الدور</h3>
          <canvas id="usersRoleChart"></canvas>
        </div>

        <!-- المستخدمون النشطون vs المحظورون -->
        <div class="chart-container">
          <h3>حالة المستخدمين</h3>
          <canvas id="usersStatusChart"></canvas>
        </div>

        <!-- المنتجات حسب الحالة -->
        <div class="chart-container">
          <h3>المنتجات حسب الحالة</h3>
          <canvas id="productsChart"></canvas>
        </div>

        <!-- نشاط المنصة (آخر 7 أيام) -->
        <div class="chart-container">
          <h3>تسجيلات المستخدمين الجدد (آخر 7 أيام)</h3>
          <canvas id="activityChart"></canvas>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import axios from 'axios';
import Chart from 'chart.js/auto';

const stats = ref({
  total_users: 0,
  active_users: 0,
  farmers: 0,
  consultants: 0,
  products: 0,
  active_auctions: 0,
  pending_logistics: 0,
  orders: 0,
  users_growth: 0,
  users_by_role: {},
  products_by_status: {},
  new_users_last_7_days: []
});

const calculatePercentage = (value, total) => {
  if (!total) return 0;
  return Math.round((value / total) * 100);
};

// جلب الإحصائيات من API
const fetchStats = async () => {
  try {
    const response = await axios.get('/api/dashboard/stats');
    stats.value = response.data;
  } catch (error) {
    console.error('Error fetching stats:', error);
    // بيانات تجريبية في حالة فشل API
    stats.value = {
      total_users: 156,
      active_users: 142,
      farmers: 45,
      consultants: 12,
      products: 89,
      active_auctions: 23,
      pending_logistics: 8,
      orders: 234,
      users_growth: 12.5,
      users_by_role: {
        'مزارع': 45,
        'استشاري': 12,
        'مستخدم': 99
      },
      products_by_status: {
        'معلق': 15,
        'مقبول': 68,
        'مرفوض': 6
      },
      new_users_last_7_days: [5, 8, 12, 7, 15, 10, 9]
    };
  }
};

// مخطط توزيع المستخدمين حسب الدور
const createUsersRoleChart = () => {
  const ctx = document.getElementById('usersRoleChart');
  if (!ctx) return;

  new Chart(ctx, {
    type: 'doughnut',
    data: {
      labels: Object.keys(stats.value.users_by_role || {}),
      datasets: [{
        data: Object.values(stats.value.users_by_role || {}),
        backgroundColor: [
          'rgba(46, 125, 50, 0.8)',
          'rgba(139, 195, 74, 0.8)',
          'rgba(104, 159, 56, 0.8)'
        ],
        borderColor: [
          'rgba(46, 125, 50, 1)',
          'rgba(139, 195, 74, 1)',
          'rgba(104, 159, 56, 1)'
        ],
        borderWidth: 2
      }]
    },
    options: {
      responsive: true,
      maintainAspectRatio: true,
      plugins: {
        legend: {
          position: 'bottom',
          labels: {
            font: { size: 12 },
            padding: 15
          }
        }
      }
    }
  });
};

// مخطط حالة المستخدمين
const createUsersStatusChart = () => {
  const ctx = document.getElementById('usersStatusChart');
  if (!ctx) return;

  new Chart(ctx, {
    type: 'pie',
    data: {
      labels: ['نشط', 'محظور'],
      datasets: [{
        data: [
          stats.value.active_users,
          stats.value.total_users - stats.value.active_users
        ],
        backgroundColor: [
          'rgba(76, 175, 80, 0.8)',
          'rgba(244, 67, 54, 0.8)'
        ],
        borderColor: [
          'rgba(76, 175, 80, 1)',
          'rgba(244, 67, 54, 1)'
        ],
        borderWidth: 2
      }]
    },
    options: {
      responsive: true,
      maintainAspectRatio: true,
      plugins: {
        legend: {
          position: 'bottom',
          labels: {
            font: { size: 12 },
            padding: 15
          }
        }
      }
    }
  });
};

// مخطط المنتجات حسب الحالة
const createProductsChart = () => {
  const ctx = document.getElementById('productsChart');
  if (!ctx) return;

  new Chart(ctx, {
    type: 'bar',
    data: {
      labels: Object.keys(stats.value.products_by_status || {}),
      datasets: [{
        label: 'عدد المنتجات',
        data: Object.values(stats.value.products_by_status || {}),
        backgroundColor: 'rgba(46, 125, 50, 0.7)',
        borderColor: 'rgba(46, 125, 50, 1)',
        borderWidth: 2
      }]
    },
    options: {
      responsive: true,
      maintainAspectRatio: true,
      plugins: {
        legend: { display: false }
      },
      scales: {
        y: {
          beginAtZero: true,
          ticks: { stepSize: 10 }
        }
      }
    }
  });
};

// مخطط نشاط التسجيلات
const createActivityChart = () => {
  const ctx = document.getElementById('activityChart');
  if (!ctx) return;

  const days = ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'];

  new Chart(ctx, {
    type: 'line',
    data: {
      labels: days,
      datasets: [{
        label: 'مستخدمون جدد',
        data: stats.value.new_users_last_7_days || [0, 0, 0, 0, 0, 0, 0],
        backgroundColor: 'rgba(76, 175, 80, 0.2)',
        borderColor: 'rgba(76, 175, 80, 1)',
        borderWidth: 3,
        fill: true,
        tension: 0.4
      }]
    },
    options: {
      responsive: true,
      maintainAspectRatio: true,
      plugins: {
        legend: { display: false }
      },
      scales: {
        y: {
          beginAtZero: true,
          ticks: { stepSize: 5 }
        }
      }
    }
  });
};

onMounted(async () => {
  await fetchStats();
  
  // انتظار تحميل DOM
  setTimeout(() => {
    createUsersRoleChart();
    createUsersStatusChart();
    createProductsChart();
    createActivityChart();
  }, 300);
});
</script>

<style scoped>
/* تصميم زراعي احترافي */
.agricultural-card {
  border-radius: 16px;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
  overflow: hidden;
  background: #ffffff;
  border: 1px solid #e8f5e9;
  margin: 20px;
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

.agricultural-body {
  padding: 25px;
}

/* إحصائيات لوحة التحكم */
.dashboard-stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-bottom: 40px;
}

.stat-card {
  background: white;
  border-radius: 12px;
  padding: 20px;
  display: flex;
  align-items: center;
  gap: 15px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
  border: 2px solid transparent;
  transition: all 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.12);
}

.stat-users { border-color: #4caf50; }
.stat-active { border-color: #8bc34a; }
.stat-farmers { border-color: #689f38; }
.stat-consultants { border-color: #558b2f; }
.stat-products { border-color: #ff9800; }
.stat-auctions { border-color: #2196f3; }
.stat-logistics { border-color: #9c27b0; }
.stat-orders { border-color: #f44336; }

.stat-icon-wrapper {
  width: 60px;
  height: 60px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.stat-users .stat-icon-wrapper { background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%); }
.stat-active .stat-icon-wrapper { background: linear-gradient(135deg, #8bc34a 0%, #aed581 100%); }
.stat-farmers .stat-icon-wrapper { background: linear-gradient(135deg, #689f38 0%, #9ccc65 100%); }
.stat-consultants .stat-icon-wrapper { background: linear-gradient(135deg, #558b2f 0%, #8bc34a 100%); }
.stat-products .stat-icon-wrapper { background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%); }
.stat-auctions .stat-icon-wrapper { background: linear-gradient(135deg, #2196f3 0%, #42a5f5 100%); }
.stat-logistics .stat-icon-wrapper { background: linear-gradient(135deg, #9c27b0 0%, #ba68c8 100%); }
.stat-orders .stat-icon-wrapper { background: linear-gradient(135deg, #f44336 0%, #ef5350 100%); }

.stat-icon {
  font-size: 28px;
  color: white;
}

.stat-content {
  flex: 1;
}

.stat-value {
  font-size: 2rem;
  font-weight: 700;
  color: #212121;
  margin-bottom: 5px;
}

.stat-label {
  font-size: 0.9rem;
  color: #757575;
  margin-bottom: 5px;
}

.stat-trend {
  font-size: 0.85rem;
  font-weight: 600;
}

.stat-trend.positive {
  color: #4caf50;
}

.stat-percentage {
  font-size: 0.85rem;
  color: #9e9e9e;
}

/* المخططات البيانية */
.dashboard-charts {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 25px;
}

.chart-container {
  background: white;
  border-radius: 12px;
  padding: 25px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
  border: 1px solid #e8f5e9;
  transition: all 0.3s ease;
}

.chart-container:hover {
  transform: translateY(-3px);
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.12);
}

.chart-container h3 {
  margin: 0 0 20px 0;
  color: #1b5e20;
  text-align: center;
  font-size: 1.1rem;
  font-weight: 600;
}

/* تأثيرات حركية */
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(20px); }
  to { opacity: 1; transform: translateY(0); }
}

.stat-card {
  animation: fadeIn 0.5s ease-out;
}

.chart-container {
  animation: fadeIn 0.7s ease-out;
}

/* تصميم متجاوب */
@media (max-width: 768px) {
  .dashboard-stats {
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 15px;
  }

  .stat-card {
    padding: 15px;
  }

  .stat-icon-wrapper {
    width: 50px;
    height: 50px;
  }

  .stat-icon {
    font-size: 22px;
  }

  .stat-value {
    font-size: 1.5rem;
  }

  .dashboard-charts {
    grid-template-columns: 1fr;
  }
}
</style>

<template>
    <!-- لوحة تحكم منصة ثمور-->
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-chart-line agricultural-icon"></i>
            <h3 class="card-title">لوحة تحكم منصة ثمور</h3>
          </div>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <!-- إحصائيات سريعة-->
        <div class="dashboard-stats">
          <div class="stat-card">
            <div class="stat-icon">
              <i class="fas fa-users"></i>
            </div>
            <div class="stat-content">
              <h3>{{ stats.users }}</h3>
              <p>المستخدمون</p>
            </div>
          </div>

          <div class="stat-card">
            <div class="stat-icon">
              <i class="fas fa-user-tie"></i>
            </div>
            <div class="stat-content">
              <h3>{{ stats.farmers }}</h3>
              <p>المزارعون</p>
            </div>
          </div>

          <div class="stat-card">
            <div class="stat-icon">
              <i class="fas fa-seedling"></i>
            </div>
            <div class="stat-content">
              <h3>{{ stats.farms }}</h3>
              <p>المزارع</p>
            </div>
          </div>

          <div class="stat-card">
            <div class="stat-icon">
              <i class="fas fa-leaf"></i>
            </div>
            <div class="stat-content">
              <h3>{{ stats.harvests }}</h3>
              <p>الحصادات</p>
            </div>
          </div>

          <div class="stat-card">
            <div class="stat-icon">
              <i class="fas fa-gavel"></i>
            </div>
            <div class="stat-content">
              <h3>{{ stats.auctions }}</h3>
              <p>المزادات</p>
            </div>
          </div>

          <div class="stat-card">
            <div class="stat-icon">
              <i class="fas fa-truck"></i>
            </div>
            <div class="stat-content">
              <h3>{{ stats.logistics }}</h3>
              <p>الخدمات اللوجستية</p>
            </div>
          </div>
        </div>

        <!-- المخططات-->
        <div class="dashboard-charts">
          <div class="chart-container">
            <h3>المحاصيل حسب النوع</h3>
            <canvas id="harvestsChart"></canvas>
          </div>

          <div class="chart-container">
            <h3>المزادات حسب الحالة</h3>
            <canvas id="auctionsChart"></canvas>
          </div>
        </div>
      </div>
    </div>
  </template>

  <script>
  /**
   * لوحة تحكم منصة ثمور
   *
   * هذا المكون مسؤول عن عرض الإحصائيات الرئيسية والمخططات.
   * يقوم بجلب البيانات من الـ API وعرضها بطريقة مرئية.
   * يستخدم Pinia stores لإدارة الحالة.
   */

  import { ref, onMounted } from 'vue';
  import { useAuthStore } from '@/stores/auth';
  import axios from 'axios';
  import Chart from 'chart.js/auto';

  export default {
    name: 'Dashboard',

    setup() {
      const authStore = useAuthStore();

      // بيانات الإحصائيات
      const stats = ref({
        users: 0,
        farmers: 0,
        farms: 0,
        harvests: 0,
        auctions: 0,
        active_auctions: 0,
        logistics: 0,
        pending_logistics: 0,
        harvests_stats: {}
      });

      const loading = ref(true);

      // جلب إحصائيات لوحة التحكم
      const fetchStats = async () => {
        try {
          const response = await axios.get('/dashboard-stats');
          // ✠ تأكد أن الـ API يرجع البيانات بالصيغة الصحيحة
          stats.value = response.data.data;
        } catch (error) {
          console.error('Error fetching dashboard stats:', error);
        }
      };

      // إنشاء مخطط المحاصيل
      const createHarvestsChart = () => {
        const ctx = document.getElementById('harvestsChart').getContext('2d');
        const harvestsStats = stats.value.harvests_stats || {};

        new Chart(ctx, {
          type: 'bar',
          data: {
            labels: Object.keys(harvestsStats),
            datasets: [{
              label: 'الكمية (طن)',
              data: Object.values(harvestsStats),
              backgroundColor: [
                'rgba(46, 125, 50, 0.7)',   // أخضر
                'rgba(139, 195, 74, 0.7)',  // أخضر فاتح
                'rgba(104, 159, 56, 0.7)',  // أخضر زيتوني
                'rgba(85, 139, 47, 0.7)',   // أخضر داكن
                'rgba(156, 204, 101, 0.7)', // أخضر مصفر
                'rgba(102, 187, 106, 0.7)'  // أخضر مائي
              ],
              borderColor: [
                'rgba(46, 125, 50, 1)',
                'rgba(139, 195, 74, 1)',
                'rgba(104, 159, 56, 1)',
                'rgba(85, 139, 47, 1)',
                'rgba(156, 204, 101, 1)',
                'rgba(102, 187, 106, 1)'
              ],
              borderWidth: 1
            }]
          },
          options: {
            responsive: true,
            plugins: {
              legend: {
                display: false
              }
            },
            scales: {
              y: {
                beginAtZero: true,
                grid: {
                  color: 'rgba(0, 0, 0, 0.05)'
                }
              },
              x: {
                grid: {
                  display: false
                }
              }
            }
          }
        });
      };

      // إنشاء مخطط المزادات
      const createAuctionsChart = () => {
        const ctx = document.getElementById('auctionsChart').getContext('2d');
        new Chart(ctx, {
          type: 'doughnut',
          data: {
            labels: ['نشط', 'منتهي'],
            datasets: [{
              data: [stats.value.active_auctions, stats.value.auctions - stats.value.active_auctions],
              backgroundColor: [
                'rgba(46, 125, 50, 0.7)',   // أخضر
                'rgba(139, 195, 74, 0.7)'   // أخضر فاتح
              ],
              borderColor: [
                'rgba(46, 125, 50, 1)',
                'rgba(139, 195, 74, 1)'
              ],
              borderWidth: 1
            }]
          },
          options: {
            responsive: true,
            plugins: {
              legend: {
                position: 'bottom'
              }
            }
          }
        });
      };

      onMounted(() => {
        fetchStats();

        // انتظار تحميل العناصر قبل إنشاء المخططات
        setTimeout(() => {
          createHarvestsChart();
          createAuctionsChart();
        }, 500);
      });

      return {
        stats,
        loading
      };
    }
  };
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
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 20px;
    margin-bottom: 40px;
  }

  .stat-card {
    background-color: white;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    padding: 25px;
    display: flex;
    align-items: center;
    transition: transform 0.3s, box-shadow 0.3s;
    border: 1px solid #e8f5e9;
  }

  .stat-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.12);
  }

  .stat-icon {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    margin-left: 15px;
    font-size: 24px;
    color: white;
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    box-shadow: 0 4px 10px rgba(76, 175, 80, 0.3);
  }

  .stat-card:nth-child(1) .stat-icon {
    background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
  }

  .stat-card:nth-child(2) .stat-icon {
    background: linear-gradient(135deg, #689f38 0%, #9ccc65 100%);
  }

  .stat-card:nth-child(3) .stat-icon {
    background: linear-gradient(135deg, #8bc34a 0%, #aed581 100%);
  }

  .stat-card:nth-child(4) .stat-icon {
    background: linear-gradient(135deg, #9ccc65 0%, #c5e1a5 100%);
  }

  .stat-card:nth-child(5) .stat-icon {
    background: linear-gradient(135deg, #7cb342 0%, #9ccc65 100%);
  }

  .stat-card:nth-child(6) .stat-icon {
    background: linear-gradient(135deg, #558b2f 0%, #8bc34a 100%);
  }

  .stat-content h3 {
    font-size: 28px;
    margin: 0 0 5px 0;
    color: #1b5e20;
    font-weight: 700;
  }

  .stat-content p {
    margin: 0;
    color: #689f38;
    font-weight: 500;
  }

  /* المخططات البيانية */
  .dashboard-charts {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
    gap: 30px;
  }

  .chart-container {
    background-color: white;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    padding: 25px;
    border: 1px solid #e8f5e9;
    transition: transform 0.3s, box-shadow 0.3s;
  }

  .chart-container:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.12);
  }

  .chart-container h3 {
    margin-top: 0;
    margin-bottom: 25px;
    color: #1b5e20;
    text-align: center;
    font-size: 20px;
    font-weight: 600;
  }

  /* تأثيرات حركية */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .agricultural-card {
    animation: fadeIn 0.6s ease-out;
  }

  .stat-card {
    animation: fadeIn 0.5s ease-out;
  }

  .chart-container {
    animation: fadeIn 0.7s ease-out;
  }

  /* تصميم متجاوب */
  @media (max-width: 768px) {
    .agricultural-card {
      margin: 10px;
    }

    .dashboard-stats {
      grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
      gap: 15px;
    }

    .stat-card {
      padding: 20px;
    }

    .stat-icon {
      width: 50px;
      height: 50px;
      font-size: 20px;
    }

    .stat-content h3 {
      font-size: 24px;
    }

    .dashboard-charts {
      grid-template-columns: 1fr;
      gap: 20px;
    }

    .chart-container {
      padding: 20px;
    }
  }
  </style>

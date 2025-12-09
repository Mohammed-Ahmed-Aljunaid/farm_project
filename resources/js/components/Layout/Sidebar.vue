 <!--<template>
  <aside class="main-sidebar sidebar-dark-primary elevation-4">
    <!-- Brand Logo--
    <router-link to="/" class="brand-link">
      <i class="fas fa-seedling brand-image" style="opacity: .8; font-size: 2rem; color: #28a745;"></i>
      <span class="brand-text font-weight-light">نظام إدارة المزارع</span>
    </router-link>

    <!-- Sidebar--
    <div class="sidebar">
      <!-- Sidebar user panel--
      <div class="user-panel mt-3 pb-3 mb-3 d-flex" v-if="user">
        <div class="image">
          <i class="fas fa-user-circle" style="font-size: 2rem; color: #fff;"></i>
        </div>
        <div class="info">
          <a href="#" class="d-block">{{ user.name }}</a>
          <small class="text-muted">{{ getRoleName(user.role) }}</small>
        </div>
      </div>

      <!-- Sidebar Menu--
      <nav class="mt-2">
        <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">

          <!-- لوحة التحكم--
          <li class="nav-item">
            <router-link to="/" class="nav-link" :class="{ active: $route.name === 'dashboard' }">
              <i class="nav-icon fas fa-tachometer-alt"></i>
              <p>لوحة التحكم</p>
            </router-link>
          </li>

          <!-- المستخدمين (للمديرين فقط)--
          <li class="nav-item" v-if="isAdmin">
            <a href="#" class="nav-link" :class="{ active: isUsersActive }">
              <i class="nav-icon fas fa-users"></i>
              <p>
                المستخدمين
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/users" class="nav-link" :class="{ active: $route.name === 'users.index' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>قائمة المستخدمين</p>
                </router-link>
              </li>
              <li class="nav-item">
                <router-link to="/users/create" class="nav-link" :class="{ active: $route.name === 'users.create' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>إضافة مستخدم</p>
                </router-link>
              </li>
            </ul>
          </li>

          <!-- المزارعين--
          <li class="nav-item" v-if="isAdmin">
            <a href="#" class="nav-link" :class="{ active: isFarmersActive }">
              <i class="nav-icon fas fa-user-tie"></i>
              <p>
                المزارعين
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/farmers" class="nav-link" :class="{ active: $route.name === 'farmers.index' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>قائمة المزارعين</p>
                </router-link>
              </li>
              <li class="nav-item">
                <router-link to="/farmers/create" class="nav-link" :class="{ active: $route.name === 'farmers.create' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>إضافة مزارع</p>
                </router-link>
              </li>
            </ul>
          </li>

          <!-- المزارع--
          <li class="nav-item" v-if="canAccessFarms">
            <a href="#" class="nav-link" :class="{ active: isFarmsActive }">
              <i class="nav-icon fas fa-seedling"></i>
              <p>
                المزارع
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/farms" class="nav-link" :class="{ active: $route.name === 'farms.index' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>قائمة المزارع</p>
                </router-link>
              </li>
              <li class="nav-item">
                <router-link to="/farms/create" class="nav-link" :class="{ active: $route.name === 'farms.create' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>إضافة مزرعة</p>
                </router-link>
              </li>
            </ul>
          </li>

          <!-- المحاصيل--
          <li class="nav-item" v-if="canAccessFarms">
            <a href="#" class="nav-link" :class="{ active: isHarvestsActive }">
              <i class="nav-icon fas fa-apple-alt"></i>
              <p>
                المحاصيل
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/harvests" class="nav-link" :class="{ active: $route.name === 'harvests.index' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>قائمة المحاصيل</p>
                </router-link>
              </li>
              <li class="nav-item">
                <router-link to="/harvests/create" class="nav-link" :class="{ active: $route.name === 'harvests.create' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>إضافة محصول</p>
                </router-link>
              </li>
            </ul>
          </li>

          <!-- طلبات التقييم --
          <li class="nav-item" v-if="canAccessFarms">
            <a href="#" class="nav-link" :class="{ active: isEvalRequestsActive }">
              <i class="nav-icon fas fa-clipboard-check"></i>
              <p>
                طلبات التقييم
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/eval-requests" class="nav-link" :class="{ active: $route.name === 'eval-requests.index' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>قائمة الطلبات</p>
                </router-link>
              </li>
              <li class="nav-item">
                <router-link to="/eval-requests/create" class="nav-link" :class="{ active: $route.name === 'eval-requests.create' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>طلب تقييم جديد</p>
                </router-link>
              </li>
            </ul>
          </li>

          <!-- تقارير الاستشاريين--
          <li class="nav-item" v-if="canAccessReports">
            <a href="#" class="nav-link" :class="{ active: isReportsActive }">
              <i class="nav-icon fas fa-file-alt"></i>
              <p>
                التقارير الاستشارية
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/consultant-reports" class="nav-link" :class="{ active: $route.name === 'consultant-reports.index' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>قائمة التقارير</p>
                </router-link>
              </li>
              <li class="nav-item" v-if="isConsultant">
                <router-link to="/consultant-reports/create" class="nav-link" :class="{ active: $route.name === 'consultant-reports.create' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>إنشاء تقرير</p>
                </router-link>
              </li>
            </ul>
          </li>

          <!-- المزادات--
          <li class="nav-item">
            <a href="#" class="nav-link" :class="{ active: isAuctionsActive }">
              <i class="nav-icon fas fa-gavel"></i>
              <p>
                المزادات
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/auctions" class="nav-link" :class="{ active: $route.name === 'auctions.index' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>قائمة المزادات</p>
                </router-link>
              </li>
              <li class="nav-item">
                <router-link to="/auctions/create" class="nav-link" :class="{ active: $route.name === 'auctions.create' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>إنشاء مزاد</p>
                </router-link>
              </li>
            </ul>
          </li>

          <!-- الخدمات اللوجستية--
          <li class="nav-item">
            <a href="#" class="nav-link" :class="{ active: isLogisticsActive }">
              <i class="nav-icon fas fa-truck"></i>
              <p>
                الخدمات اللوجستية
                <i class="right fas fa-angle-left"></i>
              </p>
            </a>
            <ul class="nav nav-treeview">
              <li class="nav-item">
                <router-link to="/logistics" class="nav-link" :class="{ active: $route.name === 'logistics.index' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>قائمة الخدمات</p>
                </router-link>
              </li>
              <li class="nav-item">
                <router-link to="/logistics/create" class="nav-link" :class="{ active: $route.name === 'logistics.create' }">
                  <i class="far fa-circle nav-icon"></i>
                  <p>إضافة خدمة</p>
                </router-link>
              </li>
            </ul>
          </li>

        </ul>
      </nav>
    </div>
  </aside>
</template>

<script>
import { computed } from 'vue';
import { useAuthStore } from '../../stores/auth';
import { useRoute } from 'vue-router';

export default {
  name: 'Sidebar',

  setup() {
    const authStore = useAuthStore();
    const route = useRoute();

    const user = computed(() => authStore.user);
    const isAdmin = computed(() => authStore.userRole === 'admin');
    const isFarmer = computed(() => authStore.userRole === 'farmer');
    const isConsultant = computed(() => authStore.userRole === 'consultant');

    const canAccessFarms = computed(() => isAdmin.value || isFarmer.value);
    const canAccessReports = computed(() => isAdmin.value || isConsultant.value);

    // حساب الروابط النشطة
    const isUsersActive = computed(() => route.path.startsWith('/users'));
    const isFarmersActive = computed(() => route.path.startsWith('/farmers'));
    const isFarmsActive = computed(() => route.path.startsWith('/farms'));
    const isHarvestsActive = computed(() => route.path.startsWith('/harvests'));
    const isEvalRequestsActive = computed(() => route.path.startsWith('/eval-requests'));
    const isReportsActive = computed(() => route.path.startsWith('/consultant-reports'));
    const isAuctionsActive = computed(() => route.path.startsWith('/auctions'));
    const isLogisticsActive = computed(() => route.path.startsWith('/logistics'));

    const getRoleName = (role) => {
      const roles = {
        'admin': 'مدير النظام',
        'farmer': 'مزارع',
        'consultant': 'استشاري'
      };
      return roles[role] || role;
    };

    return {
      user,
      isAdmin,
      isFarmer,
      isConsultant,
      canAccessFarms,
      canAccessReports,
      isUsersActive,
      isFarmersActive,
      isFarmsActive,
      isHarvestsActive,
      isEvalRequestsActive,
      isReportsActive,
      isAuctionsActive,
      isLogisticsActive,
      getRoleName
    };
  }
}
</script>

<style scoped>
.main-sidebar {
  position: fixed;
  top: 0;
  right: 0;
  height: 100vh;
  width: 260px;
  z-index: 1000;
  transition: margin-right 0.3s ease-in-out;
}

.brand-link {
  display: block;
  padding: 0.8125rem 0.5rem;
  text-decoration: none;
  color: rgba(255, 255, 255, 0.8);
}

.brand-text {
  font-size: 1.25rem;
  line-height: 1.5;
  margin-right: 0.5rem;
}

.nav-link.active {
  background-color: rgba(255, 255, 255, 0.1) !important;
}

@media (max-width: 992px) {
  .main-sidebar {
    margin-right: -260px;
  }

  .main-sidebar.sidebar-open {
    margin-right: 0;
  }
}
</style>
-->
 <template>
    <div class="sidebar">
      <div class="sidebar-header">
        <h3>منصة ثمور</h3>
      </div>
      <div class="sidebar-content">
        <ul class="nav-list">
          <li class="nav-item">
            <router-link to="/" class="nav-link">
              <i class="fas fa-home"></i>
              <span>الرئيسية</span>
            </router-link>
          </li>
          <li class="nav-item" v-if="userRole === 'admin'">
            <router-link to="/users" class="nav-link">
              <i class="fas fa-users"></i>
              <span>المستخدمون</span>
            </router-link>
          </li>
     
    
          <li class="nav-item">
            <router-link to="/eval-requests" class="nav-link">
              <i class="fas fa-clipboard-check"></i>
              <span>طلبات التقييم</span>
            </router-link>
          </li>
          <li class="nav-item" v-if="userRole === 'consultant' || userRole === 'admin'">
            <router-link to="/consultant-reports" class="nav-link">
              <i class="fas fa-file-alt"></i>
              <span>التقارير</span>
            </router-link>
        </li>
         
          <li class="nav-item">
            <router-view>
                <router-link to="/auctions" class="nav-link">
              <i class="fas fa-gavel"></i>
              <span>المزادات</span>
            </router-link>
            </router-view>

          </li>
          <li class="nav-item">
            <router-link to="/logistics" class="nav-link">
              <i class="fas fa-truck"></i>
              <span>الخدمات اللوجستية</span>
            </router-link>
          </li>

          <!-- إدارة المنتجات (للمديرين فقط) -->
          <li class="nav-item" v-if="userRole === 'admin'">
            <router-link to="/admin/products" class="nav-link">
              <i class="fas fa-apple-alt"></i>
              <span>إدارة المنتجات</span>
            </router-link>
          </li>

          <!-- سجل الطلبات (للمديرين فقط) -->
          <li class="nav-item" v-if="userRole === 'admin'">
            <router-link to="/admin/orders" class="nav-link">
              <i class="fas fa-shopping-basket"></i>
              <span>سجل الطلبات</span>
            </router-link>
          </li>

          <!-- طلبات النقل (للمديرين فقط) -->
          <li class="nav-item" v-if="userRole === 'admin'">
            <router-link to="/admin/logistics" class="nav-link">
              <i class="fas fa-truck-loading"></i>
              <span>طلبات النقل</span>
            </router-link>
          </li>
        </ul>
      </div>
      <div class="sidebar-footer">
        <button @click="logout" class="logout-btn">
          <i class="fas fa-sign-out-alt"></i>
          <span>تسجيل الخروج</span>
        </button>
      </div>
    </div>
  </template>

  <script>
  import { computed } from 'vue';
  import { useAuthStore } from '../../stores/auth';
  import { useRouter } from 'vue-router';

  export default {
    name: 'Sidebar',
    setup() {
      const authStore = useAuthStore();
      const router = useRouter();

      const userRole = computed(() => authStore.userRole);

      const logout = () => {
        authStore.logout();
        router.push('/login');
      };

      return {
        userRole,
        logout
      };
    }
  };
  </script>

  <style scoped>
  .sidebar {
    position: fixed;
    top: 0;
    right: 0;
    height: 100vh;
    width: 260px;
    background: linear-gradient(180deg, #1b5e20 0%, #2e7d32 100%);
    color: #ecf0f1;
    z-index: 1000;
    display: flex;
    flex-direction: column;
  }

  .sidebar-header {
    padding: 20px;
    text-align: center;
    border-bottom: 1px solid #34495e;
  }

  .sidebar-header h3 {
    margin: 0;
    font-size: 1.5rem;
  }

  .sidebar-content {
    flex: 1;
    overflow-y: auto;
  }

  .nav-list {
    list-style: none;
    padding: 0;
    margin: 0;
  }

  .nav-item {
    margin-bottom: 5px;
  }

    .nav-link {
    display: flex;
    align-items: center;
    padding: 12px 20px;
    color: #ecf0f1;
    text-decoration: none;
    transition: background-color 0.3s;
  }

  .nav-link:hover {
    background-color: #34495e;
  }

  .nav-link.router-link-active {
    background: linear-gradient(135deg, #4caf50 0%, #66bb6a 100%);
    box-shadow: 0 2px 8px rgba(76, 175, 80, 0.3);
  }

  .nav-link i {
    margin-left: 10px;
    font-size: 1.1rem;
  }

  .sidebar-footer {
    padding: 20px;
    border-top: 1px solid #34495e;
  }

  .logout-btn {
    display: flex;
    align-items: center;
    width: 100%;
    padding: 10px;
    background-color: transparent;
    border: none;
    color: #e74c3c;
    cursor: pointer;
    font-size: 1rem;
    transition: background-color 0.3s;
  }

  .logout-btn:hover {
    background-color: #2b4b06;
  }

  .logout-btn i {
    margin-left: 10px;
  }

  @media (max-width: 992px) {
    .sidebar {
      transform: translateX(100%);
      transition: transform 0.3s ease;
    }

    .sidebar.active {
      transform: translateX(0);
    }
  }
  </style>


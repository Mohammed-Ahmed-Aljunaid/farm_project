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

          <!-- طلبات الاستشارة (للمديرين فقط) -->
          <li class="nav-item" v-if="userRole === 'admin'">
            <router-link to="/consultation-requests" class="nav-link">
              <i class="fas fa-clipboard-list"></i>
              <span>طلبات الاستشارة</span>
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


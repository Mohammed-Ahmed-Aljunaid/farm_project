
/**
 * نظام التوجيه (Routing)
 *
 * هذا الملف مسؤول عن تعريف مسارات التطبيق وحمايتها.
 * يستخدم Vue Router لإدارة التنقل بين الصفحات المختلفة.
 */
import { createRouter, createWebHistory } from 'vue-router';
import { useAuthStore } from '../stores/auth';

// استيراد المكونات
import Login from '../components/Auth/Login.vue';
import Register from '../components/Auth/Register.vue';
import ForgotPassword from '../components/Auth/ForgotPassword.vue';
import ResetPassword from '../components/Auth/ResetPassword.vue';
import Dashboard from '../components/Dashboard/Dashboard.vue';
import UserList from '../components/Users/UserList.vue';
import UserDetails from '../components/Users/UserDetails.vue';
import UserForm from '../components/Users/UserForm.vue';
import FarmerList from '../components/Farmers/FarmerList.vue';
import FarmerForm from '../components/Farmers/FarmerForm.vue';
import FarmerDetails from '../components/Farmers/FarmerDetails.vue';
import FarmList from '../components/Farms/FarmList.vue';
import FarmForm from '../components/Farms/FarmForm.vue';
import HarvestList from '../components/Harvests/HarvestList.vue';
import HarvestForm from '../components/Harvests/HarvestForm.vue';
import HarvestDetails from '../components/Harvests/HarvestDetails.vue';
import EvalRequestList from '../components/EvalRequests/EvalRequestList.vue';
import EvalRequestForm from '../components/EvalRequests/EvalRequestForm.vue';
import ReportList from '../components/ConsultantReports/ReportList.vue';
import ReportForm from '../components/ConsultantReports/ReportForm.vue';
import AuctionList from '../components/Auctions/AuctionList.vue';
import AuctionForm from '../components/Auctions/AuctionForm.vue';
import LogisticsList from '../components/Logistics/LogisticsList.vue';
import LogisticsForm from '../components/Logistics/LogisticsForm.vue';
import UserProfile from '../components/Auth/UserProfile.vue';

// تعريف المسارات
const routes = [
  // مسارات المصادقة (متاحة للضيوف فقط)
  {
    path: '/login',
    name: 'login',
    component: Login,
    meta: { guest: true }
  },
  {
    path: '/profile/:id',
    name: 'UserProfile',
    component: UserProfile,

  },
  {
    path: '/register',
    name: 'register',
    component: Register,
    meta: { guest: true }
  },
  {
    path: '/forgot-password',
    name: 'forgot-password',
    component: ForgotPassword,
    meta: { guest: true }
  },
  {
    path: '/reset-password/:token',
    name: 'reset-password',
    component: ResetPassword,
    meta: { guest: true }
  },
  // لوحة التحكم (تتطلب مصادقة)
  {
    path: '/',
    name: 'dashboard',
    component: Dashboard,
    meta: { requiresAuth: true }
  },
  // مسارات المستخدمين (للمشرفين فقط)
  {
    path: '/users',
    name: 'users.index',
    component: UserList,
    meta: { requiresAuth: true, role: 'admin' }
  },
  {
    path: '/users/create',
    name: 'users.create',
    component: UserForm,
    meta: { requiresAuth: true, role: 'admin' }
  },
  {
    path: '/users/:id/edit',
    name: 'users.edit',
    component: UserForm,
    meta: { requiresAuth: true, role: 'admin' }
  },
  {
    path: '/users/:id',
    name: 'users.show',
    component: UserDetails,
    meta: { requiresAuth: true, role: 'admin' }
  },
  // مسارات المزارعين
  {
    path: '/farmers',
    name: 'farmers.index',
    component: FarmerList,
    meta: { requiresAuth: true }
  },
  {
    path: '/farmers/create',
    name: 'farmers.create',
    component: FarmerForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/farmers/:id/edit',
    name: 'farmers.edit',
    component: FarmerForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/farmers/:id',
    name: 'farmers.show',
    component: FarmerDetails,
    meta: { requiresAuth: true }
  },
  // مسارات المزارع
  {
    path: '/farms',
    name: 'farms.index',
    component: FarmList,
    meta: { requiresAuth: true }
  },
  {
    path: '/farms/create',
    name: 'farms.create',
    component: FarmForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/farms/:id/edit',
    name: 'farms.edit',
    component: FarmForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/farms/:id',
    name: 'farms.show',
    component: () => import('../components/Farms/FarmDetails.vue'),
    meta: { requiresAuth: true }
  },
  // مسارات الحصادات
  {
    path: '/harvests',
    name: 'harvests.index',
    component: HarvestList,
    meta: { requiresAuth: true }
  },
  {
    path: '/harvests/create',
    name: 'harvests.create',
    component: HarvestForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/harvests/:id/edit',
    name: 'harvests.edit',
    component: HarvestForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/harvests/:id',
    name: 'harvests.show',
    component: HarvestDetails,
    meta: { requiresAuth: true }
  },
  // مسارات طلبات التقييم
  {
    path: '/eval-requests',
    name: 'eval-requests.index',
    component: EvalRequestList,
    meta: { requiresAuth: true }
  },
  {
    path: '/eval-requests/create',
    name: 'eval-requests.create',
    component: EvalRequestForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/eval-requests/:id/edit',
    name: 'eval-requests.edit',
    component: EvalRequestForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/eval-requests/:id',
    name: 'eval-requests.show',
    component: () => import('../components/EvalRequests/EvalRequestDetails.vue'),
  //  meta: { requiresAuth: true }
  },
  // مسارات تقارير الاستشاريين
  {
    path: '/consultant-reports',
    name: 'consultant-reports.index',
    component: ReportList,
    meta: { requiresAuth: true }
  },
  {
    path: '/consultant-reports/create',
    name: 'consultant-reports.create',
    component: ReportForm,
    meta: { requiresAuth: true, role: 'consultant' }
  },
  {
    path: '/consultant-reports/:id/edit',
    name: 'consultant-reports.edit',
    component: ReportForm,
    meta: { requiresAuth: true, role: 'consultant' }
  },
  {
    path: '/consultant-reports/:id',
    name: 'consultant-reports.show',
    component: () => import('../components/ConsultantReports/ReportDetails.vue'),
    meta: { requiresAuth: true }
  },
  // مسارات المزادات
  {
    path: '/auctions',
    name: 'auctions.index',
    component: AuctionList,
    meta: { requiresAuth: true }
  },
  {
    path: '/auctions/create',
    name: 'auctions.create',
    component: AuctionForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/auctions/:id/edit',
    name: 'auctions.edit',
    component: AuctionForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/auctions/:id',
    name: 'auctions.show',
    component: () => import('../components/Auctions/AuctionDetails.vue'),
    meta: { requiresAuth: true }
  },
  // مسارات الخدمات اللوجستية
  {
    path: '/logistics',
    name: 'logistics.index',
    component: LogisticsList,
    meta: { requiresAuth: true }
  },
  {
    path: '/logistics/create',
    name: 'logistics.create',
    component: LogisticsForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/logistics/:id/edit',
    name: 'logistics.edit',
    component: LogisticsForm,
    meta: { requiresAuth: true }
  },
  {
    path: '/logistics/:id',
    name: 'logistics.show',
    component: () => import('../components/Logistics/LogisticsDetails.vue'),
    meta: { requiresAuth: true }
  },
  // مسارات أخرى
  {
    path: '/users/:id',
    name: 'users.show',
    component: () => import('../components/Users/UserDetails.vue'),
    meta: { requiresAuth: true, role: 'admin' }
  },

];

// إنشاء مثيل Router
const router = createRouter({
  history: createWebHistory(),
  routes
});

// حارس التوجيه للتحقق من المصادقة
router.beforeEach(async (to, from, next) => {
  const authStore = useAuthStore();

  // انتظر حتى يتم تهيئة حالة المصادقة
  if (!authStore.getIsInitialized) {
    try {
      // تحقق مما إذا كان هناك بيانات مستخدم في النافذة (من Laravel)
      if (window.Laravel && window.Laravel.user) {
        // إذا كان هناك مستخدم مسجل في Laravel، قم بتحديث حالة Pinia
        await authStore.setUser(window.Laravel.user);
      } else {
        // تحقق من وجود توكن في التخزين المحلي
        const token = localStorage.getItem('token');
        if (token) {
          // إذا كان هناك توكن، حاول جلب بيانات المستخدم
          await authStore.fetchUser();
        } else {
          // تعيين الحالة كمهيئة
          authStore.isInitialized = true;
        }
      }
    } catch (error) {
      console.error('Error checking authentication status:', error);
      authStore.isInitialized = true;
    }
  }

  const isAuthenticated = authStore.getIsAuthenticated;
  const userRole = authStore.getUserRole;

  // التحقق من أن المسار يتطلب مصادقة
  if (to.matched.some(record => record.meta.requiresAuth)) {
    if (!isAuthenticated) {
      next('/login');
    } else {
      // التحقق من الصلاحيات
      if (to.meta.role && to.meta.role !== userRole) {
        next('/'); // إعادة التوجيه للصفحة الرئيسية إذا لم تكن هناك صلاحية
      } else {
        next();
      }
    }
  }
  // التحقق من أن المسار للضيوف فقط
  else if (to.matched.some(record => record.meta.guest)) {
    if (isAuthenticated) {
      next('/');
    } else {
      next();
    }
  }
  else {
    next();
  }
});

export default router;

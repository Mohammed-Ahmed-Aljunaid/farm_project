 <template>
  <header class="header">
    <div class="header-left">
      <button class="menu-toggle" @click="toggleSidebar">
        <i class="fas fa-bars"></i>
      </button>

      <h1 class="page-title">{{ pageTitle }}</h1>
    </div>

    <div class="header-right">
      <div class="notifications">
        <button class="notification-btn" @click="toggleNotifications">
          <i class="fas fa-bell"></i>
          <span v-if="unreadNotifications > 0" class="notification-badge">
            {{ unreadNotifications }}
          </span>
        </button>

        <div v-if="showNotifications" class="notification-dropdown">
          <div class="notification-header">
            <h3>الإشعارات</h3>
            <button @click="markAllAsRead" class="mark-read-btn">
              تحديد الكل كمقروء
            </button>
          </div>

          <div class="notification-list">
            <div v-if="notifications.length === 0" class="no-notifications">
              لا توجد إشعارات
            </div>

            <div v-else>
              <div
                v-for="notification in notifications"
                :key="notification.id"
                class="notification-item"
                :class="{ 'unread': !notification.read_at }"
              >
                <div class="notification-content">
                  <div class="notification-message">{{ notification.data?.message || notification.message }}</div>
                  <div class="notification-time">{{ formatTime(notification.created_at) }}</div>
                </div>

                <button
                  v-if="!notification.read_at"
                  @click="markAsRead(notification.id)"
                  class="mark-read-btn"
                >
                  <i class="fas fa-check"></i>
                </button>
              </div>
            </div>
          </div>

          <div class="notification-footer">
            <router-link to="/notifications" class="view-all-btn">
              عرض جميع الإشعارات
            </router-link>
          </div>
        </div>
      </div>

      <div class="user-menu">
        <div class="user-info" @click="toggleUserMenu">
          <div class="user-avatar">
            <i class="fas fa-user-circle"></i>
          </div>
          <div class="user-details">
            <div class="user-name">{{ userName }}</div>
            <div class="user-role">{{ userRoleLabel }}</div>
          </div>
          <i class="fas fa-chevron-down"></i>
        </div>

        <div v-if="showUserMenu" class="user-dropdown">
          <router-link to="/profile" class="dropdown-item">
            <i class="fas fa-user"></i>
            <span>الملف الشخصي</span>
          </router-link>

          <router-link to="/settings" class="dropdown-item">
            <i class="fas fa-cog"></i>
            <span>الإعدادات</span>
          </router-link>

          <div class="dropdown-divider"></div>

          <button @click="logout" class="dropdown-item">
            <i class="fas fa-sign-out-alt"></i>
            <span>تسجيل الخروج</span>
          </button>
        </div>
      </div>
    </div>
  </header>
</template>

<!--<script>
import { ref, computed, onMounted, onBeforeUnmount } from 'vue';
import { useAuthStore } from '../../stores/auth';
import { useRouter, useRoute } from 'vue-router';
import axios from 'axios';

export default {
  name: 'Header',

  setup() {
    const authStore = useAuthStore();
    const router = useRouter();
    const route = useRoute();

    const showNotifications = ref(false);
    const showUserMenu = ref(false);
    const notifications = ref([]);

    const userName = computed(() => authStore.user?.name || 'مستخدم');
    const userRole = computed(() => authStore.userRole || '');
    const userRoleLabel = computed(() => {
      const role = userRole.value;
      const roleLabels = {
        'admin': 'مدير النظام',
        'consultant': 'استشاري',
        'farmer': 'مزارع',
        'user': 'مستخدم'
      };
      return roleLabels[role] || role;
    });

    const unreadNotifications = computed(() => {
        return (notifications.value || []).filter(n => !n.read_at).length;
    });

    const pageTitle = computed(() => {
      const routeName = route.name;
      const titles = {
        'dashboard': 'لوحة التحكم',
        'users.index': 'المستخدمون',
        'users.create': 'إضافة مستخدم',
        'users.edit': 'تعديل مستخدم',
        'users.show': 'تفاصيل المستخدم',
        'farmers.index': 'المزارعون',
        'farmers.create': 'إضافة مزارع',
        'farmers.edit': 'تعديل مزارع',
        'farmers.show': 'تفاصيل المزارع',
        'farms.index': 'المزارع',
        'farms.create': 'إضافة مزرعة',
        'farms.edit': 'تعديل مزرعة',
        'farms.show': 'تفاصيل المزرعة',
        'harvests.index': 'المحاصيل',
        'harvests.create': 'إضافة محصول',
        'harvests.edit': 'تعديل محصول',
        'harvests.show': 'تفاصيل المحصول',
        'eval-requests.index': 'طلبات التقييم',
        'eval-requests.create': 'طلب تقييم جديد',
        'eval-requests.edit': 'تعديل طلب التقييم',
        'eval-requests.show': 'تفاصيل طلب التقييم',
        'consultant-reports.index': 'التقارير الاستشارية',
        'consultant-reports.create': 'إنشاء تقرير',
        'consultant-reports.edit': 'تعديل تقرير',
        'consultant-reports.show': 'تفاصيل التقرير',
        'auctions.index': 'المزادات',
        'auctions.create': 'إنشاء مزاد',
        'auctions.edit': 'تعديل مزاد',
        'auctions.show': 'تفاصيل المزاد',
        'logistics.index': 'الخدمات اللوجستية',
        'logistics.create': 'إضافة خدمة لوجستية',
        'logistics.edit': 'تعديل خدمة لوجستية',
        'logistics.show': 'تفاصيل الخدمة اللوجستية'
      };
      return titles[routeName] || 'نظام إدارة المزارع';
    });

    // تبديل الشريط الجانبي
    const toggleSidebar = () => {
      document.body.classList.toggle('sidebar-collapsed');
    };

    // تبديل قائمة الإشعارات
    const toggleNotifications = () => {
      showNotifications.value = !showNotifications.value;
      showUserMenu.value = false;
    };

    // تبديل قائمة المستخدم
    const toggleUserMenu = () => {
      showUserMenu.value = !showUserMenu.value;
      showNotifications.value = false;
    };

    // جلب الإشعارات
    const fetchNotifications = async () => {
      try {
        const response = await axios.get('/api/notifications');
        notifications.value = response.data;
      } catch (error) {
        console.error('Error fetching notifications:', error);
        // إنشاء إشعارات تجريبية في حالة عدم وجود API
        notifications.value = [
          {
            id: 1,
            message: 'تم إنشاء طلب تقييم جديد',
            read_at: null,
            created_at: new Date()
          },
          {
            id: 2,
            message: 'تم قبول طلب التقييم الخاص بك',
            read_at: new Date(),
            created_at: new Date(Date.now() - 3600000)
          }
        ];
      }
    };

    // تحديد الإشعار كمقروء
    const markAsRead = async (id) => {
      try {
        await axios.put(`/api/notifications/${id}/read`);

        // تحديث الإشعار في القائمة
        const notification = notifications.value.find(n => n.id === id);
        if (notification) {
          notification.read_at = new Date();
        }
      } catch (error) {
        console.error('Error marking notification as read:', error);
        // تحديث محلي في حالة فشل الطلب
        const notification = notifications.value.find(n => n.id === id);
        if (notification) {
          notification.read_at = new Date();
        }
      }
    };

    // تحديد جميع الإشعارات كمقروءة
    const markAllAsRead = async () => {
      try {
        await axios.put('/api/notifications/read-all');

        // تحديث جميع الإشعارات في القائمة
        notifications.value.forEach(notification => {
          notification.read_at = new Date();
        });
      } catch (error) {
        console.error('Error marking all notifications as read:', error);
        // تحديث محلي في حالة فشل الطلب
        notifications.value.forEach(notification => {
          notification.read_at = new Date();
        });
      }
    };

    // تسجيل الخروج
    const logout = async () => {
      try {
        await authStore.logout();
        router.push('/login');
      } catch (error) {
        console.error('Logout error:', error);
      }
    };

    // تنسيق الوقت
    const formatTime = (timeString) => {
      const date = new Date(timeString);
      const now = new Date();
      const diffInSeconds = Math.floor((now - date) / 1000);

      if (diffInSeconds < 60) {
        return 'الآن';
      } else if (diffInSeconds < 3600) {
        const minutes = Math.floor(diffInSeconds / 60);
        return `منذ ${minutes} دقيقة`;
      } else if (diffInSeconds < 86400) {
        const hours = Math.floor(diffInSeconds / 3600);
        return `منذ ${hours} ساعة`;
      } else {
        const days = Math.floor(diffInSeconds / 86400);
        return `منذ ${days} يوم`;
      }
    };

    // إغلاق القوائم عند النقر خارجها
    const handleClickOutside = (event) => {
      const notificationsEl = document.querySelector('.notifications');
      const userMenuEl = document.querySelector('.user-menu');

      if (
        showNotifications.value &&
        notificationsEl &&
        !notificationsEl.contains(event.target)
      ) {
        showNotifications.value = false;
      }

      if (
        showUserMenu.value &&
        userMenuEl &&
        !userMenuEl.contains(event.target)
      ) {
        showUserMenu.value = false;
      }
    };

    onMounted(() => {
      fetchNotifications();
      document.addEventListener('click', handleClickOutside);
    });

    onBeforeUnmount(() => {
      document.removeEventListener('click', handleClickOutside);
    });

    return {
      showNotifications,
      showUserMenu,
      notifications,
      userName,
      userRoleLabel,
      unreadNotifications,
      pageTitle,
      toggleSidebar,
      toggleNotifications,
      toggleUserMenu,
      markAsRead,
      markAllAsRead,
      logout,
      formatTime
    };
  }
};
</script>
-->
<script>
import { ref, computed, onMounted, onBeforeUnmount } from 'vue';
import { useAuthStore } from '../../stores/auth';
import { useRouter, useRoute } from 'vue-router';
import axios from 'axios';

export default {
  name: 'Header',

  setup() {
    const authStore = useAuthStore();
    const router = useRouter();
    const route = useRoute();

    const showNotifications = ref(false);
    const showUserMenu = ref(false);
    // التغيير الرئيسي: تهيئة notifications كمصفوفة فارغة
    const notifications = ref([]);

    const userName = computed(() => authStore.user?.name || 'مستخدم');
    const userRole = computed(() => authStore.userRole || '');
    const userRoleLabel = computed(() => {
      const role = userRole.value;
      const roleLabels = {
        'admin': 'مدير النظام',
        'consultant': 'استشاري',
        'farmer': 'مزارع',
        'user': 'مستخدم'
      };
      return roleLabels[role] || role;
    });

    // تعديل دالة unreadNotifications للتحقق من نوع البيانات
    const unreadNotifications = computed(() => {
      // التحقق من أن notifications.value مصفوفة قبل استخدام filter
      if (!Array.isArray(notifications.value)) {
        return 0;
      }
      return notifications.value.filter(n => !n.read_at).length;
    });

    const pageTitle = computed(() => {
      const routeName = route.name;
      const titles = {
        'dashboard': 'لوحة التحكم',
        'users.index': 'المستخدمون',
        'users.create': 'إضافة مستخدم',
        'users.edit': 'تعديل مستخدم',
        'users.show': 'تفاصيل المستخدم',
        'farmers.index': 'المزارعون',
        'farmers.create': 'إضافة مزارع',
        'farmers.edit': 'تعديل مزارع',
        'farmers.show': 'تفاصيل المزارع',
        'farms.index': 'المزارع',
        'farms.create': 'إضافة مزرعة',
        'farms.edit': 'تعديل مزرعة',
        'farms.show': 'تفاصيل المزرعة',
        'harvests.index': 'المحاصيل',
        'harvests.create': 'إضافة محصول',
        'harvests.edit': 'تعديل محصول',
        'harvests.show': 'تفاصيل المحصول',
        'eval-requests.index': 'طلبات التقييم',
        'eval-requests.create': 'طلب تقييم جديد',
        'eval-requests.edit': 'تعديل طلب التقييم',
        'eval-requests.show': 'تفاصيل طلب التقييم',
        'consultant-reports.index': 'التقارير الاستشارية',
        'consultant-reports.create': 'إنشاء تقرير',
        'consultant-reports.edit': 'تعديل تقرير',
        'consultant-reports.show': 'تفاصيل التقرير',
        'auctions.index': 'المزادات',
        'auctions.create': 'إنشاء مزاد',
        'auctions.edit': 'تعديل مزاد',
        'auctions.show': 'تفاصيل المزاد',
        'logistics.index': 'الخدمات اللوجستية',
        'logistics.create': 'إضافة خدمة لوجستية',
        'logistics.edit': 'تعديل خدمة لوجستية',
        'logistics.show': 'تفاصيل الخدمة اللوجستية'
      };
      return titles[routeName] || 'نظام إدارة المزارع';
    });

    // تبديل الشريط الجانبي
    const toggleSidebar = () => {
      document.body.classList.toggle('sidebar-collapsed');
    };

    // تبديل قائمة الإشعارات
    const toggleNotifications = () => {
      showNotifications.value = !showNotifications.value;
      showUserMenu.value = false;
    };

    // تبديل قائمة المستخدم
    const toggleUserMenu = () => {
      showUserMenu.value = !showUserMenu.value;
      showNotifications.value = false;
    };

    // جلب الإشعارات
    const fetchNotifications = async () => {
      try {
        const response = await axios.get('/api/notifications');
        // التحقق من أن الاستجابة مصفوفة
        if (Array.isArray(response.data)) {
          notifications.value = response.data;
        } else {
          console.warn('Notifications response is not an array:', response.data);
          notifications.value = [];
        }
      } catch (error) {
        console.error('Error fetching notifications:', error);
        // إنشاء إشعارات تجريبية في حالة عدم وجود API
        notifications.value = [
          {
            id: 1,
            message: 'تم إنشاء طلب تقييم جديد',
            read_at: null,
            created_at: new Date()
          },
          {
            id: 2,
            message: 'تم قبول طلب التقييم الخاص بك',
            read_at: new Date(),
            created_at: new Date(Date.now() - 3600000)
          }
        ];
      }
    };

    // تحديد الإشعار كمقروء
    const markAsRead = async (id) => {
      try {
        await axios.put(`/api/notifications/${id}/read`);

        // تحديث الإشعار في القائمة
        const notification = notifications.value.find(n => n.id === id);
        if (notification) {
          notification.read_at = new Date();
        }
      } catch (error) {
        console.error('Error marking notification as read:', error);
        // تحديث محلي في حالة فشل الطلب
        const notification = notifications.value.find(n => n.id === id);
        if (notification) {
          notification.read_at = new Date();
        }
      }
    };

    // تحديد جميع الإشعارات كمقروءة
    const markAllAsRead = async () => {
      try {
        await axios.put('/api/notifications/read-all');

        // تحديث جميع الإشعارات في القائمة
        if (Array.isArray(notifications.value)) {
          notifications.value.forEach(notification => {
            notification.read_at = new Date();
          });
        }
      } catch (error) {
        console.error('Error marking all notifications as read:', error);
        // تحديث محلي في حالة فشل الطلب
        if (Array.isArray(notifications.value)) {
          notifications.value.forEach(notification => {
            notification.read_at = new Date();
          });
        }
      }
    };

    // تسجيل الخروج
    const logout = async () => {
      try {
        await authStore.logout();
        router.push('/login');
      } catch (error) {
        console.error('Logout error:', error);
      }
    };

    // تنسيق الوقت
    const formatTime = (timeString) => {
      if (!timeString) return '';

      const date = new Date(timeString);
      const now = new Date();
      const diffInSeconds = Math.floor((now - date) / 1000);

      if (diffInSeconds < 60) {
        return 'الآن';
      } else if (diffInSeconds < 3600) {
        const minutes = Math.floor(diffInSeconds / 60);
        return `منذ ${minutes} دقيقة`;
      } else if (diffInSeconds < 86400) {
        const hours = Math.floor(diffInSeconds / 3600);
        return `منذ ${hours} ساعة`;
      } else {
        const days = Math.floor(diffInSeconds / 86400);
        return `منذ ${days} يوم`;
      }
    };

    // إغلاق القوائم عند النقر خارجها
    const handleClickOutside = (event) => {
      const notificationsEl = document.querySelector('.notifications');
      const userMenuEl = document.querySelector('.user-menu');

      if (
        showNotifications.value &&
        notificationsEl &&
        !notificationsEl.contains(event.target)
      ) {
        showNotifications.value = false;
      }

      if (
        showUserMenu.value &&
        userMenuEl &&
        !userMenuEl.contains(event.target)
      ) {
        showUserMenu.value = false;
      }
    };

    onMounted(() => {
      fetchNotifications();
      document.addEventListener('click', handleClickOutside);
    });

    onBeforeUnmount(() => {
      document.removeEventListener('click', handleClickOutside);
    });

    return {
      showNotifications,
      showUserMenu,
      notifications,
      userName,
      userRoleLabel,
      unreadNotifications,
      pageTitle,
      toggleSidebar,
      toggleNotifications,
      toggleUserMenu,
      markAsRead,
      markAllAsRead,
      logout,
      formatTime
    };
  }
};
</script>
<style scoped>
.header {
  background-color: white;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
  padding: 15px 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  position: sticky;
  top: 0;
  z-index: 999;
}

.header-left {
  display: flex;
  align-items: center;
}

.menu-toggle {
  background: none;
  border: none;
  font-size: 20px;
  cursor: pointer;
  color: #2c3e50;
  margin-left: 15px;
  padding: 5px;
  border-radius: 4px;
  transition: background-color 0.3s;
}

.menu-toggle:hover {
  background-color: #f8f9fa;
}

.page-title {
  margin: 0;
  font-size: 24px;
  color: #2c3e50;
  font-weight: 600;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 20px;
}

.notifications {
  position: relative;
}

.notification-btn {
  background: none;
  border: none;
  font-size: 20px;
  cursor: pointer;
  color: #2c3e50;
  position: relative;
  padding: 5px;
  border-radius: 4px;
  transition: background-color 0.3s;
}

.notification-btn:hover {
  background-color: #f8f9fa;
}

.notification-badge {
  position: absolute;
  top: -2px;
  right: -2px;
  background-color: #e74c3c;
  color: white;
  font-size: 10px;
  width: 18px;
  height: 18px;
  border-radius: 50%;
  display: flex;
  justify-content: center;
  align-items: center;
  font-weight: bold;
}

.notification-dropdown {
  position: absolute;
  top: 100%;
  right: 0;
  width: 350px;
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  margin-top: 10px;
}

.notification-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px;
  border-bottom: 1px solid #eee;
}

.notification-header h3 {
  margin: 0;
  font-size: 16px;
  color: #2c3e50;
}

.mark-read-btn {
  background: none;
  border: none;
  color: #3498db;
  font-size: 12px;
  cursor: pointer;
  padding: 4px 8px;
  border-radius: 4px;
  transition: background-color 0.3s;
}

.mark-read-btn:hover {
  background-color: #f8f9fa;
}

.notification-list {
  max-height: 300px;
  overflow-y: auto;
}

.no-notifications {
  padding: 20px;
  text-align: center;
  color: #7f8c8d;
}

.notification-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px;
  border-bottom: 1px solid #eee;
  transition: background-color 0.3s;
}

.notification-item:hover {
  background-color: #f8f9fa;
}

.notification-item.unread {
  background-color: #e8f5e8;
}

.notification-content {
  flex: 1;
}

.notification-message {
  margin-bottom: 5px;
  color: #2c3e50;
  font-size: 14px;
}

.notification-time {
  font-size: 12px;
  color: #7f8c8d;
}

.notification-footer {
  padding: 10px 15px;
  text-align: center;
  border-top: 1px solid #eee;
}

.view-all-btn {
  display: block;
  color: #3498db;
  text-decoration: none;
  font-size: 14px;
  transition: color 0.3s;
}

.view-all-btn:hover {
  color: #2980b9;
}

.user-menu {
  position: relative;
}

.user-info {
  display: flex;
  align-items: center;
  cursor: pointer;
  padding: 5px 10px;
  border-radius: 4px;
  transition: background-color 0.3s;
  gap: 10px;
}

.user-info:hover {
  background-color: #f8f9fa;
}

.user-avatar {
  font-size: 28px;
  color: #3498db;
}

.user-details {
  text-align: right;
  min-width: 120px;
}

.user-name {
  font-weight: bold;
  color: #2c3e50;
  font-size: 14px;
}

.user-role {
  font-size: 12px;
  color: #7f8c8d;
}

.fa-chevron-down {
  font-size: 12px;
  color: #7f8c8d;
  transition: transform 0.3s;
}

.user-info:hover .fa-chevron-down {
  transform: rotate(180deg);
}

.user-dropdown {
  position: absolute;
  top: 100%;
  right: 0;
  width: 200px;
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  z-index: 1000;
  margin-top: 10px;
  padding: 8px 0;
}

.dropdown-item {
  display: flex;
  align-items: center;
  padding: 10px 15px;
  color: #2c3e50;
  text-decoration: none;
  transition: background-color 0.3s;
  border: none;
  background: none;
  width: 100%;
  text-align: right;
  cursor: pointer;
  gap: 10px;
}

.dropdown-item:hover {
  background-color: #f8f9fa;
}

.dropdown-item i {
  width: 16px;
  text-align: center;
  color: #7f8c8d;
}

.dropdown-divider {
  height: 1px;
  background-color: #eee;
  margin: 5px 0;
}

@media (max-width: 768px) {
  .header {
    padding: 10px 15px;
  }

  .page-title {
    font-size: 20px;
  }

  .user-details {
    display: none;
  }

  .notification-dropdown,
  .user-dropdown {
    width: 280px;
  }
}
</style>

 <!--<template>
    <header class="app-header">
      <div class="header-content">
        <button class="menu-toggle" @click="toggleSidebar">
          <i class="fas fa-bars"></i>
        </button>
        <div class="header-title">
          <h1>{{ pageTitle }}</h1>
        </div>
        <div class="header-actions">
          <div class="user-info">
            <span class="user-name">{{ userName }}</span>
            <div class="user-avatar">
              <img :src="userAvatar" alt="User Avatar">
            </div>
          </div>
        </div>
      </div>
    </header>
  </template>

  <script>
  import { computed } from 'vue';
  import { useRoute } from 'vue-router';
  import { useAuthStore } from '../../stores/auth';

  export default {
    name: 'Header',
    setup() {
      const route = useRoute();
      const authStore = useAuthStore();

      const pageTitle = computed(() => {
        return route.meta.title || 'منصة ثمور';
      });

      const userName = computed(() => {
        return authStore.user ? authStore.user.name : 'مستخدم';
      });

      const userAvatar = computed(() => {
        return authStore.user && authStore.user.avatar
          ? authStore.user.avatar
          : 'https://via.placeholder.com/40';
      });

      const toggleSidebar = () => {
        document.querySelector('.sidebar').classList.toggle('active');
      };

      return {
        pageTitle,
        userName,
        userAvatar,
        toggleSidebar
      };
    }
  };
  </script>

  <style scoped>
  .app-header {
    background-color: #ffffff;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    padding: 0 20px;
    height: 60px;
    display: flex;
    align-items: center;
    position: sticky;
    top: 0;
    z-index: 100;
  }

  .header-content {
    display: flex;
    align-items: center;
    justify-content: space-between;
    width: 100%;
  }

  .menu-toggle {
    display: none;
    background: none;
    border: none;
    font-size: 1.2rem;
    cursor: pointer;
    color: #2c3e50;
  }

  .header-title h1 {
    margin: 0;
    font-size: 1.5rem;
    color: #2c3e50;
  }

  .header-actions {
    display: flex;
    align-items: center;
  }

  .user-info {
    display: flex;
    align-items: center;
  }

  .user-name {
    margin-left: 10px;
    font-weight: 600;
  }

  .user-avatar img {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    object-fit: cover;
  }

  @media (max-width: 992px) {
    .menu-toggle {
      display: block;
    }
  }
  </style>
 -->

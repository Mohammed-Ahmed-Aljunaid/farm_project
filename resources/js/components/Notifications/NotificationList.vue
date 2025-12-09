<template>
  <div class="notifications-container">
    <div class="card">
      <div class="card-header d-flex justify-content-between align-items-center">
        <h4 class="mb-0">الإشعارات</h4>
        <button 
          v-if="unreadCount > 0" 
          @click="markAllAsRead" 
          class="btn btn-sm btn-primary"
          :disabled="loading"
        >
          تحديد الكل كمقروء
        </button>
      </div>
      
      <div class="card-body">
        <!-- Loading State -->
        <div v-if="loading && notifications.length === 0" class="text-center py-4">
          <div class="spinner-border text-primary" role="status">
            <span class="visually-hidden">جاري التحميل...</span>
          </div>
        </div>

        <!-- Error State -->
        <div v-else-if="error" class="alert alert-danger">
          {{ error }}
        </div>

        <!-- Empty State -->
        <div v-else-if="notifications.length === 0" class="text-center py-5">
          <i class="bi bi-bell-slash fs-1 text-muted"></i>
          <p class="text-muted mt-3">لا توجد إشعارات</p>
        </div>

        <!-- Notifications List -->
        <div v-else class="notifications-list">
          <div 
            v-for="notification in notifications" 
            :key="notification.id"
            class="notification-item"
            :class="{ 'unread': !notification.read_at && !notification.is_read }"
            @click="markAsRead(notification.id)"
          >
            <div class="notification-icon">
              <i :class="getNotificationIcon(notification.type)"></i>
            </div>
            
            <div class="notification-content flex-grow-1">
              <h6 class="notification-title mb-1">{{ notification.title || notification.data?.title }}</h6>
              <p class="notification-body mb-1">{{ notification.body || notification.data?.message }}</p>
              <small class="text-muted">{{ formatDate(notification.created_at) }}</small>
            </div>

            <div class="notification-actions">
              <button 
                @click.stop="deleteNotification(notification.id)" 
                class="btn btn-sm btn-outline-danger"
                :disabled="loading"
              >
                <i class="bi bi-trash"></i>
              </button>
            </div>
          </div>
        </div>

        <!-- Pagination -->
        <div v-if="notifications.length > 0" class="mt-3">
          <nav>
            <ul class="pagination justify-content-center">
              <li class="page-item" :class="{ disabled: !hasPrevPage }">
                <a class="page-link" href="#" @click.prevent="loadPage(currentPage - 1)">السابق</a>
              </li>
              <li class="page-item active">
                <span class="page-link">{{ currentPage }}</span>
              </li>
              <li class="page-item" :class="{ disabled: !hasNextPage }">
                <a class="page-link" href="#" @click.prevent="loadPage(currentPage + 1)">التالي</a>
              </li>
            </ul>
          </nav>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { useNotificationsStore } from '@/stores/notifications';
import { computed, onMounted, ref } from 'vue';

export default {
  name: 'NotificationList',
  
  setup() {
    const notificationsStore = useNotificationsStore();
    const currentPage = ref(1);

    const notifications = computed(() => notificationsStore.getNotifications);
    const unreadCount = computed(() => notificationsStore.getUnreadCount);
    const loading = computed(() => notificationsStore.isLoading);
    const error = computed(() => notificationsStore.getError);

    const hasPrevPage = computed(() => currentPage.value > 1);
    const hasNextPage = computed(() => notifications.value.length >= 20);

    const loadNotifications = async () => {
      try {
        await notificationsStore.fetchNotifications({ page: currentPage.value });
      } catch (err) {
        console.error('Failed to load notifications:', err);
      }
    };

    const markAsRead = async (id) => {
      try {
        await notificationsStore.markAsRead(id);
      } catch (err) {
        console.error('Failed to mark as read:', err);
      }
    };

    const markAllAsRead = async () => {
      if (confirm('هل تريد تحديد جميع الإشعارات كمقروءة؟')) {
        try {
          await notificationsStore.markAllAsRead();
        } catch (err) {
          console.error('Failed to mark all as read:', err);
        }
      }
    };

    const deleteNotification = async (id) => {
      if (confirm('هل تريد حذف هذا الإشعار؟')) {
        try {
          await notificationsStore.deleteNotification(id);
        } catch (err) {
          console.error('Failed to delete notification:', err);
        }
      }
    };

    const loadPage = (page) => {
      if (page < 1) return;
      currentPage.value = page;
      loadNotifications();
    };

    const getNotificationIcon = (type) => {
      const icons = {
        'product_approved': 'bi bi-check-circle text-success',
        'product_rejected': 'bi bi-x-circle text-danger',
        'new_order': 'bi bi-cart text-primary',
        'new_bid': 'bi bi-hammer text-warning',
        'consultation_assigned': 'bi bi-clipboard-check text-info',
        'default': 'bi bi-bell text-secondary'
      };
      return icons[type] || icons.default;
    };

    const formatDate = (date) => {
      if (!date) return '';
      const d = new Date(date);
      const now = new Date();
      const diff = now - d;
      
      const minutes = Math.floor(diff / 60000);
      const hours = Math.floor(diff / 3600000);
      const days = Math.floor(diff / 86400000);

      if (minutes < 1) return 'الآن';
      if (minutes < 60) return `منذ ${minutes} دقيقة`;
      if (hours < 24) return `منذ ${hours} ساعة`;
      if (days < 7) return `منذ ${days} يوم`;
      
      return d.toLocaleDateString('ar-EG', { 
        year: 'numeric', 
        month: 'short', 
        day: 'numeric' 
      });
    };

    onMounted(() => {
      loadNotifications();
    });

    return {
      notifications,
      unreadCount,
      loading,
      error,
      currentPage,
      hasPrevPage,
      hasNextPage,
      markAsRead,
      markAllAsRead,
      deleteNotification,
      loadPage,
      getNotificationIcon,
      formatDate
    };
  }
};
</script>

<style scoped>
.notifications-container {
  max-width: 800px;
  margin: 0 auto;
  padding: 20px;
}

.notifications-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.notification-item {
  display: flex;
  align-items: start;
  gap: 15px;
  padding: 15px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  background: white;
  transition: all 0.2s;
  cursor: pointer;
}

.notification-item:hover {
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
  transform: translateY(-2px);
}

.notification-item.unread {
  background: #f0f7ff;
  border-color: #2196F3;
  border-left-width: 4px;
}

.notification-icon {
  font-size: 24px;
  padding-top: 2px;
}

.notification-content {
  flex: 1;
}

.notification-title {
  font-weight: 600;
  color: #333;
  margin: 0;
}

.notification-body {
  color: #666;
  margin: 0;
  font-size: 14px;
}

.notification-actions {
  display: flex;
  gap: 8px;
}

@media (max-width: 768px) {
  .notification-item {
    flex-direction: column;
  }
  
  .notification-actions {
    width: 100%;
    justify-content: flex-end;
  }
}
</style>

import { defineStore } from 'pinia';
import axios from 'axios';

export const useNotificationsStore = defineStore('notifications', {
    state: () => ({
        notifications: [],
        unreadCount: 0,
        loading: false,
        error: null,
    }),

    getters: {
        getNotifications: (state) => state.notifications,
        getUnreadCount: (state) => state.unreadCount,
        isLoading: (state) => state.loading,
        getError: (state) => state.error,
    },

    actions: {
        // جلب الإشعارات
        async fetchNotifications(params = {}) {
            this.loading = true;
            this.error = null;

            try {
                const response = await axios.get('/api/notifications', { params });
                this.notifications = response.data.data || response.data;
                // حساب غير المقرؤة
                this.unreadCount = this.notifications.filter(n => !n.read_at).length;
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في جلب الإشعارات';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // تحديد إشعار كمقروء
        async markAsRead(id) {
            this.loading = true;
            this.error = null;

            try {
                // تحديث محلي فوري لتحسين الاستجابة
                const notification = this.notifications.find(n => n.id === id);
                if (notification && !notification.read_at) {
                    notification.read_at = new Date().toISOString();
                    this.unreadCount = Math.max(0, this.unreadCount - 1);
                }

                const response = await axios.put(`/api/notifications/${id}`, { read: true });
                return response.data;
            } catch (error) {
                // تراجع في حالة الخطأ
                const notification = this.notifications.find(n => n.id === id);
                if (notification) {
                    notification.read_at = null; // إعادة تعيين
                    this.unreadCount++;
                }
                this.error = error.response?.data?.message || 'فشل في تحديث حالة الإشعار';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // تحديد الكل كمقروء
        async markAllAsRead() {
            this.loading = true;
            this.error = null;

            try {
                // تحديث محلي
                this.notifications.forEach(n => n.read_at = new Date().toISOString());
                this.unreadCount = 0;

                await axios.post('/api/notifications/mark-all-read');
                return true;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في تحديث جميع الإشعارات';
                // إعادة تحميل البيانات للتصحيح
                this.fetchNotifications();
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // حذف إشعار
        async deleteNotification(id) {
            this.loading = true;
            this.error = null;

            try {
                await axios.delete(`/api/notifications/${id}`);
                const notification = this.notifications.find(n => n.id === id);
                if (notification && !notification.read_at) {
                    this.unreadCount = Math.max(0, this.unreadCount - 1);
                }
                this.notifications = this.notifications.filter(n => n.id !== id);
                return true;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في حذف الإشعار';
                throw error;
            } finally {
                this.loading = false;
            }
        }
    }
});

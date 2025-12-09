import { defineStore } from 'pinia';
import axios from 'axios';

export const useOrdersStore = defineStore('orders', {
    state: () => ({
        orders: [],
        loading: false,
        error: null
    }),

    getters: {
        allOrders: (state) => state.orders,
        isLoading: (state) => state.loading,
        getError: (state) => state.error
    },

    actions: {
        async fetchOrders(params = {}) {
            this.loading = true;
            try {
                const response = await axios.get('/api/orders', { params });
                this.orders = response.data.data;
                return response;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch orders';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // جلب مشتريات المستخدم
        async fetchMyPurchases() {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.get('/api/my-purchases');
                this.orders = response.data.data;
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch purchases';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // جلب مبيعات المستخدم
        async fetchMySales() {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.get('/api/my-sales');
                this.orders = response.data.data;
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch sales';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // تحديث حالة الطلب
        async updateOrderStatus(id, status) {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.put(`/api/orders/${id}`, { status });
                const index = this.orders.findIndex(o => o.id === id);
                if (index !== -1) {
                    this.orders[index] = response.data.data;
                }
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to update order status';
                throw error;
            } finally {
                this.loading = false;
            }
        }
    }
});

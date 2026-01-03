import { defineStore } from 'pinia';
import axios from 'axios';

export const useLogisticsRequestsStore = defineStore('logisticsRequests', {
    state: () => ({
        requests: [],
        loading: false,
        error: null
    }),

    getters: {
        allRequests: (state) => state.requests,
        isLoading: (state) => state.loading,
        getError: (state) => state.error
    },

    actions: {
        async fetchRequests(params = {}) {
            this.loading = true;
            try {
                const response = await axios.get('/api/logistics-requests', { params });
                this.requests = response.data.data;
                return response;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch requests';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async createRequest(data) {
            this.loading = true;
            try {
                const response = await axios.post('/api/logistics-requests', data);
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل إرسال الطلب';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async respondToRequest(id, responseData) {
            this.loading = true;
            try {
                const response = await axios.post(`/api/logistics-requests/${id}/respond`, responseData);

                // Update the request in the store
                const index = this.requests.findIndex(r => r.id === id);
                if (index !== -1) {
                    this.requests[index] = response.data.data;
                }

                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to send response';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async acceptOffer(id) {
            this.loading = true;
            try {
                const response = await axios.post(`/api/logistics-requests/${id}/accept`);
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل قبول العرض';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async rejectOffer(id, reason) {
            this.loading = true;
            try {
                const response = await axios.post(`/api/logistics-requests/${id}/reject`, { reason });
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل رفض العرض';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async getOrderLogistics(orderId) {
            this.loading = true;
            try {
                const response = await axios.get(`/api/orders/${orderId}/logistics`);
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل جلب الطلبات اللوجستية';
                throw error;
            } finally {
                this.loading = false;
            }
        }
    }
});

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
        }
    }
});

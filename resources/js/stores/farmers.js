import { defineStore } from 'pinia';
import axios from 'axios';

export const useFarmersStore = defineStore('farmers', {
  state: () => ({
    farmers: [],
    loading: false,
    error: null,
  }),

  getters: {
    getFarmers: (state) => state.farmers,
    isLoading: (state) => state.loading,
    getError: (state) => state.error,
  },

  actions: {
    async fetchFarmers(params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/farmers', { params });
        this.farmers = response.data.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farmers';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchFarmer(id) {
      this.loading = true;  
      this.error = null;

      try {
        const response = await axios.get(`/api/farmers/${id}`);
        console.log('API Response:', response.data); // إضافة هذا للتأكد من الاستجابة
        this.farmers = response.data.data; // تأكد من استخدام .data.data إذا كان الاستجابة تحتوي على ترقيم صفحات
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farmer';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async createFarmer(farmerData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/farmers', farmerData);
        this.farmers.push(response.data.data);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to create farmer';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateFarmer(id, farmerData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.put(`/api/farmers/${id}`, farmerData);
        const index = this.farmers.findIndex(farmer => farmer.id === id);
        if (index !== -1) {
          this.farmers[index] = response.data.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to update farmer';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async deleteFarmer(id) {
      this.loading = true;
      this.error = null;

      try {
        await axios.delete(`/api/farmers/${id}`);
        this.farmers = this.farmers.filter(farmer => farmer.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to delete farmer';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async toggleFarmerStatus(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post(`/api/farmers/${id}/toggle-status`);
        const index = this.farmers.findIndex(farmer => farmer.id === id);
        if (index !== -1) {
          this.farmers[index].is_active = response.data.data.is_active;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to toggle farmer status';
        throw error;
      } finally {
        this.loading = false;
      }
    },
  },
});

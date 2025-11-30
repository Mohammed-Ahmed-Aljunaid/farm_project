import { defineStore } from 'pinia';
import axios from 'axios';

export const useLogisticsStore = defineStore('logistics', {
  state: () => ({
    logisticsServices: [],
    loading: false,
    error: null,
  }),

  getters: {
    getLogisticsServices: (state) => state.logisticsServices,
    isLoading: (state) => state.loading,
    getError: (state) => state.error,
  },

  actions: {
    async fetchLogisticsServices(params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/logistics-services', { params });
        this.logisticsServices = response.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في جلب الخدمات اللوجستية';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchLogisticsService(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/logistics-services/${id}`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في جلب الخدمة اللوجستية';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async createLogisticsService(serviceData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/logistics-services', serviceData);
        this.logisticsServices.push(response.data);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في إنشاء الخدمة اللوجستية';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateLogisticsService(id, serviceData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.put(`/api/logistics-services/${id}`, serviceData);
        const index = this.logisticsServices.findIndex(service => service.id === id);
        if (index !== -1) {
          this.logisticsServices[index] = response.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في تحديث الخدمة اللوجستية';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async deleteLogisticsService(id) {
      this.loading = true;
      this.error = null;

      try {
        await axios.delete(`/api/logistics-services/${id}`);
        this.logisticsServices = this.logisticsServices.filter(service => service.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في حذف الخدمة اللوجستية';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateServiceStatus(id, status) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.patch(`/api/logistics-services/${id}/status`, { status });
        const index = this.logisticsServices.findIndex(service => service.id === id);
        if (index !== -1) {
          this.logisticsServices[index].status = response.data.status;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في تحديث حالة الخدمة';
        throw error;
      } finally {
        this.loading = false;
      }
    },
  },
});

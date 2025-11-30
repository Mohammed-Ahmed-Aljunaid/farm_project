import { defineStore } from 'pinia';
import axios from 'axios';

export const useConsultantReportsStore = defineStore('consultantReports', {
  state: () => ({
    consultantReports: [],
    loading: false,
    error: null,
  }),

  getters: {
    getConsultantReports: (state) => state.consultantReports,
    isLoading: (state) => state.loading,
    getError: (state) => state.error,
  },

  actions: {
    async fetchConsultantReports(params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/consultant-reports', { params });
        this.consultantReports = response.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch consultant reports';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchConsultantReport(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/consultant-reports/${id}`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch consultant report';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async createConsultantReport(consultantReportData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/consultant-reports', consultantReportData);
        this.consultantReports.push(response.data);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to create consultant report';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateConsultantReport(id, consultantReportData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.put(`/api/consultant-reports/${id}`, consultantReportData);
        const index = this.consultantReports.findIndex(item => item.id === id);
        if (index !== -1) {
          this.consultantReports[index] = response.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to update consultant report';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async deleteConsultantReport(id) {
      this.loading = true;
      this.error = null;

      try {
        await axios.delete(`/api/consultant-reports/${id}`);
        this.consultantReports = this.consultantReports.filter(item => item.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to delete consultant report';
        throw error;
      } finally {
        this.loading = false;
      }
    },
  }
});

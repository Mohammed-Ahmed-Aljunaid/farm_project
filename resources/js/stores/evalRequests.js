import { defineStore } from 'pinia';
import axios from 'axios';

export const useEvalRequestsStore = defineStore('evalRequests', {
  state: () => ({
    evalRequests: [],
    loading: false,
    error: null,
  }),

  getters: {
    getEvalRequests: (state) => state.evalRequests,
    isLoading: (state) => state.loading,
    getError: (state) => state.error,
  },

  actions: {
    async fetchEvalRequests(params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/consultation-requests', { params });
        this.evalRequests = response.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch evaluation requests';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchEvalRequest(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/consultation-requests/${id}`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch evaluation request';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async createEvalRequest(evalRequestData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/consultation-requests', evalRequestData);
        this.evalRequests.push(response.data);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to create evaluation request';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateEvalRequest(id, evalRequestData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.put(`/api/consultation-requests/${id}`, evalRequestData);
        const index = this.evalRequests.findIndex(item => item.id === id);
        if (index !== -1) {
          this.evalRequests[index] = response.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to update evaluation request';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async deleteEvalRequest(id) {
      this.loading = true;
      this.error = null;

      try {
        await axios.delete(`/api/consultation-requests/${id}`);
        this.evalRequests = this.evalRequests.filter(item => item.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to delete evaluation request';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // الدوال الجديدة

    // جلب استشاراتي (للمزارع)
    async fetchMyConsultations() {
      this.loading = true;
      this.error = null;
      try {
        const response = await axios.get('/api/my-consultations');
        this.evalRequests = response.data.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch my consultations';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // جلب الاستشارات المكلف بها (للاستشاري)
    async fetchAssignedToMe() {
      this.loading = true;
      this.error = null;
      try {
        const response = await axios.get('/api/consultations/assigned');
        this.evalRequests = response.data.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch assigned consultations';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // تقديم تقرير (للاستشاري)
    async submitReport(id, reportData) {
      this.loading = true;
      this.error = null;
      try {
        const response = await axios.post(`/api/consultations/${id}/submit-report`, reportData);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to submit report';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // قبول استشارة (للأدمن)
    async approveConsultation(id) {
      this.loading = true;
      this.error = null;
      try {
        const response = await axios.post(`/api/consultations/${id}/approve`);
        // تحديث الحالة
        const index = this.evalRequests.findIndex(i => i.id === id);
        if (index !== -1) {
          this.evalRequests[index].status = 'approved';
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to approve consultation';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // رفض استشارة (للأدمن)
    async rejectConsultation(id, reason) {
      this.loading = true;
      this.error = null;
      try {
        const response = await axios.post(`/api/consultations/${id}/reject`, { reason });
        // تحديث الحالة
        const index = this.evalRequests.findIndex(i => i.id === id);
        if (index !== -1) {
          this.evalRequests[index].status = 'rejected';
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to reject consultation';
        throw error;
      } finally {
        this.loading = false;
      }
    }
  }
});

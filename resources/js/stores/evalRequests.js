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
        const response = await axios.get('/api/eval-requests', { params });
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
        const response = await axios.get(`/api/eval-requests/${id}`);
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
        const response = await axios.post('/api/eval-requests', evalRequestData);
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
        const response = await axios.put(`/api/eval-requests/${id}`, evalRequestData);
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
        await axios.delete(`/api/eval-requests/${id}`);
        this.evalRequests = this.evalRequests.filter(item => item.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to delete evaluation request';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateEvalRequestStatus(id, statusData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post(`/api/eval-requests/${id}/update-status`, statusData);
        const index = this.evalRequests.findIndex(item => item.id === id);
        if (index !== -1) {
          this.evalRequests[index] = response.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to update evaluation request status';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchFarmEvalRequests(farmId, params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/farms/${farmId}/eval-requests`, { params });
        this.evalRequests = response.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farm evaluation requests';
        throw error;
      } finally {
        this.loading = false;
      }
    },
  }
});

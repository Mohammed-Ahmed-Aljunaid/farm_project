/*import { defineStore } from 'pinia';
import axios from 'axios';

export const useFarmsStore = defineStore('farms', {
  state: () => ({
    farms: [],
    loading: false,
    error: null,
  }),

  getters: {
    getFarms: (state) => state.farms,
    isLoading: (state) => state.loading,
    getError: (state) => state.error,
  },

  actions: {
    async fetchFarms(params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/farms', { params });
        this.farms = response.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farms';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchFarm(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/farms/${id}`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farm';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async createFarm(farmData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/farms', farmData);
        this.farms.push(response.data);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to create farm';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateFarm(id, farmData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.put(`/api/farms/${id}`, farmData);
        const index = this.farms.findIndex(farm => farm.id === id);
        if (index !== -1) {
          this.farms[index] = response.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to update farm';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async deleteFarm(id) {
      this.loading = true;
      this.error = null;

      try {
        await axios.delete(`/api/farms/${id}`);
        this.farms = this.farms.filter(farm => farm.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to delete farm';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async toggleFarmStatus(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post(`/api/farms/${id}/toggle-status`);
        const index = this.farms.findIndex(farm => farm.id === id);
        if (index !== -1) {
          this.farms[index].status = response.data.status;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to toggle farm status';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchFarmerFarms(farmerId) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/farmers/${farmerId}/farms`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farmer farms';
        throw error;
      } finally {
        this.loading = false;
      }
    },
  },
});*/

// stores/farms.js
import { defineStore } from 'pinia';
import axios from 'axios';

export const useFarmsStore = defineStore('farms', {
  state: () => ({
    farms: [],
    loading: false,
    error: null,
  }),

  getters: {
    getFarms: (state) => state.farms,
    isLoading: (state) => state.loading,
    getError: (state) => state.error,
  },

  actions: {
    async fetchFarms(params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/farms', { params });
        this.farms = response.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farms';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchFarm(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/farms/${id}`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farm';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async createFarm(farmData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/farms', farmData);
        this.farms.push(response.data.data);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to create farm';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateFarm(id, farmData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.put(`/api/farms/${id}`, farmData);
        const index = this.farms.findIndex(farm => farm.id === id);
        if (index !== -1) {
          this.farms[index] = response.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to update farm';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async deleteFarm(id) {
      this.loading = true;
      this.error = null;

      try {
        await axios.delete(`/api/farms/${id}`);
        this.farms = this.farms.filter(farm => farm.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to delete farm';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async toggleFarmStatus(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post(`/api/farms/${id}/toggle-status`);
        const index = this.farms.findIndex(farm => farm.id === id);
        if (index !== -1) {
          this.farms[index].status = response.data.status;
          this.farms[index].status_label = response.data.status_label;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to toggle farm status';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchFarmerFarms(farmerId) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/farmers/${farmerId}/farms`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farmer farms';
        throw error;
      } finally {
        this.loading = false;
      }
    },
  },
});

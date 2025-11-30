import { defineStore } from 'pinia';
import axios from 'axios';

export const useHarvestsStore = defineStore('harvests', {
  state: () => ({
    harvests: [],
    loading: false,
    error: null,
  }),

  getters: {
    getHarvests: (state) => state.harvests,
    isLoading: (state) => state.loading,
    getError: (state) => state.error,
  },

  actions: {
    /**
     * جلب قائمة المحاصيل من الخادم
     * 
     * @param {Object} params - معاملات البحث والتصفية
     * @returns {Promise} - وعد يحتوي على بيانات المحاصيل
     */
    async fetchHarvests(params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/harvests', { params });
        this.harvests = response.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch harvests';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * جلب محصول محدد من الخادم
     * 
     * @param {number} id - معرف المحصول
     * @returns {Promise} - وعد يحتوي على بيانات المحصول
     */
    async fetchHarvest(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/harvests/${id}`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch harvest';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * إنشاء محصول جديد
     * 
     * @param {Object} harvestData - بيانات المحصول الجديد
     * @returns {Promise} - وعد يحتوي على بيانات المحصول المنشأ
     */
    async createHarvest(harvestData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/harvests', harvestData);
        this.harvests.push(response.data);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to create harvest';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * تحديث محصول موجود
     * 
     * @param {number} id - معرف المحصول
     * @param {Object} harvestData - بيانات المحصول المحدثة
     * @returns {Promise} - وعد يحتوي على بيانات المحصول المحدث
     */
    async updateHarvest(id, harvestData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.put(`/api/harvests/${id}`, harvestData);
        const index = this.harvests.findIndex(harvest => harvest.id === id);
        if (index !== -1) {
          this.harvests[index] = response.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to update harvest';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * حذف محصول محدد
     * 
     * @param {number} id - معرف المحصول
     * @returns {Promise} - وعد يحتوي على نتيجة العملية
     */
    async deleteHarvest(id) {
      this.loading = true;
      this.error = null;

      try {
        await axios.delete(`/api/harvests/${id}`);
        this.harvests = this.harvests.filter(harvest => harvest.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to delete harvest';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * تبديل حالة المحصول (نشط/غير نشط)
     * 
     * @param {number} id - معرف المحصول
     * @returns {Promise} - وعد يحتوي على بيانات المحصول المحدث
     */
    async toggleHarvestStatus(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post(`/api/harvests/${id}/toggle-status`);
        const index = this.harvests.findIndex(harvest => harvest.id === id);
        if (index !== -1) {
          this.harvests[index].is_active = response.data.is_active;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to toggle harvest status';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * جلب محاصيل مزرعة محددة
     * 
     * @param {number} farmId - معرف المزرعة
     * @returns {Promise} - وعد يحتوي على بيانات محاصيل المزرعة
     */
    async fetchFarmHarvests(farmId) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/farms/${farmId}/harvests`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch farm harvests';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * جلب إحصائيات المحاصيل
     * 
     * @returns {Promise} - وعد يحتوي على إحصائيات المحاصيل
     */
    async fetchHarvestStats() {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/harvests/stats');
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch harvest stats';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * جلب أنواع المحاصيل المتاحة
     * 
     * @returns {Promise} - وعد يحتوي على أنواع المحاصيل
     */
    async fetchHarvestTypes() {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/harvests/types');
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch harvest types';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * جلب وحدات القياس المتاحة
     * 
     * @returns {Promise} - وعد يحتوي على وحدات القياس
     */
    async fetchUnits() {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/harvests/units');
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to fetch units';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * البحث في المحاصيل
     * 
     * @param {string} query - نص البحث
     * @param {Object} filters - مرشحات البحث
     * @returns {Promise} - وعد يحتوي على نتائج البحث
     */
    async searchHarvests(query, filters = {}) {
      this.loading = true;
      this.error = null;

      try {
        const params = {
          search: query,
          ...filters
        };
        const response = await axios.get('/api/harvests/search', { params });
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to search harvests';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * تصدير بيانات المحاصيل
     * 
     * @param {string} format - تنسيق التصدير (csv, excel, pdf)
     * @param {Object} filters - مرشحات التصدير
     * @returns {Promise} - وعد يحتوي على رابط التحميل
     */
    async exportHarvests(format = 'csv', filters = {}) {
      this.loading = true;
      this.error = null;

      try {
        const params = {
          format,
          ...filters
        };
        const response = await axios.get('/api/harvests/export', { 
          params,
          responseType: 'blob'
        });
        
        // إنشاء رابط التحميل
        const url = window.URL.createObjectURL(new Blob([response.data]));
        const link = document.createElement('a');
        link.href = url;
        link.setAttribute('download', `harvests.${format}`);
        document.body.appendChild(link);
        link.click();
        link.remove();
        window.URL.revokeObjectURL(url);
        
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'Failed to export harvests';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    /**
     * إعادة تعيين حالة المتجر
     */
    resetState() {
      this.harvests = [];
      this.loading = false;
      this.error = null;
    }
  },
});
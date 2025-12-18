import { defineStore } from 'pinia';
import axios from 'axios';

export const useAuctionsStore = defineStore('auctions', {
  state: () => ({
    auctions: [],
    loading: false,
    error: null,
    statistics: null,
    pagination: null,
    bids: [] // قائمة المزايدات الخاصة بالمستخدم
  }),

  getters: {
    getAuctions: (state) => state.auctions,
    isLoading: (state) => state.loading,
    getError: (state) => state.error,
    getActiveAuctions: (state) => state.auctions.filter(auction => auction.status === 'active'),
    getEndedAuctions: (state) => state.auctions.filter(auction => auction.status === 'ended'),
  },

  actions: {
    async fetchAuctions(params = {}) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get('/api/auctions', { params });
        // Handle paginated response - extract data array
        this.auctions = response.data.data || response.data;
        this.pagination = response.data.meta || null;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في جلب المزادات';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async fetchStatistics() {
      try {
        const response = await axios.get('/api/auctions/statistics');
        this.statistics = response.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في جلب الإحصائيات';
        throw error;
      }
    },

    async fetchAuction(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.get(`/api/auctions/${id}`);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في جلب تفاصيل المزاد';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async createAuction(auctionData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/auctions', auctionData);
        // Ensure auctions is an array before pushing
        if (Array.isArray(this.auctions)) {
          // The response contains { message, auction }
          const auction = response.data.auction || response.data;
          this.auctions.push(auction);
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في إنشاء المزاد';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async updateAuction(id, auctionData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.put(`/api/auctions/${id}`, auctionData);
        const index = this.auctions.findIndex(auction => auction.id === id);
        if (index !== -1) {
          this.auctions[index] = response.data;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في تحديث المزاد';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async deleteAuction(id) {
      this.loading = true;
      this.error = null;

      try {
        await axios.delete(`/api/auctions/${id}`);
        this.auctions = this.auctions.filter(auction => auction.id !== id);
        return true;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في حذف المزاد';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async placeBid(auctionId, bidAmount) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post(`/api/auctions/${auctionId}/bid`, { amount: bidAmount });
        // تحديث المزاد بالمزايدة الجديدة
        const index = this.auctions.findIndex(auction => auction.id === auctionId);
        if (index !== -1) {
          this.auctions[index].current_bid = response.data.current_bid;
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في تقديم المزايدة';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async cancelAuction(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.patch(`/api/auctions/${id}/cancel`);
        const index = this.auctions.findIndex(auction => auction.id === id);
        if (index !== -1) {
          this.auctions[index].status = 'cancelled';
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في إلغاء المزاد';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    async completeAuction(id) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.patch(`/api/auctions/${id}/complete`);
        const index = this.auctions.findIndex(auction => auction.id === id);
        if (index !== -1) {
          this.auctions[index].status = 'completed';
        }
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في إكمال المزاد';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // جلب مزايداتي
    async fetchMyBids() {
      this.loading = true;
      this.error = null;
      try {
        const response = await axios.get('/api/my-bids');
        this.bids = response.data.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في جلب المزايدات';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // جلب المزادات التي فاز بها المستخدم
    async fetchWonAuctions() {
      this.loading = true;
      this.error = null;
      try {
        const response = await axios.get('/api/auctions/won');
        this.bids = response.data.data; // هنا قد تكون bids أو auctions حسب ال backend response structure، لكن غالباً نعرضها كقائمة bids ناجحة
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في جلب المزادات الرابحة';
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // جلب المزادات التي خسرها المستخدم
    async fetchLostAuctions() {
      this.loading = true;
      this.error = null;
      try {
        const response = await axios.get('/api/auctions/lost');
        this.bids = response.data.data;
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || 'فشل في جلب المزادات الخاسرة';
        throw error;
      } finally {
        this.loading = false;
      }
    }
  },
});

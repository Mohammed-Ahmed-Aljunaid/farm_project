import { defineStore } from 'pinia';
import axios from 'axios';

export const useConsultationRequestsStore = defineStore('consultationRequests', {
    state: () => ({
        consultationRequests: [],
        currentRequest: null,
        loading: false,
        error: null
    }),

    getters: {
        getRequestById: (state) => (id) => {
            return state.consultationRequests.find(req => req.id === id);
        },

        pendingRequests: (state) => {
            return state.consultationRequests.filter(req => req.status === 'pending');
        },

        inProgressRequests: (state) => {
            return state.consultationRequests.filter(req => req.status === 'in_progress');
        },

        completedRequests: (state) => {
            return state.consultationRequests.filter(req => req.status === 'completed');
        }
    },

    actions: {
        async fetchConsultationRequests(filters = {}) {
            this.loading = true;
            this.error = null;

            try {
                const params = new URLSearchParams();

                if (filters.status) params.append('status', filters.status);
                if (filters.type) params.append('type', filters.type);
                if (filters.consultant_id) params.append('consultant_id', filters.consultant_id);
                if (filters.farmer_id) params.append('farmer_id', filters.farmer_id);

                const response = await axios.get(`/api/consultation-requests?${params.toString()}`);

                this.consultationRequests = response.data.data || response.data;
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في تحميل طلبات الاستشارة';
                console.error('Error fetching consultation requests:', error);
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async getConsultationRequest(id) {
            this.loading = true;
            this.error = null;

            try {
                const response = await axios.get(`/api/consultation-requests/${id}`);
                this.currentRequest = response.data;
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في تحميل تفاصيل الطلب';
                console.error('Error fetching consultation request:', error);
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async assignConsultant(id, consultantId) {
            this.loading = true;
            this.error = null;

            try {
                const response = await axios.put(`/api/consultation-requests/${id}`, {
                    consultant_id: consultantId,
                    status: 'in_progress'
                });

                // تحديث الطلب في القائمة
                const index = this.consultationRequests.findIndex(req => req.id === id);
                if (index !== -1) {
                    this.consultationRequests[index] = response.data.data || response.data;
                }

                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في تعيين المستشار';
                console.error('Error assigning consultant:', error);
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async updateStatus(id, status) {
            this.loading = true;
            this.error = null;

            try {
                const response = await axios.put(`/api/consultation-requests/${id}`, {
                    status: status
                });

                // تحديث الطلب في القائمة
                const index = this.consultationRequests.findIndex(req => req.id === id);
                if (index !== -1) {
                    this.consultationRequests[index] = response.data.data || response.data;
                }

                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في تحديث الحالة';
                console.error('Error updating status:', error);
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async deleteConsultationRequest(id) {
            this.loading = true;
            this.error = null;

            try {
                await axios.delete(`/api/consultation-requests/${id}`);

                // حذف الطلب من القائمة
                this.consultationRequests = this.consultationRequests.filter(req => req.id !== id);

                return true;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في حذف الطلب';
                console.error('Error deleting consultation request:', error);
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async approveConsultation(id, consultantId) {
            this.loading = true;
            this.error = null;

            try {
                const response = await axios.post(`/api/consultations/${id}/approve`, {
                    consultant_id: consultantId
                });

                // تحديث الطلب في القائمة
                const index = this.consultationRequests.findIndex(req => req.id === id);
                if (index !== -1) {
                    this.consultationRequests[index] = response.data.data || response.data;
                }

                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في الموافقة على الطلب';
                console.error('Error approving consultation:', error);
                throw error;
            } finally {
                this.loading = false;
            }
        },

        async rejectConsultation(id, reason) {
            this.loading = true;
            this.error = null;

            try {
                const response = await axios.post(`/api/consultations/${id}/reject`, {
                    rejection_reason: reason
                });

                // تحديث الطلب في القائمة
                const index = this.consultationRequests.findIndex(req => req.id === id);
                if (index !== -1) {
                    this.consultationRequests[index] = response.data.data || response.data;
                }

                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'فشل في رفض الطلب';
                console.error('Error rejecting consultation:', error);
                throw error;
            } finally {
                this.loading = false;
            }
        }
    }
});

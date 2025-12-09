import { defineStore } from 'pinia';
import axios from 'axios';

export const useProductsStore = defineStore('products', {
    state: () => ({
        products: [],
        product: null,
        links: [],
        meta: {},
        loading: false,
        error: null
    }),

    getters: {
        allProducts: (state) => state.products,
        getProduct: (state) => state.product,
        getError: (state) => state.error,
        isLoading: (state) => state.loading
    },

    actions: {
        // جلب قائمة المنتجات
        async fetchProducts(params = {}) {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.get('/api/products', { params });
                this.products = response.data.data;
                this.links = response.data.links || [];
                this.meta = response.data.meta || {};
                return response;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch products';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // جلب منتج واحد
        async fetchProduct(id) {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.get(`/api/products/${id}`);
                this.product = response.data.data || response.data;
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch product';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // إضافة منتج جديد
        async createProduct(productData) {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.post('/api/products', productData);
                // إضافة المنتج للقائمة المحلية
                if (response.data.data) {
                    this.products.unshift(response.data.data);
                }
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to create product';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // تحديث منتج
        async updateProduct(id, productData) {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.put(`/api/products/${id}`, productData);
                // تحديث المنتج في القائمة المحلية
                const index = this.products.findIndex(p => p.id === id);
                if (index !== -1 && response.data.data) {
                    this.products[index] = response.data.data;
                }
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to update product';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // حذف منتج
        async deleteProduct(id) {
            this.loading = true;
            this.error = null;
            try {
                await axios.delete(`/api/products/${id}`);
                // حذف المنتج من القائمة المحلية
                this.products = this.products.filter(p => p.id !== id);
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to delete product';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // تحديث حالة المنتج (قبول/رفض)
        async updateStatus(id, status) {
            this.loading = true;
            this.error = null;
            try {
                await axios.put(`/api/products/${id}`, { status });
                // تحديث الحالة محلياً
                const index = this.products.findIndex(p => p.id === id);
                if (index !== -1) {
                    this.products[index].status = status;
                }
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to update status';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // جلب منتجات المستخدم الحالي فقط
        async fetchMyProducts() {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.get('/api/my-products');
                this.products = response.data.data;
                this.links = response.data.links || [];
                this.meta = response.data.meta || {};
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch my products';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // جلب المنتجات الموافق عليها فقط
        async fetchApprovedProducts() {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.get('/api/products/approved');
                this.products = response.data.data;
                this.links = response.data.links || [];
                this.meta = response.data.meta || {};
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch approved products';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // جلب المزادات النشطة فقط
        async fetchActiveAuctions() {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.get('/api/auctions/active');
                this.products = response.data.data;
                this.links = response.data.links || [];
                this.meta = response.data.meta || {};
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch active auctions';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // جلب إحصائيات المنتجات
        async fetchStatistics() {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.get('/api/products/statistics');
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to fetch statistics';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // قبول منتج (للأدمن)
        async approveProduct(id) {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.post(`/api/products/${id}/approve`);
                // تحديث الحالة محلياً
                const index = this.products.findIndex(p => p.id === id);
                if (index !== -1) {
                    this.products[index].status = 'approved';
                    this.products[index].admin_approval_date = new Date().toISOString();
                }
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to approve product';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // رفض منتج (للأدمن)
        async rejectProduct(id, reason) {
            this.loading = true;
            this.error = null;
            try {
                const response = await axios.post(`/api/products/${id}/reject`, { rejection_reason: reason });
                // تحديث الحالة محلياً
                const index = this.products.findIndex(p => p.id === id);
                if (index !== -1) {
                    this.products[index].status = 'rejected';
                    this.products[index].rejection_reason = reason;
                }
                return response.data;
            } catch (error) {
                this.error = error.response?.data?.message || 'Failed to reject product';
                throw error;
            } finally {
                this.loading = false;
            }
        },

        // مسح الأخطاء
        clearError() {
            this.error = null;
        },

        // مسح المنتج الحالي
        clearProduct() {
            this.product = null;
        }
    }
});

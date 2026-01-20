
import { defineStore } from 'pinia';
import axios from 'axios';

export const useAuthStore = defineStore('auth', {
  state: () => ({
    user: null,
    token: localStorage.getItem('token') || null,
    isAuthenticated: false,
    userRole: null,
    isInitialized: false,
    loading: false,
    error: null
  }),
  getters: {
    getUser: (state) => state.user,
    getToken: (state) => state.token,
    getIsAuthenticated: (state) => state.isAuthenticated,
    getUserRole: (state) => state.userRole,
    getIsInitialized: (state) => state.isInitialized,
    isAdmin: (state) => state.user?.role === 'admin',
    isFarmer: (state) => state.user?.role === 'farmer',
    isConsultant: (state) => state.user?.role === 'consultant',
    hasRole: (state) => (role) => state.user?.role === role,
  },

  actions: {
    // تهيئة Store
    async initialize() {
      try {
        const token = localStorage.getItem('token');
        if (token) {
          this.token = token;
          axios.defaults.headers.common['Authorization'] = `Bearer ${token}`;
          await this.fetchUser();
        } else {
          this.isInitialized = true;
        }
      } catch (error) {
        console.error('Error initializing auth store:', error);
        this.logout();
        this.isInitialized = true;
      }
    },
    async fetchUserProfile() {
      try {
        const response = await axios.get('/api/user/profile', {
          headers: {
            Authorization: `Bearer ${this.token}`
          }
        })
        return response.data
      } catch (error) {
        throw error
      }
    },

    async updateUserProfile(userData) {
      try {
        const response = await axios.put('/api/user/profile', userData, {
          headers: {
            Authorization: `Bearer ${this.token}`
          }
        })
        return response.data
      } catch (error) {
        throw error
      }
    },
    // تسجيل الدخول
    async login(credentials) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/login', credentials);

        if (response.data.success && response.data.data) {
          this.token = response.data.data.token;
          this.user = response.data.data.user;
          this.userRole = response.data.data.user.role;
          this.isAuthenticated = true;
          this.isInitialized = true;

          // حفظ التوكن
          localStorage.setItem('token', this.token);
          axios.defaults.headers.common['Authorization'] = `Bearer ${this.token}`;

          return response.data;
        } else {
          throw new Error('Invalid response format');
        }
      } catch (error) {
        this.error = error.response?.data?.message || error.message || 'خطأ في تسجيل الدخول';
        console.error('Login error:', error);
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // التسجيل
    async register(userData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/register', userData);

        if (response.data.success && response.data.data) {
          this.token = response.data.data.token;
          this.user = response.data.data.user;
          this.userRole = response.data.data.user.role;
          this.isAuthenticated = true;
          this.isInitialized = true;

          localStorage.setItem('token', this.token);
          axios.defaults.headers.common['Authorization'] = `Bearer ${this.token}`;

          return response.data;
        } else {
          throw new Error('Invalid response format');
        }
      } catch (error) {
        this.error = error.response?.data?.message || error.message || 'خطأ في التسجيل';
        console.error('Register error:', error);
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // جلب بيانات المستخدم
    async fetchUser() {
      if (!this.token) {
        this.isInitialized = true;
        return;
      }

      this.loading = true;
      this.error = null;

      try {
        axios.defaults.headers.common['Authorization'] = `Bearer ${this.token}`;
        const response = await axios.get('/api/user');

        if (response.data.success && response.data.user) {
          this.user = response.data.user;
          this.userRole = response.data.user.role;
          this.isAuthenticated = true;
          this.isInitialized = true;
          return response.data.user;
        } else {
          throw new Error('Invalid response format');
        }
      } catch (error) {
        console.error('Fetch user error:', error);
        this.logout();
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // نسيان كلمة المرور
    async forgotPassword(email) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/forgot-password', { email });
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || error.message || 'فشل في إرسال رابط إعادة التعيين';
        console.error('Forgot password error:', error);
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // إعادة تعيين كلمة المرور
    async resetPassword(resetData) {
      this.loading = true;
      this.error = null;

      try {
        const response = await axios.post('/api/reset-password', resetData);
        return response.data;
      } catch (error) {
        this.error = error.response?.data?.message || error.message || 'فشل في إعادة تعيين كلمة المرور';
        console.error('Reset password error:', error);
        throw error;
      } finally {
        this.loading = false;
      }
    },

    // تسجيل الخروج
    async logout() {
      try {
        if (this.token) {
          await axios.post('/api/logout');
        }
      } catch (error) {
        console.error('Logout error:', error);
      } finally {
        this.user = null;
        this.token = null;
        this.isAuthenticated = false;
        this.userRole = null;
        this.isInitialized = true;
        this.error = null;

        localStorage.removeItem('token');
        delete axios.defaults.headers.common['Authorization'];

        // التوجيه لصفحة تسجيل الدخول
        if (window.location.pathname !== '/login') {
          window.location.href = '/login';
        }
      }
    },

    // مسح الأخطاء
    clearError() {
      this.error = null;
    },

    // تعيين بيانات المستخدم محلياً
    setUser(userData) {
      this.user = userData;
      this.userRole = userData.role;
      this.isAuthenticated = true;
      this.isInitialized = true;
    },
  }
});

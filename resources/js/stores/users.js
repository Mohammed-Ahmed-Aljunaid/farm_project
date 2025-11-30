// في ملف users.js
/*import { defineStore } from 'pinia';
import { ref } from 'vue';
import axios from 'axios';

// إعداد CSRF token
const token = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content');
if (token) {
  axios.defaults.headers.common['X-CSRF-TOKEN'] = token;
}

// إعداد Axios الافتراضي
axios.defaults.headers.common['Accept'] = 'application/json';
axios.defaults.headers.common['Content-Type'] = 'application/json';

export const useUsersStore = defineStore('users', () => {
  // الحالة
  const users = ref([]);
  const loading = ref(false);
  const error = ref(null);
  const totalUsers = ref(0);
  const currentPage = ref(1);
  const totalPages = ref(1);

  // إحصائيات المستخدمين
  const stats = ref({
    total: 0,
    admins: 0,
    farmers: 0,
    consultants: 0,
    users: 0,
    active: 0,
    inactive: 0
  });
  const fetchUserById = async (id) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await axios.get(`/api/users/${id}`);
      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'فشل في جلب بيانات المستخدم';
      throw err;
    } finally {
      loading.value = false;
    }
  };
  // جلب قائمة المستخدمين
  const fetchUsers = async (params = {}) => {
    try {
      loading.value = true;
      error.value = null;

      const response = await axios.get('/api/users', { params });

      users.value = response.data.data || response.data;
      totalUsers.value = response.data.total || users.value.length;
      currentPage.value = response.data.current_page || 1;
      totalPages.value = response.data.last_page || 1;

      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء جلب المستخدمين';
      console.error('Error fetching users:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // جلب مستخدم واحد
  const fetchUser = async (id) => {
    try {
      loading.value = true;
      error.value = null;

      const response = await axios.get(`/api/users/${id}`);
      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء جلب المستخدم';
      console.error('Error fetching user:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };


  // إنشاء مستخدم جديد - مع التعديلات
  const createUser = async (userData) => {
    try {
      loading.value = true;
      error.value = null;

      // طباعة البيانات للتصحيح
      console.log('Creating user with data:', userData);

      const response = await axios.post('/api/users', userData, {
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      // إضافة المستخدم للقائمة
      users.value.unshift(response.data);
      totalUsers.value++;

      return response.data;
    } catch (err) {
      // طباعة تفاصيل الخطأ للتصحيح
      console.error('Error creating user:', err);
      console.error('Error response:', err.response);

      error.value = err.response?.data?.message || 'حدث خطأ أثناء إنشاء المستخدم';
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // تحديث مستخدم - مع التعديلات
  const updateUser = async (id, userData) => {
    try {
      loading.value = true;
      error.value = null;

      const response = await axios.put(`/api/users/${id}`, userData, {
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      // تحديث المستخدم في القائمة
      const index = users.value.findIndex(user => user.id === id);
      if (index !== -1) {
        users.value[index] = { ...users.value[index], ...response.data };
      }

      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء تحديث المستخدم';
      console.error('Error updating user:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // حذف مستخدم - مع التعديلات
  const deleteUser = async (id) => {
    try {
      loading.value = true;
      error.value = null;

      await axios.delete(`/api/users/${id}`, {
        headers: {
          'Accept': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      // إزالة المستخدم من القائمة
      users.value = users.value.filter(user => user.id !== id);
      totalUsers.value--;

      return true;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء حذف المستخدم';
      console.error('Error deleting user:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // تبديل حالة المستخدم (نشط/غير نشط) - مع التعديلات
  const toggleUserStatus = async (id) => {
    try {
      loading.value = true;
      error.value = null;

      const response = await axios.post(`/api/users/${id}/toggle-status`, {}, {
        headers: {
          'Accept': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      // تحديث حالة المستخدم في القائمة
      const index = users.value.findIndex(user => user.id === id);
      if (index !== -1) {
        users.value[index].is_active = !users.value[index].is_active;
      }

      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء تحديث حالة المستخدم';
      console.error('Error toggling user status:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // جلب إحصائيات المستخدمين - مع التعديلات
  const fetchUserStats = async () => {
    try {
      const response = await axios.get('/api/users/stats', {
        headers: {
          'Accept': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });
      stats.value = response.data;
      return response.data;
    } catch (err) {
      console.error('Error fetching user stats:', err);
      throw err;
    }
  };

  // البحث في المستخدمين
  const searchUsers = async (query, filters = {}) => {
    return await fetchUsers({
      search: query,
      ...filters
    });
  };

  // تصفية المستخدمين حسب الدور
  const filterUsersByRole = async (role) => {
    return await fetchUsers({ role });
  };

  // تصفية المستخدمين حسب الحالة
  const filterUsersByStatus = async (status) => {
    return await fetchUsers({ status });
  };

  // إعادة تعيين الحالة
  const resetState = () => {
    users.value = [];
    loading.value = false;
    error.value = null;
    totalUsers.value = 0;
    currentPage.value = 1;
    totalPages.value = 1;
    stats.value = {
      total: 0,
      admins: 0,
      farmers: 0,
      consultants: 0,
      users: 0,
      active: 0,
      inactive: 0
    };
  };

  // إرجاع جميع الدوال والمتغيرات
  return {
    // الحالة
    users,
    loading,
    error,
    totalUsers,
    currentPage,
    totalPages,
    stats,

    // الدوال
    fetchUsers,
    fetchUser,
    fetchUserById,
    createUser,
    updateUser,
    deleteUser,
    toggleUserStatus,
    fetchUserStats,
    searchUsers,
    filterUsersByRole,
    filterUsersByStatus,
    resetState
  };
});
*/
import { defineStore } from 'pinia';
import { ref } from 'vue';
import axios from 'axios';

// إعداد CSRF token
const token = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content');
if (token) {
  axios.defaults.headers.common['X-CSRF-TOKEN'] = token;
}

// إعداد Axios الافتراضي
axios.defaults.headers.common['Accept'] = 'application/json';
axios.defaults.headers.common['Content-Type'] = 'application/json';

export const useUsersStore = defineStore('users', () => {
  // الحالة
  const users = ref([]);
  const loading = ref(false);
  const error = ref(null);
  const totalUsers = ref(0);
  const currentPage = ref(1);
  const totalPages = ref(1);

  // إحصائيات المستخدمين
  const stats = ref({
    total: 0,
    admins: 0,
    farmers: 0,
    consultants: 0,
    users: 0,
    active: 0,
    inactive: 0
  });

  // جلب قائمة المستخدمين
  const fetchUsers = async (params = {}) => {
    try {
      loading.value = true;
      error.value = null;

      const response = await axios.get('/api/users', { params });

      users.value = response.data.data || response.data;
      totalUsers.value = response.data.total || users.value.length;
      currentPage.value = response.data.current_page || 1;
      totalPages.value = response.data.last_page || 1;

      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء جلب المستخدمين';
      console.error('Error fetching users:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // جلب مستخدم واحد - دالة موحدة
  const fetchUser = async (id) => {
    try {
      loading.value = true;
      error.value = null;

      const response = await axios.get(`/api/users/${id}`, {
        headers: {
          'Accept': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء جلب المستخدم';
      console.error('Error fetching user:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // إنشاء مستخدم جديد - مع التعديلات
  const createUser = async (userData) => {
    try {
      loading.value = true;
      error.value = null;

      // طباعة البيانات للتصحيح
      console.log('Creating user with data:', userData);

      const response = await axios.post('/api/users', userData, {
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      // إضافة المستخدم للقائمة
      users.value.unshift(response.data);
      totalUsers.value++;

      return response.data;
    } catch (err) {
      // طباعة تفاصيل الخطأ للتصحيح
      console.error('Error creating user:', err);
      console.error('Error response:', err.response);

      error.value = err.response?.data?.message || 'حدث خطأ أثناء إنشاء المستخدم';
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // تحديث مستخدم - مع التعديلات
  const updateUser = async (id, userData) => {
    try {
      loading.value = true;
      error.value = null;

      const response = await axios.put(`/api/users/${id}`, userData, {
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      // تحديث المستخدم في القائمة
      const index = users.value.findIndex(user => user.id === id);
      if (index !== -1) {
        users.value[index] = { ...users.value[index], ...response.data };
      }

      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء تحديث المستخدم';
      console.error('Error updating user:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // حذف مستخدم - مع التعديلات
  const deleteUser = async (id) => {
    try {
      loading.value = true;
      error.value = null;

      await axios.delete(`/api/users/${id}`, {
        headers: {
          'Accept': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      // إزالة المستخدم من القائمة
      users.value = users.value.filter(user => user.id !== id);
      totalUsers.value--;

      return true;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء حذف المستخدم';
      console.error('Error deleting user:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // تبديل حالة المستخدم (نشط/غير نشط) - مع التعديلات
  const toggleUserStatus = async (id) => {
    try {
      loading.value = true;
      error.value = null;

      const response = await axios.post(`/api/users/${id}/toggle-status`, {}, {
        headers: {
          'Accept': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });

      // تحديث حالة المستخدم في القائمة
      const index = users.value.findIndex(user => user.id === id);
      if (index !== -1) {
        users.value[index].is_active = !users.value[index].is_active;
      }

      return response.data;
    } catch (err) {
      error.value = err.response?.data?.message || 'حدث خطأ أثناء تحديث حالة المستخدم';
      console.error('Error toggling user status:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  // جلب إحصائيات المستخدمين - مع التعديلات
  const fetchUserStats = async () => {
    try {
      const response = await axios.get('/api/users/stats', {
        headers: {
          'Accept': 'application/json',
          'X-CSRF-TOKEN': token // إضافة رمز CSRF
        }
      });
      stats.value = response.data;
      return response.data;
    } catch (err) {
      console.error('Error fetching user stats:', err);
      throw err;
    }
  };

  // البحث في المستخدمين
  const searchUsers = async (query, filters = {}) => {
    return await fetchUsers({
      search: query,
      ...filters
    });
  };

  // تصفية المستخدمين حسب الدور
  const filterUsersByRole = async (role) => {
    return await fetchUsers({ role });
  };

  // تصفية المستخدمين حسب الحالة
  const filterUsersByStatus = async (status) => {
    return await fetchUsers({ status });
  };

  // إعادة تعيين الحالة
  const resetState = () => {
    users.value = [];
    loading.value = false;
    error.value = null;
    totalUsers.value = 0;
    currentPage.value = 1;
    totalPages.value = 1;
    stats.value = {
      total: 0,
      admins: 0,
      farmers: 0,
      consultants: 0,
      users: 0,
      active: 0,
      inactive: 0
    };
  };

  // إرجاع جميع الدوال والمتغيرات
  return {
    // الحالة
    users,
    loading,
    error,
    totalUsers,
    currentPage,
    totalPages,
    stats,

    // الدوال
    fetchUsers,
    fetchUser, // استخدم هذه الدالة لجلب مستخدم واحد
    createUser,
    updateUser,
    deleteUser,
    toggleUserStatus,
    fetchUserStats,
    searchUsers,
    filterUsersByRole,
    filterUsersByStatus,
    resetState
  };
});

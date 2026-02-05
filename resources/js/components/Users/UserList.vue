<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-seedling agricultural-icon"></i>
            <h3 class="card-title">قائمة المستخدمين</h3>
          </div>
          <button class="agricultural-btn primary-btn" @click="showCreateForm">
            <i class="fas fa-plus"></i> إضافة مستخدم
          </button>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <div class="filters-container">
          <div class="search-section">
            <div class="search-box">
              <input
                type="text"
                class="search-input"
                v-model="searchQuery"
                @keyup.enter="searchUsers"
                placeholder="بحث عن مستخدم..."
              >
              <button class="search-btn" @click="searchUsers">
                <i class="fas fa-search"></i>
              </button>
            </div>
          </div>

          <div class="filter-section">
            <div class="filter-group">
              <label class="filter-label">الدور</label>
              <select class="filter-select" v-model="roleFilter" @change="filterUsers">
                <option value="">جميع الأدوار</option>
                <option value="admin">مدير النظام</option>
                <option value="consultant">استشاري</option>
                <option value="farmer">مزارع</option>
                <option value="buyer">مشتري</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">الحالة</label>
              <select class="filter-select" v-model="statusFilter" @change="filterUsers">
                <option value="">جميع الحالات</option>
                <option value="1">نشط</option>
                <option value="0">غير نشط</option>
              </select>
            </div>
          </div>
        </div>

        <div v-if="loading" class="loading-container">
          <div class="spinner">
            <div class="spinner-circle"></div>
          </div>
          <p class="loading-text">جاري تحميل البيانات...</p>
        </div>

        <div v-else-if="error" class="error-container">
          <i class="fas fa-exclamation-triangle error-icon"></i>
          <p class="error-text">{{ error }}</p>
        </div>

        <div v-else class="table-container">
          <table class="agricultural-table">
            <thead>
              <tr>
                <th>#</th>
                <th>المستخدم</th>
                <th>معلومات الاتصال</th>
                <th>الدور</th>
                <th>الحالة</th>
                <th>العمليات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(user, index) in users" :key="user.id">
                <td class="index-cell">{{ ((pagination?.current_page || 1) - 1) * (pagination?.per_page || 15) + index + 1 }}</td>
                <td class="user-cell">
                  <div class="user-info">
                    <div class="user-avatar">
                      <i class="fas fa-user"></i>
                    </div>
                    <div class="user-details">
                      <div class="user-name">{{ user.name }}</div>
                      <div class="user-meta">{{ user.city }}</div>
                    </div>
                  </div>
                </td>
                <td class="contact-cell">
                  <div class="contact-info">
                    <div class="contact-item">
                      <i class="fas fa-envelope"></i>
                      <span>{{ user.email }}</span>
                    </div>
                    <div class="contact-item">
                      <i class="fas fa-phone"></i>
                      <span>{{ user.phone }}</span>
                    </div>
                  </div>
                </td>
                <td class="role-cell">
                  <div class="role-container">
                    <span class="role-badge" :class="getRoleClass(user.role)">
                      {{ getRoleLabel(user.role) }}
                    </span>
                  </div>
                </td>
                <td class="status-cell">
                  <div class="status-indicator">
                    <div class="status-dot" :class="{ active: user.is_active }"></div>
                    <span class="status-text">{{ user.is_active ? 'نشط' : 'غير نشط' }}</span>
                  </div>
                </td>
                <td class="actions-cell">
                  <div class="actions-menu">
                    <button class="action-btn view-btn" @click="showUser(user)" title="عرض التفاصيل">
                      <i class="fas fa-eye"></i>
                    </button>
                    <button class="action-btn edit-btn" @click="editUser(user)" title="تعديل">
                      <i class="fas fa-edit"></i>
                    </button>
                    <button
                      class="action-btn toggle-btn"
                      :class="{ active: user.is_active }"
                      @click="toggleUserStatus(user)"
                      :title="user.is_active ? 'تعطيل الحساب' : 'تفعيل الحساب'"
                    >
                      <i :class="user.is_active ? 'fas fa-user-slash' : 'fas fa-user-check'"></i>
                    </button>
                    <button class="action-btn delete-btn" @click="deleteUser(user)" title="حذف">
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>

          <!-- Pagination -->
          <div v-if="pagination && pagination.last_page > 1" class="pagination-container">
            <div class="pagination">
              <button
                class="pagination-btn"
                @click="changePage(pagination.current_page - 1)"
                :disabled="pagination.current_page === 1"
              >
                <i class="fas fa-chevron-right"></i>
              </button>

              <button
                v-for="page in getVisiblePages()"
                :key="page"
                class="pagination-btn"
                :class="{ active: page === pagination.current_page }"
                @click="changePage(page)"
              >
                {{ page }}
              </button>

              <button
                class="pagination-btn"
                @click="changePage(pagination.current_page + 1)"
                :disabled="pagination.current_page === pagination.last_page"
              >
                <i class="fas fa-chevron-left"></i>
              </button>
            </div>
            <div class="pagination-info">
              عرض {{ ((pagination.current_page - 1) * pagination.per_page) + 1 }} - 
              {{ Math.min(pagination.current_page * pagination.per_page, pagination.total) }} 
              من {{ pagination.total }} مستخدم
            </div>
          </div>
        </div>
      </div>
    </div>
  </template>

  <script>
  import { useUsersStore } from '@/stores/users';
  import { ref, onMounted } from 'vue';
  import { useRouter } from 'vue-router';

  export default {
    name: 'UserList',
    setup() {
      const usersStore = useUsersStore();
      const router = useRouter();
      const users = ref([]);
      const pagination = ref(null);
      const loading = ref(false);
      const error = ref(null);
      const searchQuery = ref('');
      const roleFilter = ref('');
      const statusFilter = ref('');
      const currentPage = ref(1);

      const fetchUsers = async () => {
        loading.value = true;
        error.value = null;

        try {
          const params = {
            page: currentPage.value
          };
          if (searchQuery.value) params.search = searchQuery.value;
          if (roleFilter.value) params.role = roleFilter.value;
          if (statusFilter.value !== '') params.is_active = statusFilter.value;

          const response = await usersStore.fetchUsers(params);
          users.value = response.data;
          pagination.value = {
            current_page: response.current_page || 1,
            last_page: response.last_page || 1,
            per_page: response.per_page || 15,
            total: response.total || users.value.length
          };
        } catch (err) {
          error.value = usersStore.getError;
        } finally {
          loading.value = false;
        }
      };

      const searchUsers = () => {
        fetchUsers();
      };

      const filterUsers = () => {
        fetchUsers();
      };

      const showCreateForm = () => {
        router.push({ name: 'users.create' });
      };

      const editUser = (user) => {
        router.push({ name: 'users.edit', params: { id: user.id } });
      };

      const showUser = (user) => {
        router.push({ name: 'users.show', params: { id: user.id } });
      };

      const toggleUserStatus = async (user) => {
        try {
          await usersStore.toggleUserStatus(user.id);
          fetchUsers();
        } catch (err) {
          error.value = usersStore.getError;
        }
      };

      const deleteUser = async (user) => {
        if (confirm('هل أنت متأكد من حذف هذا المستخدم؟')) {
          try {
            await usersStore.deleteUser(user.id);
            fetchUsers();
          } catch (err) {
            error.value = usersStore.getError;
          }
        }
      };

      const changePage = (page) => {
        if (page >= 1 && page <= (pagination.value?.last_page || 1)) {
          currentPage.value = page;
          fetchUsers();
        }
      };

      const getVisiblePages = () => {
        if (!pagination.value) return [];
        
        const current = pagination.value.current_page;
        const total = pagination.value.last_page;
        const pages = [];
        
        const start = Math.max(1, current - 2);
        const end = Math.min(total, current + 2);
        
        for (let i = start; i <= end; i++) {
          pages.push(i);
        }
        
        return pages;
      };

      // Helper methods for role display
      const getRoleClass = (role) => {
        const roleClasses = {
          'admin': 'admin-role',
          'consultant': 'consultant-role',
          'farmer': 'farmer-role',
          'buyer': 'buyer-role'
        };
        return roleClasses[role] || 'buyer-role';
      };

      const getRoleLabel = (role) => {
        const roleLabels = {
          'admin': 'مدير النظام',
          'consultant': 'استشاري',
          'farmer': 'مزارع',
          'buyer': 'مشتري'
        };
        return roleLabels[role] || 'مشتري';
      };

      onMounted(() => {
        fetchUsers();
      });

      return {
        users,
        pagination,
        loading,
        error,
        searchQuery,
        roleFilter,
        statusFilter,
        searchUsers,
        filterUsers,
        showCreateForm,
        showUser,
        editUser,
        toggleUserStatus,
        deleteUser,
        changePage,
        getVisiblePages,
        getRoleClass,
        getRoleLabel
      };
    },
  };
  </script>

  <style scoped>
  /* تصميم زراعي احترافي */
  .agricultural-card {
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
    overflow: hidden;
    background: #ffffff;
    border: 1px solid #e8f5e9;
  }

  .agricultural-header {
    background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
    padding: 0;
  }

  .header-content {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 25px;
  }

  .title-section {
    display: flex;
    align-items: center;
    gap: 15px;
  }

  .agricultural-icon {
    font-size: 28px;
    color: #c8e6c9;
  }

  .card-title {
    color: white;
    font-weight: 700;
    font-size: 1.5rem;
    margin: 0;
  }

  .agricultural-body {
    padding: 25px;
  }

  /* أزرار زراعية */
  .agricultural-btn {
    border-radius: 8px;
    padding: 10px 20px;
    font-weight: 600;
    border: none;
    transition: all 0.3s ease;
    cursor: pointer;
    display: inline-flex;
    align-items: center;
    gap: 8px;
  }

  .primary-btn {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    color: white;
    box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
  }

  .primary-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(76, 175, 80, 0.4);
  }

  .secondary-btn {
    background: #f5f5f5;
    color: #616161;
  }

  .secondary-btn:hover {
    background: #eeeeee;
  }

  /* فلترات البحث */
  .filters-container {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    margin-bottom: 25px;
    gap: 20px;
  }

  .search-section {
    flex: 1;
  }

  .search-box {
    position: relative;
    display: flex;
    align-items: center;
  }

  .search-input {
    width: 100%;
    padding: 12px 45px 12px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 10px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
  }

  .search-input:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
  }

  .search-btn {
    position: absolute;
    right: 10px;
    background: #4caf50;
    color: white;
    border: none;
    border-radius: 6px;
    width: 32px;
    height: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
  }

  .search-btn:hover {
    background: #388e3c;
  }

  .filter-section {
    display: flex;
    gap: 15px;
  }

  .filter-group {
    display: flex;
    flex-direction: column;
    gap: 5px;
  }

  .filter-label {
    font-size: 0.85rem;
    color: #616161;
    font-weight: 500;
  }

  .filter-select {
    padding: 10px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    background: white;
    font-size: 0.9rem;
    min-width: 150px;
    transition: all 0.3s ease;
  }

  .filter-select:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
  }

  /* تحميل وخطأ */
  .loading-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
  }

  .spinner {
    width: 50px;
    height: 50px;
    position: relative;
  }

  .spinner-circle {
    width: 100%;
    height: 100%;
    border: 4px solid #e0e0e0;
    border-top: 4px solid #4caf50;
    border-radius: 50%;
    animation: spin 1s linear infinite;
  }

  @keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
  }

  .loading-text {
    margin-top: 15px;
    color: #616161;
    font-weight: 500;
  }

  .error-container {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 30px;
    background: #ffebee;
    border-radius: 10px;
    gap: 15px;
  }

  .error-icon {
    font-size: 24px;
    color: #f44336;
  }

  .error-text {
    color: #d32f2f;
    font-weight: 500;
  }

  /* جدول زراعي */
  .table-container {
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  }

  .agricultural-table {
    width: 100%;
    border-collapse: collapse;
  }

  .agricultural-table thead th {
    background: linear-gradient(135deg, #388e3c 0%, #4caf50 100%);
    color: white;
    padding: 16px 20px;
    text-align: right;
    font-weight: 600;
    font-size: 0.95rem;
    border: none;
  }

  .agricultural-table tbody tr {
    border-bottom: 1px solid #f0f0f0;
    transition: all 0.3s ease;
  }

  .agricultural-table tbody tr:hover {
    background-color: #f9fbe7;
  }

  .agricultural-table tbody td {
    padding: 16px 20px;
    vertical-align: middle;
  }

  .index-cell {
    font-weight: 600;
    color: #616161;
    width: 50px;
  }

  /* خلية المستخدم */
  .user-cell {
    width: 220px;
  }

  .user-info {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .user-avatar {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: linear-gradient(135deg, #81c784 0%, #aed581 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 18px;
  }

  .user-details {
    display: flex;
    flex-direction: column;
  }

  .user-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .user-meta {
    font-size: 0.8rem;
    color: #757575;
  }

  /* خلية الاتصال */
  .contact-cell {
    width: 280px;
  }

  .contact-info {
    display: flex;
    flex-direction: column;
    gap: 6px;
  }

  .contact-item {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 0.9rem;
    color: #424242;
  }

  .contact-item i {
    color: #4caf50;
    width: 16px;
  }

  /* خلية الدور */
  .role-cell {
    width: 150px;
  }

  .role-container {
    display: flex;
    justify-content: center;
  }

  .role-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 600;
    text-align: center;
    min-width: 100px;
  }

  .admin-role {
    background: linear-gradient(135deg, #d32f2f 0%, #f44336 100%);
    color: white;
  }

  .consultant-role {
    background: linear-gradient(135deg, #1976d2 0%, #2196f3 100%);
    color: white;
  }

  .farmer-role {
    background: linear-gradient(135deg, #f57c00 0%, #ff9800 100%);
    color: white;
  }

  .user-role {
    background: linear-gradient(135deg, #7b1fa2 0%, #9c27b0 100%);
    color: white;
  }

  .buyer-role {
    background: linear-gradient(135deg, #00acc1 0%, #26da77 100%);
    color: white;
  }

  /* خلية الحالة */
  .status-cell {
    width: 120px;
  }

  .status-indicator {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .status-dot {
    width: 10px;
    height: 10px;
    border-radius: 50%;
    background: #e0e0e0;
  }

  .status-dot.active {
    background: #4caf50;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.3);
  }

  .status-text {
    font-size: 0.9rem;
    color: #616161;
  }

  /* خلية العمليات */
  .actions-cell {
    width: 200px;
  }

  .actions-menu {
    display: flex;
    gap: 8px;
    justify-content: center;
  }

  .action-btn {
    width: 36px;
    height: 36px;
    border-radius: 8px;
    border: none;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    font-size: 14px;
  }

  .action-btn::after {
    content: attr(title);
    position: absolute;
    bottom: -30px;
    left: 50%;
    transform: translateX(-50%);
    background: #333;
    color: white;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 0.75rem;
    white-space: nowrap;
    opacity: 0;
    pointer-events: none;
    transition: opacity 0.3s ease;
  }

  .action-btn:hover::after {
    opacity: 1;
  }

  .view-btn {
    background: #e3f2fd;
    color: #1565c0;
  }

  .view-btn:hover {
    background: #bbdefb;
    transform: translateY(-2px);
  }

  .edit-btn {
    background: #fff8e1;
    color: #ff8f00;
  }

  .edit-btn:hover {
    background: #ffecb3;
    transform: scale(1.05);
  }
  
  /* Pagination */
  .pagination-container {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px;
    background: #f9fbe7;
    border-top: 2px solid #e8f5e9;
  }

  .pagination {
    display: flex;
    gap: 8px;
  }

  .pagination-btn {
    padding: 8px 12px;
    border: 2px solid #e0e0e0;
    background: white;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    font-weight: 600;
    color: #424242;
    min-width: 40px;
  }

  .pagination-btn:hover:not(:disabled) {
    border-color: #4caf50;
    background: #f1f8e9;
    transform: translateY(-2px);
  }

  .pagination-btn.active {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    color: white;
    border-color: #4caf50;
  }

  .pagination-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
  }

  .pagination-info {
    color: #616161;
    font-size: 0.9rem;
    font-weight: 500;
  }

  .toggle-btn {
    background: #e0e0e0;
    color: #616161;
  }

  .toggle-btn.active {
    background: #ffebee;
    color: #d32f2f;
  }

  .toggle-btn:hover {
    transform: translateY(-2px);
  }

  .delete-btn {
    background: #ffebee;
    color: #d32f2f;
  }

  .delete-btn:hover {
    background: #ffcdd2;
    transform: translateY(-2px);
  }

  /* تأثيرات حركية */
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .agricultural-card {
    animation: fadeIn 0.6s ease-out;
  }

  .agricultural-table tbody tr {
    animation: fadeIn 0.5s ease-out;
  }

  /* تصميم متجاوب محسّن */
  @media (max-width: 992px) {
    .table-container {
      overflow-x: auto;
      -webkit-overflow-scrolling: touch;
    }
    
    .header-content {
      flex-direction: column;
      gap: 15px;
      align-items: stretch;
    }
    
    .agricultural-btn {
      width: 100%;
      justify-content: center;
    }
  }

  @media (max-width: 768px) {
    .filters-container {
      flex-direction: column;
      align-items: stretch;
    }

    .filter-section {
      flex-direction: column;
    }
    
    .filter-select {
      width: 100%;
    }

    /* إخفاء بعض الأعمدة على الشاشات الصغيرة */
    .agricultural-table .index-cell {
      display: none;
    }
    
    .agricultural-table thead th,
    .agricultural-table tbody td {
      padding: 10px 8px;
      font-size: 0.85rem;
    }

    .actions-menu {
      flex-wrap: wrap;
      gap: 6px;
    }
  }

  @media (max-width: 576px) {
    .agricultural-header {
      padding: 0;
    }

    .header-content {
      padding: 15px;
    }

    .card-title {
      font-size: 1.2rem;
    }

    .pagination-container {
      flex-direction: column;
      gap: 15px;
    }
    
    .pagination {
      justify-content: center;
      flex-wrap: wrap;
    }
    
    .action-btn {
      width: 30px;
      height: 30px;
      font-size: 11px;
    }

    .action-btn::after {
      display: none;
    }
    
    .role-badge {
      min-width: 70px;
      padding: 4px 8px;
      font-size: 0.7rem;
    }

    /* إخفاء عمود معلومات الاتصال على الهواتف الصغيرة */
    .agricultural-table .contact-cell {
      display: none;
    }
  }
  </style>

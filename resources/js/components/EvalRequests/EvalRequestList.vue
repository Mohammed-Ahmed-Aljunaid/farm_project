<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-clipboard-check agricultural-icon"></i>
            <h3 class="card-title">قائمة طلبات التقييم</h3>
          </div>
          <button class="agricultural-btn primary-btn" @click="showCreateForm">
            <i class="fas fa-plus"></i> إضافة طلب تقييم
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
                @keyup.enter="searchEvalRequests"
                placeholder="بحث عن طلب تقييم..."
              >
              <button class="search-btn" @click="searchEvalRequests">
                <i class="fas fa-search"></i>
              </button>
            </div>
          </div>

          <div class="filter-section">
            <div class="filter-group">
              <label class="filter-label">المزارع</label>
              <select class="filter-select" v-model="farmerFilter" @change="filterEvalRequests">
                <option value="">جميع المزارعين</option>
                <option v-for="farmer in farmers" :key="farmer.id" :value="farmer.id">{{ farmer.name }}</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">الحالة</label>
              <select class="filter-select" v-model="statusFilter" @change="filterEvalRequests">
                <option value="">جميع الحالات</option>
                <option value="pending">معلق</option>
                <option value="in_progress">قيد المعالجة</option>
                <option value="completed">مكتمل</option>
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
                <th>المزارع</th>
                <th>المزرعة</th>
                <th>نوع الطلب</th>
                <th>التاريخ</th>
                <th>الحالة</th>
                <th>العمليات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(request, index) in evalRequests" :key="request.id">
                <td class="index-cell">{{ index + 1 }}</td>
                <td class="user-cell">
                  <div class="user-info">
                    <div class="user-avatar">
                      <i class="fas fa-user-tie"></i>
                    </div>
                    <div class="user-details">
                      <div class="user-name">{{ request.farmer.name }}</div>
                      <div class="user-meta">{{ request.farmer.city }}</div>
                    </div>
                  </div>
                </td>
                <td class="contact-cell">
                  <div class="contact-info">
                    <div class="contact-item">
                      <i class="fas fa-leaf"></i>
                      <span>{{ request.farm.crop }}</span>
                    </div>
                    <div class="contact-item">
                      <i class="fas fa-map-marker-alt"></i>
                      <span>{{ request.farm.location }}</span>
                    </div>
                  </div>
                </td>
                <td class="type-cell">
                  <div class="type-container">
                    <span class="type-badge">{{ request.request_type }}</span>
                  </div>
                </td>
                <td class="date-cell">
                  <div class="date-info">
                    <i class="fas fa-calendar-alt date-icon"></i>
                    <span class="date-text">{{ request.formatted_date }}</span>
                  </div>
                </td>
                <td class="status-cell">
                  <div class="status-indicator">
                    <div class="status-dot" :class="getStatusClass(request.status)"></div>
                    <span class="status-text">{{ request.status_label }}</span>
                  </div>
                </td>
                <td class="actions-cell">
                  <div class="actions-menu">
                    <button class="action-btn view-btn" @click="showEvalRequest(request)" title="عرض التفاصيل">
                      <i class="fas fa-eye"></i>
                    </button>
                    <button class="action-btn edit-btn" @click="editEvalRequest(request)" title="تعديل">
                      <i class="fas fa-edit"></i>
                    </button>
                    <button
                      class="action-btn status-btn pending-btn"
                      :class="{ active: request.status === 'pending' }"
                      @click="updateStatus(request, 'pending')"
                      :disabled="request.status === 'pending'"
                      title="تعليق"
                    >
                      <i class="fas fa-clock"></i>
                    </button>
                    <button
                      class="action-btn status-btn progress-btn"
                      :class="{ active: request.status === 'in_progress' }"
                      @click="updateStatus(request, 'in_progress')"
                      :disabled="request.status === 'in_progress'"
                      title="قيد المعالجة"
                    >
                      <i class="fas fa-cog"></i>
                    </button>
                    <button
                      class="action-btn status-btn complete-btn"
                      :class="{ active: request.status === 'completed' }"
                      @click="updateStatus(request, 'completed')"
                      :disabled="request.status === 'completed'"
                      title="إكمال"
                    >
                      <i class="fas fa-check"></i>
                    </button>
                    <button class="action-btn delete-btn" @click="deleteEvalRequest(request)" title="حذف">
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Eval Request Form Modal -->
      <div class="modal fade agricultural-modal" id="evalRequestModal" tabindex="-1" role="dialog" aria-labelledby="evalRequestModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
          <div class="modal-content">
            <div class="modal-header agricultural-modal-header">
              <div class="modal-title-container">
                <i class="fas fa-clipboard-list modal-icon"></i>
                <h5 class="modal-title" id="evalRequestModalLabel">
                  {{ isEditing ? 'تعديل طلب تقييم' : 'إضافة طلب تقييم جديد' }}
                </h5>
              </div>
              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body agricultural-modal-body">
              <form @submit.prevent="saveEvalRequest">
                <div class="form-grid">
                  <div class="form-group">
                    <label for="farmer_id">المزارع</label>
                    <div class="input-container">
                      <i class="fas fa-user-tie input-icon"></i>
                      <select class="form-input" id="farmer_id" v-model="currentEvalRequest.farmer_id" @change="updateFarmsList" required>
                        <option value="">اختر مزارع</option>
                        <option v-for="farmer in farmers" :key="farmer.id" :value="farmer.id">{{ farmer.name }}</option>
                      </select>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="farm_id">المزرعة</label>
                    <div class="input-container">
                      <i class="fas fa-leaf input-icon"></i>
                      <select class="form-input" id="farm_id" v-model="currentEvalRequest.farm_id" required>
                        <option value="">اختر مزرعة</option>
                        <option v-for="farm in filteredFarms" :key="farm.id" :value="farm.id">{{ farm.crop }} - {{ farm.location }}</option>
                      </select>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="request_type">نوع الطلب</label>
                    <div class="input-container">
                      <i class="fas fa-tasks input-icon"></i>
                      <input type="text" class="form-input" id="request_type" v-model="currentEvalRequest.request_type" required>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="date">التاريخ</label>
                    <div class="input-container">
                      <i class="fas fa-calendar-alt input-icon"></i>
                      <input type="date" class="form-input" id="date" v-model="currentEvalRequest.date" required>
                    </div>
                  </div>

                  <div class="form-group full-width">
                    <label for="notes">ملاحظات</label>
                    <div class="input-container">
                      <i class="fas fa-sticky-note input-icon"></i>
                      <textarea class="form-input" id="notes" v-model="currentEvalRequest.notes" rows="3"></textarea>
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="status">الحالة</label>
                    <div class="input-container">
                      <i class="fas fa-info-circle input-icon"></i>
                      <select class="form-input" id="status" v-model="currentEvalRequest.status">
                        <option value="pending">معلق</option>
                        <option value="in_progress">قيد المعالجة</option>
                        <option value="completed">مكتمل</option>
                      </select>
                    </div>
                  </div>
                </div>

                <div class="modal-footer">
                  <button type="button" class="agricultural-btn secondary-btn" data-dismiss="modal">إلغاء</button>
                  <button type="submit" class="agricultural-btn primary-btn">
                    <i class="fas fa-save"></i> حفظ البيانات
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </template>

  <script>
  import { useEvalRequestsStore } from '@/stores/evalRequests';
  import { useFarmersStore } from '@/stores/farmers';
  import { ref, reactive, computed, onMounted } from 'vue';
  import { Modal } from 'bootstrap';

  export default {
    name: 'EvalRequestList',
    setup() {
      const evalRequestsStore = useEvalRequestsStore();
      const farmersStore = useFarmersStore();
      const evalRequests = ref([]);
      const farmers = ref([]);
      const farms = ref([]);
      const loading = ref(false);
      const error = ref(null);
      const searchQuery = ref('');
      const farmerFilter = ref('');
      const statusFilter = ref('');
      const isEditing = ref(false);
      const currentEvalRequest = reactive({
        id: null,
        farmer_id: null,
        farm_id: null,
        request_type: '',
        date: new Date().toISOString().substr(0, 10),
        notes: '',
        status: 'pending',
      });

      const filteredFarms = computed(() => {
        if (!currentEvalRequest.farmer_id) return [];
        return farms.value.filter(farm => farm.farmer_id === currentEvalRequest.farmer_id && farm.status === 'active');
      });

      const getStatusClass = (status) => {
        switch (status) {
          case 'pending':
            return 'pending-status';
          case 'in_progress':
            return 'progress-status';
          case 'completed':
            return 'complete-status';
          default:
            return '';
        }
      };

      const fetchEvalRequests = async () => {
        loading.value = true;
        error.value = null;

        try {
          const params = {};
          if (searchQuery.value) params.search = searchQuery.value;
          if (farmerFilter.value) params.farmer_id = farmerFilter.value;
          if (statusFilter.value) params.status = statusFilter.value;

          const response = await evalRequestsStore.fetchEvalRequests(params);
          evalRequests.value = response.data;
        } catch (err) {
          error.value = evalRequestsStore.getError;
        } finally {
          loading.value = false;
        }
      };

      const fetchFarmers = async () => {
        try {
          const response = await farmersStore.fetchFarmers();
          farmers.value = response.data;
        } catch (err) {
          console.error('Failed to fetch farmers:', err);
        }
      };



      const updateFarmsList = () => {
        currentEvalRequest.farm_id = null;
      };

      const searchEvalRequests = () => {
        fetchEvalRequests();
      };

      const filterEvalRequests = () => {
        fetchEvalRequests();
      };

      const showCreateForm = () => {
        isEditing.value = false;
        Object.assign(currentEvalRequest, {
          id: null,
          farmer_id: null,
          farm_id: null,
          request_type: '',
          date: new Date().toISOString().substr(0, 10),
          notes: '',
          status: 'pending',
        });
        const modal = new Modal(document.getElementById('evalRequestModal'));
        modal.show();
      };

      const editEvalRequest = (request) => {
        isEditing.value = true;
        Object.assign(currentEvalRequest, request);
        const modal = new Modal(document.getElementById('evalRequestModal'));
        modal.show();
      };

      const showEvalRequest = (request) => {
        editEvalRequest(request);
      };

      const saveEvalRequest = async () => {
        try {
          if (isEditing.value) {
            await evalRequestsStore.updateEvalRequest(currentEvalRequest.id, currentEvalRequest);
          } else {
            await evalRequestsStore.createEvalRequest(currentEvalRequest);
          }
          const modal = Modal.getInstance(document.getElementById('evalRequestModal'));
          modal.hide();
          fetchEvalRequests();
        } catch (err) {
          error.value = evalRequestsStore.getError;
        }
      };

      const updateStatus = async (request, status) => {
        try {
          await evalRequestsStore.updateEvalRequestStatus(request.id, status);
          fetchEvalRequests();
        } catch (err) {
          error.value = evalRequestsStore.getError;
        }
      };

      const deleteEvalRequest = async (request) => {
        if (confirm('هل أنت متأكد من حذف هذا الطلب؟')) {
          try {
            await evalRequestsStore.deleteEvalRequest(request.id);
            fetchEvalRequests();
          } catch (err) {
            error.value = evalRequestsStore.getError;
          }
        }
      };

      onMounted(() => {
        fetchEvalRequests();
        fetchFarmers();
      });

      return {
        evalRequests,
        farmers,
        farms,
        filteredFarms,
        loading,
        error,
        searchQuery,
        farmerFilter,
        statusFilter,
        isEditing,
        currentEvalRequest,
        getStatusClass,
        searchEvalRequests,
        filterEvalRequests,
        updateFarmsList,
        showCreateForm,
        editEvalRequest,
        showEvalRequest,
        saveEvalRequest,
        updateStatus,
        deleteEvalRequest,
      };
    },
  };
  </script>

  <style scoped>
  /* استيراد جميع الأنماط الأساسية من ملف userlist.vue */
  .agricultural-card {
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
    overflow: hidden;
    background: #ffffff;
    border: 1px solid #e8f5e9;
  }

  .agricultural-header {
    background: linear-gradient(135deg, #388e3c 0%, #4caf50 100%);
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

  /* خلية المزرعة */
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

  /* خلية نوع الطلب */
  .type-cell {
    width: 150px;
  }

  .type-container {
    display: flex;
    justify-content: center;
  }

  .type-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 8px;
    font-size: 0.85rem;
    font-weight: 600;
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
    color: white;
    text-align: center;
  }

  /* خلية التاريخ */
  .date-cell {
    width: 150px;
  }

  .date-info {
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .date-icon {
    color: #4caf50;
    font-size: 0.9rem;
  }

  .date-text {
    font-size: 0.9rem;
    color: #424242;
    font-weight: 500;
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

  .status-dot.pending-status {
    background: #ff9800;
    box-shadow: 0 0 0 3px rgba(255, 152, 0, 0.3);
  }

  .status-dot.progress-status {
    background: #2196f3;
    box-shadow: 0 0 0 3px rgba(33, 150, 243, 0.3);
  }

  .status-dot.complete-status {
    background: #4caf50;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.3);
  }

  .status-text {
    font-size: 0.9rem;
    color: #616161;
  }

  /* خلية العمليات */
  .actions-cell {
    width: 300px;
  }

  .actions-menu {
    display: flex;
    gap: 6px;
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

  .action-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
    transform: none !important;
  }

  .view-btn {
    background: #e3f2fd;
    color: #1565c0;
  }

  .view-btn:hover:not(:disabled) {
    background: #bbdefb;
    transform: translateY(-2px);
  }

  .edit-btn {
    background: #fff8e1;
    color: #ff8f00;
  }

  .edit-btn:hover:not(:disabled) {
    background: #ffecb3;
    transform: translateY(-2px);
  }

  .status-btn {
    background: #f5f5f5;
    color: #616161;
  }

  .status-btn.active {
    box-shadow: 0 0 0 2px currentColor;
  }

  .pending-btn {
    color: #ff9800;
  }

  .pending-btn:hover:not(:disabled):not(.active) {
    background: #fff3e0;
    transform: translateY(-2px);
  }

  .progress-btn {
    color: #2196f3;
  }

  .progress-btn:hover:not(:disabled):not(.active) {
    background: #e3f2fd;
    transform: translateY(-2px);
  }

  .complete-btn {
    color: #4caf50;
  }

  .complete-btn:hover:not(:disabled):not(.active) {
    background: #e8f5e9;
    transform: translateY(-2px);
  }

  .delete-btn {
    background: #ffebee;
    color: #d32f2f;
  }

  .delete-btn:hover:not(:disabled) {
    background: #ffcdd2;
    transform: translateY(-2px);
  }

  /* النافذة المنبثقة */
  .agricultural-modal {
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .agricultural-modal .modal-content {
    border-radius: 16px;
    border: none;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    overflow: hidden;
  }

  .agricultural-modal-header {
    background: linear-gradient(135deg, #388e3c 0%, #4caf50 100%);
    color: white;
    border: none;
    padding: 20px 25px;
    display: flex;
    justify-content: space-between;
    align-items: center;
  }

  .modal-title-container {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .modal-icon {
    font-size: 24px;
    color: #c8e6c9;
  }

  .agricultural-modal-title {
    font-weight: 700;
    font-size: 1.3rem;
    margin: 0;
  }

  .agricultural-modal-body {
    padding: 25px;
  }

  .form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
  }

  .form-grid .full-width {
    grid-column: 1 / -1;
  }

  .form-group {
    display: flex;
    flex-direction: column;
    gap: 8px;
  }

  .form-group label {
    font-weight: 600;
    color: #424242;
    font-size: 0.9rem;
  }

  .input-container {
    position: relative;
  }

  .input-icon {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #9e9e9e;
  }

  .form-input {
    width: 100%;
    padding: 12px 15px 12px 40px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
    background: white;
  }

  .form-input:focus {
    border-color: #4caf50;
    outline: none;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
  }

  .form-input[type="date"] {
    font-family: inherit;
  }

  .form-input[type="date"]::-webkit-calendar-picker-indicator {
    cursor: pointer;
  }

  .form-input select {
    appearance: none;
    background: white url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='%239e9e9e' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E") no-repeat right 15px center;
    background-size: 12px;
  }

  .form-input textarea {
    min-height: 80px;
    resize: vertical;
    font-family: inherit;
  }

  .modal-footer {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    padding-top: 20px;
    border-top: 1px solid #f0f0f0;
    margin-top: 10px;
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

  /* تصميم متجاوب */
  @media (max-width: 768px) {
    .filters-container {
      flex-direction: column;
      align-items: stretch;
    }

    .filter-section {
      flex-direction: column;
    }

    .form-grid {
      grid-template-columns: 1fr;
    }

    .agricultural-table {
      font-size: 0.85rem;
    }

    .agricultural-table thead th,
    .agricultural-table tbody td {
      padding: 12px 15px;
    }

    .actions-menu {
      flex-wrap: wrap;
      justify-content: flex-start;
    }

    .actions-cell {
      width: auto;
    }

    .user-cell,
    .contact-cell {
      width: auto;
    }
  }
  </style>

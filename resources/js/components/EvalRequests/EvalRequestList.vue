<template>
    <div class="card">
      <div class="card-header">
        <h3 class="card-title">قائمة طلبات التقييم</h3>
        <div class="card-tools">
          <button class="btn btn-primary" @click="showCreateForm">
            <i class="fas fa-plus"></i> إضافة طلب تقييم
          </button>
        </div>
      </div>
      <!-- /.card-header -->
      <div class="card-body">
        <div class="row mb-3">
          <div class="col-md-6">
            <div class="input-group">
              <input type="text" class="form-control" v-model="searchQuery" @keyup.enter="searchEvalRequests" placeholder="بحث...">
              <div class="input-group-append">
                <button class="btn btn-default" @click="searchEvalRequests">
                  <i class="fas fa-search"></i>
                </button>
              </div>
            </div>
          </div>
          <div class="col-md-3">
            <select class="form-control" v-model="farmerFilter" @change="filterEvalRequests">
              <option value="">جميع المزارعين</option>
              <option v-for="farmer in farmers" :key="farmer.id" :value="farmer.id">{{ farmer.name }}</option>
            </select>
          </div>
          <div class="col-md-3">
            <select class="form-control" v-model="statusFilter" @change="filterEvalRequests">
              <option value="">جميع الحالات</option>
              <option value="pending">معلق</option>
              <option value="in_progress">قيد المعالجة</option>
              <option value="completed">مكتمل</option>
            </select>
          </div>
        </div>

        <div v-if="loading" class="text-center">
          <div class="spinner-border" role="status">
            <span class="sr-only">Loading...</span>
          </div>
        </div>

        <div v-else-if="error" class="alert alert-danger">
          {{ error }}
        </div>

        <div v-else>
          <table class="table table-bordered table-striped">
            <thead>
              <tr>
                <th>#</th>
                <th>المزارع</th>
                <th>المزرعة</th>
                <th>نوع الطلب</th>
                <th>التاريخ</th>
                <th>الحالة</th>
                <th>الإجراءات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(request, index) in evalRequests" :key="request.id">
                <td>{{ index + 1 }}</td>
                <td>{{ request.farmer.name }}</td>
                <td>{{ request.farm.crop }}</td>
                <td>{{ request.request_type }}</td>
                <td>{{ request.formatted_date }}</td>
                <td>
                  <span :class="['badge', getStatusBadgeClass(request.status)]">
                    {{ request.status_label }}
                  </span>
                </td>
                <td>
                  <button class="btn btn-sm btn-info" @click="showEvalRequest(request)">
                    <i class="fas fa-eye"></i>
                  </button>
                  <button class="btn btn-sm btn-warning" @click="editEvalRequest(request)">
                    <i class="fas fa-edit"></i>
                  </button>
                  <button class="btn btn-sm" :class="request.status === 'pending' ? 'btn-success' : 'btn-secondary'" @click="updateStatus(request, 'pending')" :disabled="request.status === 'pending'">
                    <i class="fas fa-clock"></i>
                  </button>
                  <button class="btn btn-sm" :class="request.status === 'in_progress' ? 'btn-info' : 'btn-secondary'" @click="updateStatus(request, 'in_progress')" :disabled="request.status === 'in_progress'">
                    <i class="fas fa-cog"></i>
                  </button>
                  <button class="btn btn-sm" :class="request.status === 'completed' ? 'btn-primary' : 'btn-secondary'" @click="updateStatus(request, 'completed')" :disabled="request.status === 'completed'">
                    <i class="fas fa-check"></i>
                  </button>
                  <button class="btn btn-sm btn-danger" @click="deleteEvalRequest(request)">
                    <i class="fas fa-trash"></i>
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
      <!-- /.card-body -->

      <!-- Eval Request Form Modal -->
      <div class="modal fade" id="evalRequestModal" tabindex="-1" role="dialog" aria-labelledby="evalRequestModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title" id="evalRequestModalLabel">{{ isEditing ? 'تعديل طلب تقييم' : 'إضافة طلب تقييم جديد' }}</h5>
              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body">
              <form @submit.prevent="saveEvalRequest">
                <div class="form-group">
                  <label for="farmer_id">المزارع</label>
                  <select class="form-control" id="farmer_id" v-model="currentEvalRequest.farmer_id" @change="updateFarmsList" required>
                    <option value="">اختر مزارع</option>
                    <option v-for="farmer in farmers" :key="farmer.id" :value="farmer.id">{{ farmer.name }}</option>
                  </select>
                </div>
                <div class="form-group">
                  <label for="farm_id">المزرعة</label>
                  <select class="form-control" id="farm_id" v-model="currentEvalRequest.farm_id" required>
                    <option value="">اختر مزرعة</option>
                    <option v-for="farm in filteredFarms" :key="farm.id" :value="farm.id">{{ farm.crop }} - {{ farm.location }}</option>
                  </select>
                </div>
                <div class="form-group">
                  <label for="request_type">نوع الطلب</label>
                  <input type="text" class="form-control" id="request_type" v-model="currentEvalRequest.request_type" required>
                </div>
                <div class="form-group">
                  <label for="date">التاريخ</label>
                  <input type="date" class="form-control" id="date" v-model="currentEvalRequest.date" required>
                </div>
                <div class="form-group">
                  <label for="notes">ملاحظات</label>
                  <textarea class="form-control" id="notes" v-model="currentEvalRequest.notes" rows="3"></textarea>
                </div>
                <div class="form-group">
                  <label for="status">الحالة</label>
                  <select class="form-control" id="status" v-model="currentEvalRequest.status">
                    <option value="pending">معلق</option>
                    <option value="in_progress">قيد المعالجة</option>
                    <option value="completed">مكتمل</option>
                  </select>
                </div>
                <div class="modal-footer">
                  <button type="button" class="btn btn-secondary" data-dismiss="modal">إلغاء</button>
                  <button type="submit" class="btn btn-primary">حفظ</button>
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
  import { useFarmsStore } from '@/stores/farms';
  import { ref, reactive, computed, onMounted } from 'vue';

  export default {
    name: 'EvalRequestList',
    setup() {
      const evalRequestsStore = useEvalRequestsStore();
      const farmersStore = useFarmersStore();
      const farmsStore = useFarmsStore();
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

      const getStatusBadgeClass = (status) => {
        switch (status) {
          case 'pending':
            return 'badge-warning';
          case 'in_progress':
            return 'badge-info';
          case 'completed':
            return 'badge-success';
          default:
            return 'badge-secondary';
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

      const fetchFarms = async () => {
        try {
          const response = await farmsStore.fetchFarms();
          farms.value = response.data;
        } catch (err) {
          console.error('Failed to fetch farms:', err);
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
        $('#evalRequestModal').modal('show');
      };

      const editEvalRequest = (request) => {
        isEditing.value = true;
        Object.assign(currentEvalRequest, request);
        $('#evalRequestModal').modal('show');
      };

      const saveEvalRequest = async () => {
        try {
          if (isEditing.value) {
            await evalRequestsStore.updateEvalRequest(currentEvalRequest.id, currentEvalRequest);
          } else {
            await evalRequestsStore.createEvalRequest(currentEvalRequest);
          }
          $('#evalRequestModal').modal('hide');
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
        fetchFarms();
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
        getStatusBadgeClass,
        searchEvalRequests,
        filterEvalRequests,
        updateFarmsList,
        showCreateForm,
        editEvalRequest,
        saveEvalRequest,
        updateStatus,
        deleteEvalRequest,
      };
    },
  };
  </script>

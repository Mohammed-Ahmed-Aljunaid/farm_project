<template>
    <div class="card">
      <div class="card-header">
        <h3 class="card-title">قائمة المزارع</h3>
        <div class="card-tools">
          <button class="btn btn-primary" @click="showCreateForm">
            <i class="fas fa-plus"></i>
             إضافة مزرعة
          </button>
        </div>
      </div>
      <!-- /.card-header -->
      <div class="card-body">
        <div class="row mb-3">
          <div class="col-md-6">
            <div class="input-group">
              <input type="text" class="form-control" v-model="searchQuery" @keyup.enter="searchFarms" placeholder="بحث...">
              <div class="input-group-append">
                <button class="btn btn-default" @click="searchFarms">
                  <i class="fas fa-search"></i>
                </button>
              </div>
            </div>
          </div>
          <div class="col-md-3">
            <select class="form-control" v-model="farmerFilter" @change="filterFarms">
              <option value="">جميع المزارعين</option>
              <option v-for="farmer in farmers" :key="farmer.id" :value="farmer.id">{{ farmer.name }}</option>
            </select>
          </div>
          <div class="col-md-3">
            <select class="form-control" v-model="statusFilter" @change="filterFarms">
              <option value="">جميع الحالات</option>
              <option value="active">نشطة</option>
              <option value="inactive">غير نشطة</option>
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
                <th>المحصول</th>
                <th>الموقع</th>
                <th>المساحة</th>
                <th>الحالة</th>
                <th>الإجراءات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(farm, index) in farms" :key="farm.id">
                <td>{{ index + 1 }}</td>
                <td>{{ farm.farmer.name }}</td>
                <td>{{ farm.crop }}</td>
                <td>{{ farm.location }}</td>
                <td>{{ farm.area }} هكتار</td>
                <td>
                  <span :class="['badge', farm.status === 'active' ? 'badge-success' : 'badge-danger']">
                    {{ farm.status_label }}
                  </span>
                </td>
                <td>
                  <button class="btn btn-sm btn-info" @click="showFarm(farm)">
                    <i class="fas fa-eye"></i>
                  </button>
                  <button class="btn btn-sm btn-warning" @click="editFarm(farm)">
                    <i class="fas fa-edit"></i>
                  </button>
                  <button class="btn btn-sm" :class="farm.status === 'active' ? 'btn-danger' : 'btn-success'" @click="toggleFarmStatus(farm)">
                    <i :class="farm.status === 'active' ? 'fas fa-ban' : 'fas fa-check'"></i>
                  </button>
                  <button class="btn btn-sm btn-danger" @click="deleteFarm(farm)">
                    <i class="fas fa-trash"></i>
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
      <!-- /.card-body -->

      <!-- Farm Form Modal -->
      <div class="modal fade" id="farmModal" tabindex="-1" role="dialog" aria-labelledby="farmModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title" id="farmModalLabel">{{ isEditing ? 'تعديل مزرعة' : 'إضافة مزرعة جديدة' }}</h5>
              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body">
              <form @submit.prevent="saveFarm">
                <div class="form-group">
                  <label for="farmer_id">المزارع</label>
                  <select class="form-control" id="farmer_id" v-model="currentFarm.farmer_id" required>
                    <option value="">اختر مزارع</option>
                    <option v-for="farmer in farmers" :key="farmer.id" :value="farmer.id">{{ farmer.name }}</option>
                  </select>
                </div>
                <div class="form-group">
                  <label for="crop">المحصول</label>
                  <input type="text" class="form-control" id="crop" v-model="currentFarm.crop" required>
                </div>
                <div class="form-group">
                  <label for="location">الموقع</label>
                  <input type="text" class="form-control" id="location" v-model="currentFarm.location" required>
                </div>
                <div class="form-group">
                  <label for="area">المساحة (هكتار)</label>
                  <input type="number" step="0.01" class="form-control" id="area" v-model="currentFarm.area" required>
                </div>
                <div class="form-group">
                  <label for="status">الحالة</label>
                  <select class="form-control" id="status" v-model="currentFarm.status">
                    <option value="active">نشطة</option>
                    <option value="inactive">غير نشطة</option>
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
  import { useFarmsStore } from '@/stores/farms';
  import { useFarmersStore } from '@/stores/farmers';
  import { ref, reactive, onMounted } from 'vue';

  export default {
    name: 'FarmList',
    setup() {
      const farmsStore = useFarmsStore();
      const farmersStore = useFarmersStore();
      const farms = ref([]);
      const farmers = ref([]);
      const loading = ref(false);
      const error = ref(null);
      const searchQuery = ref('');
      const farmerFilter = ref('');
      const statusFilter = ref('');
      const isEditing = ref(false);
      const currentFarm = reactive({
        id: null,
        farmer_id: null,
        crop: '',
        location: '',
        area: null,
        status: 'active',
      });

      const fetchFarms = async () => {
        loading.value = true;
        error.value = null;

        try {
          const params = {};
          if (searchQuery.value) params.search = searchQuery.value;
          if (farmerFilter.value) params.farmer_id = farmerFilter.value;
          if (statusFilter.value) params.status = statusFilter.value;

          const response = await farmsStore.fetchFarms(params);
          farms.value = response.data;
        } catch (err) {
          error.value = farmsStore.getError;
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

      const searchFarms = () => {
        fetchFarms();
      };

      const filterFarms = () => {
        fetchFarms();
      };

      const showCreateForm = () => {
        isEditing.value = false;
        Object.assign(currentFarm, {
          id: null,
          farmer_id: null,
          crop: '',
          location: '',
          area: null,
          status: 'active',
        });
        $('#farmModal').modal('show');
      };

      const editFarm = (farm) => {
        isEditing.value = true;
        Object.assign(currentFarm, farm);
        $('#farmModal').modal('show');
      };

      const saveFarm = async () => {
        try {
          if (isEditing.value) {
            await farmsStore.updateFarm(currentFarm.id, currentFarm);
          } else {
            await farmsStore.createFarm(currentFarm);
          }
          $('#farmModal').modal('hide');
          fetchFarms();
        } catch (err) {
          error.value = farmsStore.getError;
        }
      };

      const toggleFarmStatus = async (farm) => {
        try {
          await farmsStore.toggleFarmStatus(farm.id);
          fetchFarms();
        } catch (err) {
          error.value = farmsStore.getError;
        }
      };

      const deleteFarm = async (farm) => {
        if (confirm('هل أنت متأكد من حذف هذه المزرعة؟')) {
          try {
            await farmsStore.deleteFarm(farm.id);
            fetchFarms();
          } catch (err) {
            error.value = farmsStore.getError;
          }
        }
      };

      onMounted(() => {
        fetchFarms();
        fetchFarmers();
      });

      return {
        farms,
        farmers,
        loading,
        error,
        searchQuery,
        farmerFilter,
        statusFilter,
        isEditing,
        currentFarm,
        searchFarms,
        filterFarms,
        showCreateForm,
        editFarm,
        saveFarm,
        toggleFarmStatus,
        deleteFarm,
      };
    },
  };
  </script>

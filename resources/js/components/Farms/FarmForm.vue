<template>
  <div class="farm-form-container">
    <h2>{{ isEditMode ? 'تعديل المزرعة' : 'إضافة مزرعة جديدة' }}</h2>
    <form @submit.prevent="handleSubmit">
      <div class="mb-3">
        <label for="name" class="form-label">اسم المزرعة</label>
        <input type="text" class="form-control" id="name" v-model="farm.name" required>
      </div>
      <div class="mb-3">
        <label for="location" class="form-label">الموقع</label>
        <input type="text" class="form-control" id="location" v-model="farm.location" required>
      </div>
      <div class="mb-3">
        <label for="area" class="form-label">المساحة (هكتار)</label>
        <input type="number" step="0.01" class="form-control" id="area" v-model="farm.area" required>
      </div>
      <div class="mb-3">
        <label for="soil_type" class="form-label">نوع التربة</label>
        <input type="text" class="form-control" id="soil_type" v-model="farm.soil_type">
      </div>
      <div class="mb-3">
        <label for="water_source" class="form-label">مصدر المياه</label>
        <input type="text" class="form-control" id="water_source" v-model="farm.water_source">
      </div>
      <div class="mb-3">
        <label for="crop" class="form-label">المحصول الرئيسي</label>
        <input type="text" class="form-control" id="crop" v-model="farm.crop" required>
      </div>
      <div class="mb-3">
        <label for="crops_grown" class="form-label">المحاصيل المنزرعة</label>
        <textarea class="form-control" id="crops_grown" v-model="farm.crops_grown" rows="3"></textarea>
      </div>
      <div class="mb-3">
        <label for="status" class="form-label">الحالة</label>
        <select class="form-select" id="status" v-model="farm.status">
          <option value="active">نشط</option>
          <option value="inactive">غير نشط</option>
        </select>
      </div>
      <button type="submit" class="btn btn-primary" :disabled="loading">
        {{ loading ? 'جاري الحفظ...' : (isEditMode ? 'تحديث المزرعة' : 'إضافة المزرعة') }}
      </button>
      <div v-if="error" class="alert alert-danger mt-3">{{ error }}</div>
    </form>
  </div>
</template>

<script>
import { ref, onMounted, computed } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useFarmsStore } from '@/stores/farms';

export default {
  name: 'FarmForm',
  setup() {
    const route = useRoute();
    const router = useRouter();
    const farmsStore = useFarmsStore();

    const farm = ref({
      farmer_id: null,
      name: '',
      crop: '',
      location: '',
      area: null,
      soil_type: '',
      water_source: '',
      crops_grown: '',
      status: 'active',
    });

    const isEditMode = computed(() => route.params.id !== undefined);
    const loading = ref(false);
    const error = ref(null);

    onMounted(async () => {
      if (isEditMode.value) {
        loading.value = true;
        try {
          const fetchedFarm = await farmsStore.fetchFarm(route.params.id);
          farm.value = { ...fetchedFarm };
        } catch (err) {
          error.value = 'فشل في جلب بيانات المزرعة.';
          console.error(err);
        } finally {
          loading.value = false;
        }
      }
    });

    const handleSubmit = async () => {
      loading.value = true;
      error.value = null;
      try {
        if (isEditMode.value) {
          await farmsStore.updateFarm(route.params.id, farm.value);
        } else {
          await farmsStore.createFarm(farm.value);
        }
        router.push({ name: 'farms.index' });
      } catch (err) {
        error.value = err.response?.data?.message || 'فشل في حفظ بيانات المزرعة.';
        console.error(err);
      } finally {
        loading.value = false;
      }
    };

    return {
      farm,
      isEditMode,
      loading,
      error,
      handleSubmit,
    };
  },
};
</script>

<style scoped>
.farm-form-container {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  background-color: #f9f9f9;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}
</style>

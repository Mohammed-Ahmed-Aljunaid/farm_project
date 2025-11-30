<template>
  <div class="auction-list">
    <!-- رأس الصفحة -->
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div>
        <h2 class="h3 mb-1">قائمة المزادات</h2>
        <p class="text-muted">إدارة وعرض جميع المزادات</p>
      </div>
      <div class="d-flex gap-2">
        <button
          v-if="canCreateAuction"
          @click="$router.push({ name: 'auctions.create' })"
          class="btn btn-primary"
        >
          <i class="fas fa-plus"></i>
          إنشاء مزاد جديد
        </button>
        <button
          @click="refreshData"
          class="btn btn-outline-secondary"
          :disabled="loading"
        >
          <i class="fas fa-sync-alt" :class="{ 'fa-spin': loading }"></i>
          تحديث
        </button>
      </div>
    </div>

    <!-- شريط البحث والفلترة -->
    <div class="card mb-4">
      <div class="card-body">
        <div class="row g-3">
          <!-- البحث -->
          <div class="col-md-4">
            <div class="input-group">
              <span class="input-group-text">
                <i class="fas fa-search"></i>
              </span>
              <input
                v-model="filters.search"
                type="text"
                class="form-control"
                placeholder="البحث في المزادات..."
                @input="debouncedSearch"
              />
            </div>
          </div>

          <!-- فلتر نوع المنتج -->
          <div class="col-md-2">
            <select v-model="filters.product_type" class="form-select" @change="applyFilters">
              <option value="">جميع الأنواع</option>
              <option value="fruits">فواكه</option>
              <option value="vegetables">خضروات</option>
              <option value="grains">حبوب</option>
              <option value="livestock">مواشي</option>
              <option value="dairy">ألبان</option>
              <option value="other">أخرى</option>
            </select>
          </div>

          <!-- فلتر الحالة -->
          <div class="col-md-2">
            <select v-model="filters.status" class="form-select" @change="applyFilters">
              <option value="">جميع الحالات</option>
              <option value="pending">معلق</option>
              <option value="active">نشط</option>
              <option value="ended">منتهي</option>
              <option value="completed">مكتمل</option>
              <option value="cancelled">ملغي</option>
            </select>
          </div>

          <!-- فلتر الترتيب -->
          <div class="col-md-2">
            <select v-model="filters.sort_by" class="form-select" @change="applyFilters">
              <option value="created_at">تاريخ الإنشاء</option>
              <option value="start_date">تاريخ البداية</option>
              <option value="end_date">تاريخ النهاية</option>
              <option value="starting_price">السعر الأساسي</option>
              <option value="current_bid">المزايدة الحالية</option>
            </select>
          </div>

          <!-- اتجاه الترتيب -->
          <div class="col-md-2">
            <select v-model="filters.sort_order" class="form-select" @change="applyFilters">
              <option value="desc">تنازلي</option>
              <option value="asc">تصاعدي</option>
            </select>
          </div>
        </div>
      </div>
    </div>

    <!-- إحصائيات سريعة -->
    <div class="row mb-4" v-if="statistics">
      <div class="col-md-2">
        <div class="card bg-primary text-white">
          <div class="card-body text-center">
            <h5 class="card-title">{{ statistics.total || 0 }}</h5>
            <p class="card-text small">إجمالي المزادات</p>
          </div>
        </div>
      </div>
      <div class="col-md-2">
        <div class="card bg-success text-white">
          <div class="card-body text-center">
            <h5 class="card-title">{{ statistics.active || 0 }}</h5>
            <p class="card-text small">نشط</p>
          </div>
        </div>
      </div>
      <div class="col-md-2">
        <div class="card bg-warning text-white">
          <div class="card-body text-center">
            <h5 class="card-title">{{ statistics.pending || 0 }}</h5>
            <p class="card-text small">معلق</p>
          </div>
        </div>
      </div>
      <div class="col-md-2">
        <div class="card bg-danger text-white">
          <div class="card-body text-center">
            <h5 class="card-title">{{ statistics.ended || 0 }}</h5>
            <p class="card-text small">منتهي</p>
          </div>
        </div>
      </div>
      <div class="col-md-2">
        <div class="card bg-info text-white">
          <div class="card-body text-center">
            <h5 class="card-title">{{ statistics.completed || 0 }}</h5>
            <p class="card-text small">مكتمل</p>
          </div>
        </div>
      </div>
      <div class="col-md-2">
        <div class="card bg-secondary text-white">
          <div class="card-body text-center">
            <h5 class="card-title">{{ statistics.cancelled || 0 }}</h5>
            <p class="card-text small">ملغي</p>
          </div>
        </div>
      </div>
    </div>

    <!-- قائمة المزادات -->
    <div class="card">
      <div class="card-body">
        <!-- Loading -->
        <div v-if="loading" class="text-center py-4">
          <div class="spinner-border text-primary" role="status">
            <span class="visually-hidden">جاري التحميل...</span>
          </div>
          <p class="mt-2 text-muted">جاري تحميل المزادات...</p>
        </div>

        <!-- رسالة عدم وجود بيانات -->
        <div v-else-if="!auctions.length" class="text-center py-5">
          <i class="fas fa-gavel fa-3x text-muted mb-3"></i>
          <h5 class="text-muted">لا توجد مزادات</h5>
          <p class="text-muted">لم يتم العثور على أي مزادات بالمعايير المحددة.</p>
          <button
            v-if="canCreateAuction"
            @click="$router.push({ name: 'auctions.create' })"
            class="btn btn-primary"
          >
            إنشاء أول مزاد
          </button>
        </div>

        <!-- جدول المزادات -->
        <div v-else class="table-responsive">
          <table class="table table-hover">
            <thead class="table-light">
              <tr>
                <th>العنوان</th>
                <th>نوع المنتج</th>
                <th>الكمية</th>
                <th>السعر الأساسي</th>
                <th>المزايدة الحالية</th>
                <th>تاريخ البداية</th>
                <th>تاريخ النهاية</th>
                <th>البائع</th>
                <th>الحالة</th>
                <th>الإجراءات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="auction in auctions" :key="auction.id">
                <td>
                  <div class="fw-bold">{{ auction.title }}</div>
                  <div class="text-muted small">{{ truncateText(auction.description, 50) }}</div>
                </td>
                <td>
                  <span class="badge bg-info">{{ getProductTypeLabel(auction.product_type) }}</span>
                </td>
                <td>{{ formatNumber(auction.quantity) }} {{ auction.unit }}</td>
                <td>{{ formatCurrency(auction.starting_price) }}</td>
                <td>
                  <span v-if="auction.current_bid" class="text-success fw-bold">
                    {{ formatCurrency(auction.current_bid) }}
                  </span>
                  <span v-else class="text-muted">لا توجد مزايدات</span>
                </td>
                <td>{{ formatDate(auction.start_date) }}</td>
                <td>{{ formatDate(auction.end_date) }}</td>
                <td>
                  <div class="fw-bold">{{ auction.seller?.name || 'غير محدد' }}</div>
                  <div class="text-muted small">{{ auction.location || 'غير محدد' }}</div>
                </td>
                <td>
                  <span
                    class="badge"
                    :class="getStatusBadgeClass(auction.status)"
                  >
                    {{ getStatusLabel(auction.status) }}
                  </span>
                </td>
                <td>
                  <div class="btn-group btn-group-sm">
                    <button
                      @click="viewAuction(auction)"
                      class="btn btn-outline-primary"
                      title="عرض"
                    >
                      <i class="fas fa-eye"></i>
                    </button>
                    <button
                      v-if="canEditAuction(auction)"
                      @click="editAuction(auction)"
                      class="btn btn-outline-secondary"
                      title="تعديل"
                    >
                      <i class="fas fa-edit"></i>
                    </button>
                    <button
                      v-if="canDeleteAuction(auction)"
                      @click="deleteAuction(auction)"
                      class="btn btn-outline-danger"
                      title="حذف"
                    >
                      <i class="fas fa-trash"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- الترقيم -->
        <div v-if="pagination && pagination.total > pagination.per_page" class="d-flex justify-content-center mt-4">
          <nav>
            <ul class="pagination">
              <li class="page-item" :class="{ disabled: pagination.current_page === 1 }">
                <button class="page-link" @click="changePage(pagination.current_page - 1)" :disabled="pagination.current_page === 1">
                  السابق
                </button>
              </li>

              <li
                v-for="page in getVisiblePages()"
                :key="page"
                class="page-item"
                :class="{ active: page === pagination.current_page }"
              >
                <button class="page-link" @click="changePage(page)">
                  {{ page }}
                </button>
              </li>

              <li class="page-item" :class="{ disabled: pagination.current_page === pagination.last_page }">
                <button class="page-link" @click="changePage(pagination.current_page + 1)" :disabled="pagination.current_page === pagination.last_page">
                  التالي
                </button>
              </li>
            </ul>
          </nav>
        </div>
      </div>
    </div>

    <!-- Modal تأكيد الحذف -->
    <div class="modal fade" id="deleteModal" tabindex="-1" ref="deleteModal">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">تأكيد الحذف</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body">
            <p>هل أنت متأكد من حذف المزاد "{{ selectedAuction?.title }}"؟</p>
            <p class="text-danger small">هذا الإجراء لا يمكن التراجع عنه.</p>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
              إلغاء
            </button>
            <button type="button" class="btn btn-danger" @click="confirmDelete">
              <i class="fas fa-trash"></i>
              حذف
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, reactive, computed, onMounted, nextTick } from 'vue'
import { useRouter } from 'vue-router'
import { useAuctionsStore } from '../../stores/auctions'
import { useAuthStore } from '../../stores/auth'
import { debounce } from 'lodash'
import { Modal } from 'bootstrap'

export default {
  name: 'AuctionList',
  setup() {
    const router = useRouter()
    const auctionsStore = useAuctionsStore()
    const authStore = useAuthStore()

    // المتغيرات المتفاعلة
    const loading = ref(false)
    const selectedAuction = ref(null)
    const deleteModal = ref(null)

    // فلاتر البحث
    const filters = reactive({
      search: '',
      product_type: '',
      status: '',
      sort_by: 'created_at',
      sort_order: 'desc',
      page: 1,
      per_page: 15
    })

    // البيانات المحسوبة
    const auctions = computed(() => auctionsStore.auctions)
    const pagination = computed(() => auctionsStore.pagination)
    const statistics = computed(() => auctionsStore.statistics)

    const canCreateAuction = computed(() => {
      return ['admin', 'farmer'].includes(authStore.user?.role)
    })

    // الوظائف
    const loadAuctions = async () => {
      loading.value = true
      try {
        await auctionsStore.fetchAuctions(filters)
      } catch (error) {
        console.error('خطأ في تحميل المزادات:', error)
      } finally {
        loading.value = false
      }
    }

    const loadStatistics = async () => {
  try {
    const response = await axios.get('/api/auctions/statistics');
    statistics.value = response.data;
  } catch (error) {
    console.error('خطأ في تحميل الإحصائيات:', error);
  }
};

    const applyFilters = () => {
      filters.page = 1
      loadAuctions()
    }

    const debouncedSearch = debounce(() => {
      applyFilters()
    }, 500)

    const refreshData = async () => {
      await Promise.all([
        loadAuctions(),
        loadStatistics()
      ])
    }

    const changePage = (page) => {
      if (page >= 1 && page <= pagination.value?.last_page) {
        filters.page = page
        loadAuctions()
      }
    }

    const getVisiblePages = () => {
      if (!pagination.value) return []

      const current = pagination.value.current_page
      const total = pagination.value.last_page
      const pages = []

      const start = Math.max(1, current - 2)
      const end = Math.min(total, current + 2)

      for (let i = start; i <= end; i++) {
        pages.push(i)
      }

      return pages
    }

    const viewAuction = (auction) => {
      router.push({ name: 'auctions.show', params: { id: auction.id } })
    }

    const editAuction = (auction) => {
      router.push({ name: 'auctions.edit', params: { id: auction.id } })
    }

    const canEditAuction = (auction) => {
      return authStore.user?.role === 'admin' ||
             (authStore.user?.role === 'farmer' && auction.seller_id === authStore.user?.id)
    }

    const canDeleteAuction = (auction) => {
      return authStore.user?.role === 'admin' ||
             (authStore.user?.role === 'farmer' && auction.seller_id === authStore.user?.id)
    }

    const deleteAuction = (auction) => {
      selectedAuction.value = auction
      const modal = new Modal(deleteModal.value)
      modal.show()
    }

    const confirmDelete = async () => {
      if (!selectedAuction.value) return

      try {
        await auctionsStore.deleteAuction(selectedAuction.value.id)
        const modal = Modal.getInstance(deleteModal.value)
        modal.hide()
        selectedAuction.value = null
        await refreshData()
      } catch (error) {
        console.error('خطأ في حذف المزاد:', error)
      }
    }

    // وظائف التنسيق
    const formatCurrency = (amount) => {
      return new Intl.NumberFormat('ar-YE', {
        style: 'currency',
        currency: 'YER'
      }).format(amount)
    }

    const formatNumber = (number) => {
      return new Intl.NumberFormat('ar-YE').format(number)
    }

    const formatDate = (date) => {
      return new Intl.DateTimeFormat('ar-YE', {
        year: 'numeric',
        month: 'short',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
      }).format(new Date(date))
    }

    const truncateText = (text, length) => {
      if (!text) return ''
      return text.length > length ? text.substring(0, length) + '...' : text
    }

    const getProductTypeLabel = (type) => {
      const types = {
        fruits: 'فواكه',
        vegetables: 'خضروات',
        grains: 'حبوب',
        livestock: 'مواشي',
        dairy: 'ألبان',
        other: 'أخرى'
      }
      return types[type] || type
    }

    const getStatusLabel = (status) => {
      const statuses = {
        pending: 'معلق',
        active: 'نشط',
        ended: 'منتهي',
        cancelled: 'ملغي',
        completed: 'مكتمل'
      }
      return statuses[status] || status
    }

    const getStatusBadgeClass = (status) => {
      const classes = {
        pending: 'bg-warning',
        active: 'bg-success',
        ended: 'bg-danger',
        cancelled: 'bg-secondary',
        completed: 'bg-info'
      }
      return classes[status] || 'bg-secondary'
    }

    // دورة حياة المكون
    onMounted(async () => {
      await nextTick()
      await refreshData()
    })

    return {
      // المتغيرات
      loading,
      selectedAuction,
      deleteModal,
      filters,
      auctions,
      pagination,
      statistics,
      canCreateAuction,

      // الوظائف
      loadAuctions,
      applyFilters,
      debouncedSearch,
      refreshData,
      changePage,
      getVisiblePages,
      viewAuction,
      editAuction,
      canEditAuction,
      canDeleteAuction,
      deleteAuction,
      confirmDelete,

      // وظائف التنسيق
      formatCurrency,
      formatNumber,
      formatDate,
      truncateText,
      getProductTypeLabel,
      getStatusLabel,
      getStatusBadgeClass
    }
  }
}
</script>

<style scoped>
.auction-list {
  padding: 1rem 0;
}

.table th {
  border-bottom: 2px solid #dee2e6;
  font-weight: 600;
}

.badge {
  font-size: 0.75em;
}

.btn-group-sm > .btn {
  padding: 0.25rem 0.5rem;
  font-size: 0.875rem;
}

.pagination {
  margin-bottom: 0;
}

.spinner-border {
  width: 3rem;
  height: 3rem;
}

.card {
  box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
  border: 1px solid rgba(0, 0, 0, 0.125);
}

.input-group-text {
  background-color: #f8f9fa;
  border-color: #ced4da;
}

@media (max-width: 768px) {
  .d-flex.justify-content-between {
    flex-direction: column;
    gap: 1rem;
  }

  .btn-group {
    flex-direction: column;
  }
}
</style>

<template>
    <div class="agricultural-card">
      <div class="card-header agricultural-header">
        <div class="header-content">
          <div class="title-section">
            <i class="fas fa-gavel agricultural-icon"></i>
            <h3 class="card-title">قائمة المزادات</h3>
            <p class="card-subtitle">إدارة وعرض جميع المزادات الزراعية</p>
          </div>
          <div class="header-actions">
            <router-link to="/auctions/live/dashboard" class="agricultural-btn live-btn">
              <i class="fas fa-broadcast-tower"></i>
              المزادات الحية
            </router-link>
            <button
              v-if="canCreateAuction"
              @click="$router.push({ name: 'auctions.create' })"
              class="agricultural-btn primary-btn"
            >
              <i class="fas fa-plus"></i>
              إنشاء مزاد جديد
            </button>
            <button
              @click="refreshData"
              class="agricultural-btn secondary-btn"
              :disabled="loading"
            >
              <i class="fas fa-sync-alt" :class="{ 'fa-spin': loading }"></i>
              تحديث
            </button>
          </div>
        </div>
      </div>

      <div class="card-body agricultural-body">
        <!-- شريط البحث والفلترة -->
        <div class="filters-container">
          <div class="search-section">
            <div class="search-box">
              <input
                id="auction-search"
                name="search"
                v-model="filters.search"
                type="text"
                class="search-input"
                placeholder="البحث في المزادات..."
                @input="debouncedSearch"
              />
              <button class="search-btn" type="button" aria-label="بحث">
                <i class="fas fa-search"></i>
              </button>
            </div>
          </div>

          <div class="filter-section">
          

            <div class="filter-group">
              <label for="auction-status" class="filter-label">الحالة</label>
              <select 
                id="auction-status"
                name="status"
                v-model="filters.status" 
                class="filter-select" 
                @change="applyFilters"
              >
                <option value="">جميع الحالات</option>
                <option value="pending">معلق</option>
                <option value="active">نشط</option>
                <option value="ended">منتهي</option>
                <option value="completed">مكتمل</option>
                <option value="cancelled">ملغي</option>
              </select>
            </div>


          </div>
        </div>

        <!-- إحصائيات سريعة -->
        <div class="statistics-container" v-if="statistics">
          <div class="statistic-card">
            <div class="statistic-icon total">
              <i class="fas fa-gavel"></i>
            </div>
            <div class="statistic-content">
              <h4 class="statistic-value">{{ statistics.total || 0 }}</h4>
              <p class="statistic-label">إجمالي المزادات</p>
            </div>
          </div>

          <div class="statistic-card">
            <div class="statistic-icon active">
              <i class="fas fa-play-circle"></i>
            </div>
            <div class="statistic-content">
              <h4 class="statistic-value">{{ statistics.active || 0 }}</h4>
              <p class="statistic-label">نشط</p>
            </div>
          </div>

          <div class="statistic-card">
            <div class="statistic-icon pending">
              <i class="fas fa-clock"></i>
            </div>
            <div class="statistic-content">
              <h4 class="statistic-value">{{ statistics.pending || 0 }}</h4>
              <p class="statistic-label">معلق</p>
            </div>
          </div>

          <div class="statistic-card">
            <div class="statistic-icon ended">
              <i class="fas fa-flag-checkered"></i>
            </div>
            <div class="statistic-content">
              <h4 class="statistic-value">{{ statistics.ended || 0 }}</h4>
              <p class="statistic-label">منتهي</p>
            </div>
          </div>

          <div class="statistic-card">
            <div class="statistic-icon completed">
              <i class="fas fa-check-circle"></i>
            </div>
            <div class="statistic-content">
              <h4 class="statistic-value">{{ statistics.completed || 0 }}</h4>
              <p class="statistic-label">مكتمل</p>
            </div>
          </div>

          <div class="statistic-card">
            <div class="statistic-icon cancelled">
              <i class="fas fa-times-circle"></i>
            </div>
            <div class="statistic-content">
              <h4 class="statistic-value">{{ statistics.cancelled || 0 }}</h4>
              <p class="statistic-label">ملغي</p>
            </div>
          </div>
        </div>

        <!-- حالة التحميل -->
        <div v-if="loading" class="loading-container">
          <div class="spinner">
            <div class="spinner-circle"></div>
          </div>
          <p class="loading-text">جاري تحميل المزادات...</p>
        </div>

        <!-- قائمة المزادات -->
        <div v-else-if="auctions.length > 0" class="table-container">
          <table class="agricultural-table">
            <thead>
              <tr>
                <th>العنوان</th>
                <th>نوع المنتج</th>
                <th>الكمية</th>
                <th>السعر الأساسي</th>
                <th>أعلى مزايدة</th>
                <th>الفائز</th>
                <th>تاريخ البداية</th>
                <th>تاريخ النهاية</th>
                <th>البائع</th>
                <th>الحالة</th>
                <th>العمليات</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="auction in auctions" :key="auction.id">
                <td class="title-cell">
                  <div class="auction-title">{{ auction.name }}</div>
                  <div class="auction-description">{{ truncateText(auction.description, 50) }}</div>
                </td>
                <td class="type-cell">
                  <div class="type-container">
                    <span class="type-badge" :class="getProductTypeClass(auction.type)">
                      {{ auction.type || 'غير محدد' }}
                    </span>
                  </div>
                </td>
                <td class="quantity-cell">
                  <div class="quantity-info">
                    <span class="quantity-value">{{ formatNumber(auction.quantity) }}</span>
                    <span class="quantity-unit">{{ auction.unit }}</span>
                  </div>
                </td>
                <td class="price-cell">
                  <div class="price-info">
                    <span class="price-value">{{ formatCurrency(auction.min_bid) }}</span>
                  </div>
                </td>
                <td class="bid-cell">
                  <div class="bid-info">
                    <span v-if="auction.highest_bid && auction.highest_bid > auction.min_bid" class="bid-value text-success">
                      {{ formatCurrency(auction.highest_bid) }}
                    </span>
                    <span v-else class="no-bid">لا توجد مزايدات</span>
                  </div>
                </td>
                <td class="winner-cell">
                  <div class="winner-info">
                    <span v-if="auction.current_winner" class="winner-name">
                      <i class="fas fa-trophy text-warning"></i>
                      {{ auction.current_winner.name }}
                    </span>
                    <span v-else class="no-winner">-</span>
                  </div>
                </td>
                <td class="date-cell">
                  <div class="date-info">
                    <i class="fas fa-calendar-alt date-icon"></i>
                    <span class="date-text">{{ formatDate(auction.auction_start) }}</span>
                  </div>
                </td>
                <td class="date-cell">
                  <div class="date-info">
                    <i class="fas fa-calendar-alt date-icon"></i>
                    <span class="date-text">{{ formatDate(auction.auction_end) }}</span>
                  </div>
                </td>
                <td class="seller-cell">
                  <div class="seller-info">
                    <div class="seller-name">{{ auction.seller?.name || 'غير محدد' }}</div>
                    <div class="seller-location">{{ auction.location || 'غير محدد' }}</div>
                  </div>
                </td>
                <td class="status-cell">
                  <div class="status-indicator">
                    <div class="status-dot" :class="getStatusClass(auction.auction_status || auction.status)"></div>
                    <span class="status-text">{{ getStatusLabel(auction.auction_status || auction.status) }}</span>
                  </div>
                </td>
                <td class="actions-cell">
                  <div class="actions-menu">
                    <button
                      @click="viewAuction(auction)"
                      class="action-btn view-btn"
                      title="عرض"
                    >
                      <i class="fas fa-eye"></i>
                    </button>
                    <button
                      v-if="canEditAuction(auction)"
                      @click="editAuction(auction)"
                      class="action-btn edit-btn"
                      title="تعديل"
                    >
                      <i class="fas fa-edit"></i>
                    </button>
                    <button
                      v-if="canDeleteAuction(auction)"
                      @click="deleteAuction(auction)"
                      class="action-btn delete-btn"
                      title="حذف"
                    >
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>

          <!-- التصفح -->
          <div v-if="pagination && pagination.total > pagination.per_page" class="pagination-container">
            <div class="pagination">
              <button
                class="pagination-btn"
                @click="changePage(1)"
                :disabled="pagination.current_page === 1"
              >
                <i class="fas fa-angle-double-right"></i>
              </button>
              <button
                class="pagination-btn"
                @click="changePage(pagination.current_page - 1)"
                :disabled="pagination.current_page === 1"
              >
                <i class="fas fa-angle-right"></i>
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
                <i class="fas fa-angle-left"></i>
              </button>
              <button
                class="pagination-btn"
                @click="changePage(pagination.last_page)"
                :disabled="pagination.current_page === pagination.last_page"
              >
                <i class="fas fa-angle-double-left"></i>
              </button>
            </div>
            <div class="pagination-info">
              صفحة {{ pagination.current_page }} من {{ pagination.last_page }} ({{ pagination.total }} مزاد)
            </div>
          </div>
        </div>

        <!-- رسالة عدم وجود بيانات -->
        <div v-else class="no-data-container">
          <div class="no-data-icon">
            <i class="fas fa-gavel"></i>
          </div>
          <h3 class="no-data-title">لا توجد مزادات</h3>
          <p class="no-data-text">لم يتم العثور على أي مزادات بالمعايير المحددة.</p>
          <button
            v-if="canCreateAuction"
            @click="$router.push({ name: 'auctions.create' })"
            class="agricultural-btn primary-btn"
          >
            إنشاء أول مزاد
          </button>
        </div>
      </div>

      <!-- Modal تأكيد الحذف -->
      <div class="modal fade agricultural-modal" id="deleteModal" tabindex="-1" ref="deleteModal">
        <div class="modal-dialog">
          <div class="modal-content">
            <div class="modal-header agricultural-modal-header">
              <div class="modal-title-container">
                <i class="fas fa-exclamation-triangle modal-icon"></i>
                <h5 class="modal-title">تأكيد الحذف</h5>
              </div>
              <button type="button" class="close" data-dismiss="modal">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body agricultural-modal-body">
              <p>هل أنت متأكد من حذف المزاد "{{ selectedAuction?.title }}"؟</p>
              <p class="text-danger small">هذا الإجراء لا يمكن التراجع عنه.</p>
            </div>
            <div class="modal-footer">
              <button type="button" class="agricultural-btn secondary-btn" data-dismiss="modal">
                إلغاء
              </button>
              <button type="button" class="agricultural-btn danger-btn" @click="confirmDelete">
                <i class="fas fa-trash-alt"></i>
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
          await auctionsStore.fetchStatistics()
        } catch (error) {
          console.error('خطأ في تحميل الإحصائيات:', error)
        }
      }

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
        const modal = new Modal(document.getElementById('deleteModal'))
        modal.show()
      }

      const confirmDelete = async () => {
        if (!selectedAuction.value) return

        try {
          await auctionsStore.deleteAuction(selectedAuction.value.id)
          const modal = Modal.getInstance(document.getElementById('deleteModal'))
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
        if (!date) return 'غير محدد'
        try {
          return new Intl.DateTimeFormat('ar-YE', {
            year: 'numeric',
            month: 'short',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit'
          }).format(new Date(date))
        } catch (error) {
          return 'تاريخ غير صالح'
        }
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

      const getProductTypeClass = (type) => {
        const classes = {
          fruits: 'fruits-type',
          vegetables: 'vegetables-type',
          grains: 'grains-type',
          livestock: 'livestock-type',
          dairy: 'dairy-type',
          other: 'other-type'
        }
        return classes[type] || 'other-type'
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

      const getStatusClass = (status) => {
        const classes = {
          pending: 'pending',
          active: 'active',
          ended: 'ended',
          cancelled: 'cancelled',
          completed: 'completed'
        }
        return classes[status] || 'pending'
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
        getProductTypeClass,
        getStatusLabel,
        getStatusClass
      }
    }
  }
  </script>

  <style scoped>
  /* تصميم زراعي موحد */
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
    position: relative;
    overflow: hidden;
  }

  .agricultural-header::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background-image: url('data:image/svg+xml,%3Csvg width="60" height="60" viewBox="0 0 60 60" xmlns="http://www.w3.org/2000/svg"%3E%3Cpath d="M30 10 L35 20 L45 20 L37 27 L40 37 L30 30 L20 37 L23 27 L15 20 L25 20 Z" fill="%23ffffff" opacity="0.1"/%3E%3C/svg%3E');
    background-size: 60px 60px;
    opacity: 0.3;
  }

  .header-content {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 25px;
    position: relative; /* Bring content above the ::before overlay */
    z-index: 1;
  }

  .title-section {
    display: flex;
    flex-direction: column;
    gap: 5px;
  }

  .agricultural-icon {
    font-size: 28px;
    color: #c8e6c9;
    margin-bottom: 10px;
  }

  .card-title {
    color: white;
    font-weight: 700;
    font-size: 1.5rem;
    margin: 0;
  }

  .card-subtitle {
    color: #e3f2fd;
    font-size: 0.9rem;
    margin: 0;
  }

  .header-actions {
    display: flex;
    gap: 10px;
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

  .primary-btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(76, 175, 80, 0.4);
  }

  .secondary-btn {
    background: #f5f5f5;
    color: #616161;
  }

  .secondary-btn:hover:not(:disabled) {
    background: #eeeeee;
  }

  .live-btn {
    background: linear-gradient(135deg, #ff6b6b 0%, #ee5a6f 100%);
    color: white;
    box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3);
    animation: pulse-glow 2s ease-in-out infinite;
  }

  .live-btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(255, 107, 107, 0.5);
  }

  @keyframes pulse-glow {
    0%, 100% { box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3); }
    50% { box-shadow: 0 4px 20px rgba(255, 107, 107, 0.6); }
  }

  .danger-btn {
    background: linear-gradient(135deg, #d32f2f 0%, #f44336 100%);
    color: white;
  }

  .danger-btn:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(244, 67, 54, 0.4);
  }

  .agricultural-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
  }

  /* Router Link as Button */
  .agricultural-btn.router-link-active,
  .agricultural-btn.router-link-exact-active,
  a.agricultural-btn {
    text-decoration: none;
    display: inline-flex;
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

  .search-btn:hover:not(:disabled) {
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

  /* إحصائيات سريعة */
  .statistics-container {
    display: grid;
    grid-template-columns: repeat(6, 1fr);
    gap: 15px;
    margin-bottom: 25px;
  }

  .statistic-card {
    background: white;
    border-radius: 12px;
    padding: 15px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    display: flex;
    align-items: center;
    gap: 15px;
    transition: all 0.3s ease;
  }

  .statistic-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.12);
  }

  .statistic-icon {
    width: 50px;
    height: 50px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    color: white;
  }

  .statistic-icon.total {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
  }

  .statistic-icon.active {
    background: linear-gradient(135deg, #2196f3 0%, #64b5f6 100%);
  }

  .statistic-icon.pending {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
  }

  .statistic-icon.ended {
    background: linear-gradient(135deg, #f44336 0%, #ef5350 100%);
  }

  .statistic-icon.completed {
    background: linear-gradient(135deg, #9c27b0 0%, #ba68c8 100%);
  }

  .statistic-icon.cancelled {
    background: linear-gradient(135deg, #607d8b 0%, #90a4ae 100%);
  }

  .statistic-content {
    flex: 1;
  }

  .statistic-value {
    font-size: 1.5rem;
    font-weight: 700;
    color: #212121;
    margin: 0;
  }

  .statistic-label {
    font-size: 0.85rem;
    color: #757575;
    margin: 0;
  }

  /* تحميل */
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
    background: linear-gradient(135deg, #2e7d32 0%, #4caf50 100%);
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

  /* خلية العنوان */
  .title-cell {
    width: 200px;
  }

  .auction-title {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
    margin-bottom: 4px;
  }

  .auction-description {
    font-size: 0.85rem;
    color: #757575;
  }

  /* خلية نوع المنتج */
  .type-cell {
    width: 100px;
  }

  .type-container {
    display: flex;
    justify-content: center;
  }

  .type-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 0.85rem;
    font-weight: 600;
    text-align: center;
  }

  .fruits-type {
    background: linear-gradient(135deg, #f44336 0%, #ef5350 100%);
    color: white;
  }

  .vegetables-type {
    background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);
    color: white;
  }

  .grains-type {
    background: linear-gradient(135deg, #ff9800 0%, #ffb74d 100%);
    color: white;
  }

  .livestock-type {
    background: linear-gradient(135deg, #795548 0%, #a1887f 100%);
    color: white;
  }

  .dairy-type {
    background: linear-gradient(135deg, #2196f3 0%, #64b5f6 100%);
    color: white;
  }

  .other-type {
    background: linear-gradient(135deg, #9e9e9e 0%, #e0e0e0 100%);
    color: white;
  }

  /* خلية الكمية */
  .quantity-cell {
    width: 100px;
  }

  .quantity-info {
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  .quantity-value {
    font-weight: bold;
    color: #212121;
    font-size: 16px;
  }

  .quantity-unit {
    font-size: 0.85rem;
    color: #757575;
  }

  /* خلية السعر */
  .price-cell {
    width: 120px;
  }

  .price-info {
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  .price-value {
    font-weight: bold;
    color: #2e7d32;
    font-size: 16px;
  }

  /* خلية المزايدة */
  .bid-cell {
    width: 120px;
  }

  .bid-info {
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  .bid-value {
    font-weight: bold;
    font-size: 16px;
  }

  .no-bid {
    color: #9e9e9e;
    font-style: italic;
    font-size: 0.85rem;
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

  /* خلية البائع */
  .seller-cell {
    width: 150px;
  }

  .seller-info {
    display: flex;
    flex-direction: column;
  }

  .seller-name {
    font-weight: 600;
    color: #212121;
    font-size: 0.95rem;
  }

  .seller-location {
    font-size: 0.85rem;
    color: #757575;
  }

  /* خلية الحالة */
  .status-cell {
    width: 100px;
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
  }

  .status-dot.pending {
    background: #ff9800;
    box-shadow: 0 0 0 3px rgba(255, 152, 0, 0.3);
  }

  .status-dot.active {
    background: #4caf50;
    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.3);
  }

  .status-dot.ended {
    background: #f44336;
    box-shadow: 0 0 0 3px rgba(244, 67, 54, 0.3);
  }

  .status-dot.cancelled {
    background: #9e9e9e;
    box-shadow: 0 0 0 3px rgba(158, 158, 158, 0.3);
  }

  .status-dot.completed {
    background: #2196f3;
    box-shadow: 0 0 0 3px rgba(33, 150, 243, 0.3);
  }

  .status-text {
    font-size: 0.9rem;
    color: #616161;
  }

  /* خلية العمليات */
  .actions-cell {
    width: 130px;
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

  .delete-btn {
    background: #ffebee;
    color: #d32f2f;
  }

  .delete-btn:hover:not(:disabled) {
    background: #ffcdd2;
    transform: translateY(-2px);
  }

  /* التصفح */
  .pagination-container {
    display: flex;
    justify-content: center;
    padding: 20px;
    border-top: 1px solid #f0f0f0;
  }

  .pagination {
    display: flex;
    gap: 6px;
    align-items: center;
  }

  .pagination-btn {
    min-width: 36px;
    height: 36px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    background: white;
    color: #616161;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .pagination-btn:hover:not(:disabled) {
    border-color: #4caf50;
    color: #4caf50;
  }

  .pagination-btn.active {
    background: #4caf50;
    border-color: #4caf50;
    color: white;
  }

  .pagination-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
  }

  /* رسالة عدم وجود بيانات */
  .no-data-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
  }

  .no-data-icon {
    font-size: 64px;
    color: #e0e0e0;
    margin-bottom: 20px;
  }

  .no-data-title {
    color: #616161;
    font-weight: 600;
    margin-bottom: 10px;
  }

  .no-data-text {
    color: #9e9e9e;
    margin-bottom: 20px;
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
    background: linear-gradient(135deg, #2e7d32 0%, #66bb6a 100%);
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

  .agricultural-modal-footer {
    padding: 20px 25px;
    border-top: 1px solid #f0f0f0;
    display: flex;
    justify-content: flex-end;
    gap: 10px;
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

  .statistic-card {
    animation: fadeIn 0.5s ease-out;
  }

  /* تصميم متجاوب */
  @media (max-width: 1200px) {
    .statistics-container {
      grid-template-columns: repeat(3, 1fr);
    }
  }

  @media (max-width: 992px) {
    .header-content {
      flex-direction: column;
      align-items: flex-start;
      gap: 15px;
    }

    .header-actions {
      width: 100%;
      justify-content: flex-start;
    }

    .filters-container {
      flex-direction: column;
      align-items: stretch;
    }

    .filter-section {
      flex-direction: column;
    }

    .filter-select {
      min-width: 100%;
    }
  }

  @media (max-width: 768px) {
    .statistics-container {
      grid-template-columns: repeat(2, 1fr);
    }

    .agricultural-table {
      font-size: 0.85rem;
    }

    .agricultural-table thead th,
    .agricultural-table tbody td {
      padding: 12px 15px;
    }

    .title-cell,
    .type-cell,
    .quantity-cell,
    .price-cell,
    .bid-cell,
    .date-cell,
    .seller-cell,
    .status-cell {
      width: auto;
    }

    .actions-menu {
      flex-wrap: wrap;
    }

    .action-btn {
      width: 32px;
      height: 32px;
    }
  }

  @media (max-width: 576px) {
    .statistics-container {
      grid-template-columns: 1fr;
    }

    .header-actions {
      flex-direction: column;
    }

    .agricultural-btn {
      width: 100%;
      justify-content: center;
    }
  }

  /* Pagination */
  .pagination-container {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px;
    background: #f9fbe7;
    border-top: 2px solid #e8f5e9;
    margin-top: 25px;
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

  /* Modal Styles */
  .agricultural-modal .modal-dialog {
    max-width: 500px;
    margin: 1.75rem auto;
  }

  .agricultural-modal .modal-content {
    border-radius: 12px;
    border: none;
    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
  }

  .agricultural-modal-header {
    background: linear-gradient(135deg, #f44336 0%, #e57373 100%);
    color: white;
    padding: 20px 25px;
    border-radius: 12px 12px 0 0;
    border: none;
  }

  .modal-title-container {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .modal-icon {
    font-size: 24px;
  }

  .modal-title {
    margin: 0;
    font-size: 1.25rem;
    font-weight: 600;
  }

  .agricultural-modal-body {
    padding: 25px;
  }

  .agricultural-modal .modal-footer {
    padding: 15px 25px;
    border-top: 1px solid #e0e0e0;
    display: flex;
    justify-content: flex-end;
    gap: 10px;
  }

  .agricultural-modal .close {
    color: white;
    opacity: 0.9;
    font-size: 1.5rem;
    font-weight: 300;
    text-shadow: none;
  }

  .agricultural-modal .close:hover {
    opacity: 1;
  }
  </style>

/**
 * Modal Helper - إصلاح مشكلة تعليق الصفحات بعد إغلاق Modal
 * 
 * المشكلة: عند إغلاق Modal، يبقى overflow: hidden على body مما يمنع التمرير
 * الحل: تنظيف جميع الآثار الجانبية للـ Modal
 */

export const closeModalProperly = (modalElement) => {
    if (!modalElement) return;

    const modal = window.bootstrap?.Modal?.getInstance(modalElement);
    if (modal) {
        modal.hide();
    }

    // تنظيف بعد 300ms (وقت انتهاء animation)
    setTimeout(() => {
        // إزالة class modal-open من body
        document.body.classList.remove('modal-open');

        // إزالة overflow hidden
        document.body.style.overflow = '';
        document.body.style.paddingRight = '';

        // إزالة backdrop إذا كان موجود
        const backdrops = document.querySelectorAll('.modal-backdrop');
        backdrops.forEach(backdrop => backdrop.remove());

        // التأكد من إزالة أي modal مفتوح
        document.querySelectorAll('.modal.show').forEach(modal => {
            modal.classList.remove('show');
            modal.style.display = 'none';
        });
    }, 300);
};

export const openModalProperly = (modalElement) => {
    if (!modalElement) return null;

    const Modal = window.bootstrap?.Modal;
    if (!Modal) return null;

    const modal = new Modal(modalElement);
    modal.show();

    return modal;
};

// دالة للتنظيف الشامل عند تحميل الصفحة
export const cleanupModals = () => {
    document.body.classList.remove('modal-open');
    document.body.style.overflow = '';
    document.body.style.paddingRight = '';

    const backdrops = document.querySelectorAll('.modal-backdrop');
    backdrops.forEach(backdrop => backdrop.remove());

    document.querySelectorAll('.modal.show').forEach(modal => {
        modal.classList.remove('show');
        modal.style.display = 'none';
    });
};

// تشغيل التنظيف عند تحميل الصفحة
if (typeof window !== 'undefined') {
    window.addEventListener('load', cleanupModals);

    // تنظيف عند الانتقال بين الصفحات (Vue Router)
    if (window.__VUE_ROUTER__) {
        window.__VUE_ROUTER__.afterEach(() => {
            cleanupModals();
        });
    }
}

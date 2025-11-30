<!-- resources/js/components/Layout/Footer.vue -->
<template>
    <footer class="footer">
      <div class="footer-content">
        <div class="footer-section">
          <h3>سوق المحصول</h3>
          <p>منصة رقمية متكاملة لربط المزارعين بالأسواق المحلية والدولية</p>
        </div>

        <div class="footer-section">
          <h3>روابط سريعة</h3>
          <ul>
            <li><router-link to="/">الرئيسية</router-link></li>
            <li><router-link to="/about">من نحن</router-link></li>
            <li><router-link to="/services">خدماتنا</router-link></li>
            <li><router-link to="/contact">اتصل بنا</router-link></li>
          </ul>
        </div>

        <div class="footer-section">
          <h3>الدعم</h3>
          <ul>
            <li><router-link to="/help">مركز المساعدة</router-link></li>
            <li><router-link to="/faq">الأسئلة الشائعة</router-link></li>
            <li><router-link to="/terms">الشروط والأحكام</router-link></li>
            <li><router-link to="/privacy">سياسة الخصوصية</router-link></li>
          </ul>
        </div>

        <div class="footer-section">
          <h3>تواصل معنا</h3>
          <div class="contact-info">
            <div class="contact-item">
              <i class="fas fa-envelope"></i>
              <span>info@suqalmahsoul.com</span>
            </div>
            <div class="contact-item">
              <i class="fas fa-phone"></i>
              <span>+967 779991596</span>
              <span>+967 777304457</span>
            </div>
            <div class="contact-item">
              <i class="fas fa-map-marker-alt"></i>
              <span>اليمن -صنعاء </span>
            </div>
          </div>

          <div class="social-links">
            <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
            <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
            <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
            <a href="#" class="social-link"><i class="fab fa-linkedin-in"></i></a>
          </div>
        </div>
      </div>

      <div class="footer-bottom">
        <div class="copyright">
          &copy; {{ currentYear }} سوق المحصول. جميع الحقوق محفوظة.
        </div>
        <div class="version">
          الإصدار 1.0.0
        </div>
      </div>
    </footer>
  </template>

  <script>
  import { computed } from 'vue';

  export default {
    name: 'Footer',

    setup() {
      const currentYear = computed(() => new Date().getFullYear());

      return {
        currentYear
      };
    }
  };
  </script>

  <style scoped>
  .footer {
    background-color: #294d34;
    color: #ecf0f1;
    padding: 40px 0 20px;
    margin-top: auto;
  }

  .footer-content {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 30px;
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 20px;
  }

  .footer-section h3 {
    font-size: 18px;
    margin-bottom: 15px;
    color: white;
  }

  .footer-section p {
    line-height: 1.6;
    color: #bdc3c7;
  }

  .footer-section ul {
    list-style: none;
    padding: 0;
    margin: 0;
  }

  .footer-section ul li {
    margin-bottom: 8px;
  }

  .footer-section ul li a {
    color: #bdc3c7;
    text-decoration: none;
    transition: color 0.3s;
  }

  .footer-section ul li a:hover {
    color: #3498db;
  }

  .contact-info {
    margin-bottom: 20px;
  }

  .contact-item {
    display: flex;
    align-items: center;
    margin-bottom: 10px;
  }

  .contact-item i {
    margin-left: 10px;
    font-size: 16px;
    color: #3498db;
  }

  .social-links {
    display: flex;
    gap: 10px;
  }

  .social-link {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 36px;
    height: 36px;
    background-color: #34495e;
    color: #ecf0f1;
    border-radius: 50%;
    text-decoration: none;
    transition: background-color 0.3s;
  }

  .social-link:hover {
    background-color: #3498db;
  }

  .footer-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    max-width: 1200px;
    margin: 30px auto 0;
    padding: 20px;
    border-top: 1px solid #34495e;
  }

  .copyright {
    color: #bdc3c7;
    font-size: 14px;
  }

  .version {
    color: #7f8c8d;
    font-size: 14px;
  }
  </style>

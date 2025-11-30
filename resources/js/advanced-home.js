// Advanced Home Page Interactions - منصة ثمور

class AdvancedHomePage {
    constructor() {
        this.init();
    }

    init() {
        this.createAdvancedParticles();
        this.initScrollEffects();
        this.initInteractiveElements();
        this.initPerformanceOptimizations();
        this.initAccessibilityFeatures();
    }

    // Create Advanced Particle System
    createAdvancedParticles() {
        const particlesContainer = document.getElementById('particles');
        if (!particlesContainer) return;

        const particleCount = 75;
        
        for (let i = 0; i < particleCount; i++) {
            this.createParticle(particlesContainer, i);
        }
    }

    createParticle(container, index) {
        const particle = document.createElement('div');
        particle.className = 'particle';
        
        // Random properties
        const size = Math.random() * 6 + 2;
        const delay = Math.random() * 20;
        const duration = Math.random() * 15 + 10;
        const left = Math.random() * 100;
        
        // Apply styles
        particle.style.cssText = `
            width: ${size}px;
            height: ${size}px;
            left: ${left}%;
            animation-delay: ${delay}s;
            animation-duration: ${duration}s;
            background: rgba(255, 255, 255, ${Math.random() * 0.5 + 0.1});
        `;
        
        container.appendChild(particle);
    }

    // Advanced Scroll Effects
    initScrollEffects() {
        let ticking = false;
        
        const updateScrollEffects = () => {
            const scrollY = window.scrollY;
            const windowHeight = window.innerHeight;
            
            // Parallax effect for hero section
            const heroSection = document.querySelector('.hero-section');
            if (heroSection) {
                const speed = scrollY * 0.5;
                heroSection.style.transform = `translateY(${speed}px)`;
            }
            
            // Navbar glass effect
            const navbar = document.querySelector('.navbar-glass');
            if (navbar) {
                if (scrollY > 50) {
                    navbar.classList.add('scrolled');
                } else {
                    navbar.classList.remove('scrolled');
                }
            }
            
            // Reveal animations
            this.triggerRevealAnimations();
            
            ticking = false;
        };

        const requestTick = () => {
            if (!ticking) {
                requestAnimationFrame(updateScrollEffects);
                ticking = true;
            }
        };

        window.addEventListener('scroll', requestTick, { passive: true });
    }

    // Trigger reveal animations
    triggerRevealAnimations() {
        const elements = document.querySelectorAll('[data-aos]');
        const windowHeight = window.innerHeight;
        
        elements.forEach(element => {
            const elementTop = element.getBoundingClientRect().top;
            const elementVisible = 150;
            
            if (elementTop < windowHeight - elementVisible) {
                element.classList.add('aos-animate');
            }
        });
    }

    // Interactive Elements
    initInteractiveElements() {
        // Feature cards hover effects
        const featureCards = document.querySelectorAll('.feature-card');
        featureCards.forEach(card => {
            card.addEventListener('mouseenter', this.handleCardHover.bind(this));
            card.addEventListener('mouseleave', this.handleCardLeave.bind(this));
        });

        // Button interactions
        const buttons = document.querySelectorAll('.btn-glass');
        buttons.forEach(button => {
            button.addEventListener('click', this.handleButtonClick.bind(this));
        });

        // Stats counter animation
        this.initStatsCounter();
    }

    handleCardHover(event) {
        const card = event.currentTarget;
        card.style.transform = 'translateY(-20px) rotateX(5deg)';
        card.style.boxShadow = '0 25px 50px rgba(0, 0, 0, 0.3)';
        
        // Add particle trail effect
        this.createParticleTrail(card);
    }

    handleCardLeave(event) {
        const card = event.currentTarget;
        card.style.transform = 'translateY(0) rotateX(0)';
        card.style.boxShadow = '0 5px 20px rgba(0, 0, 0, 0.1)';
    }

    handleButtonClick(event) {
        const button = event.currentTarget;
        
        // Create ripple effect
        const ripple = document.createElement('span');
        const rect = button.getBoundingClientRect();
        const size = Math.max(rect.width, rect.height);
        const x = event.clientX - rect.left - size / 2;
        const y = event.clientY - rect.top - size / 2;
        
        ripple.style.cssText = `
            position: absolute;
            width: ${size}px;
            height: ${size}px;
            left: ${x}px;
            top: ${y}px;
            background: rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            transform: scale(0);
            animation: ripple 0.6s linear;
            pointer-events: none;
        `;
        
        button.appendChild(ripple);
        
        setTimeout(() => {
            ripple.remove();
        }, 600);
    }

    createParticleTrail(element) {
        const rect = element.getBoundingClientRect();
        const centerX = rect.left + rect.width / 2;
        const centerY = rect.top + rect.height / 2;
        
        for (let i = 0; i < 5; i++) {
            const trail = document.createElement('div');
            trail.className = 'particle-trail';
            trail.style.cssText = `
                position: fixed;
                left: ${centerX + (Math.random() - 0.5) * 100}px;
                top: ${centerY + (Math.random() - 0.5) * 100}px;
                z-index: 1000;
            `;
            
            document.body.appendChild(trail);
            
            setTimeout(() => {
                trail.remove();
            }, 2000);
        }
    }

    // Stats Counter Animation
    initStatsCounter() {
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    this.animateCounters();
                    observer.unobserve(entry.target);
                }
            });
        });

        const statsSection = document.querySelector('#stats');
        if (statsSection) {
            observer.observe(statsSection);
        }
    }

    animateCounters() {
        const counters = document.querySelectorAll('.stat-number');
        
        counters.forEach(counter => {
            const target = parseInt(counter.getAttribute('data-count'));
            const duration = 3000;
            const startTime = performance.now();
            
            const animate = (currentTime) => {
                const elapsed = currentTime - startTime;
                const progress = Math.min(elapsed / duration, 1);
                
                // Easing function (ease-out)
                const easeOut = 1 - Math.pow(1 - progress, 3);
                const current = Math.floor(target * easeOut);
                
                counter.textContent = current;
                
                if (progress < 1) {
                    requestAnimationFrame(animate);
                }
            };
            
            requestAnimationFrame(animate);
        });
    }

    // Performance Optimizations
    initPerformanceOptimizations() {
        // Lazy load images
        this.initLazyLoading();
        
        // Debounce resize events
        this.initResizeHandler();
        
        // Optimize animations
        this.optimizeAnimations();
    }

    initLazyLoading() {
        const images = document.querySelectorAll('img[data-src]');
        
        const imageObserver = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src;
                    img.classList.remove('lazy');
                    imageObserver.unobserve(img);
                }
            });
        });

        images.forEach(img => imageObserver.observe(img));
    }

    initResizeHandler() {
        let resizeTimeout;
        
        window.addEventListener('resize', () => {
            clearTimeout(resizeTimeout);
            resizeTimeout = setTimeout(() => {
                this.handleResize();
            }, 250);
        });
    }

    handleResize() {
        // Recalculate particle positions
        this.recalculateParticles();
        
        // Update responsive elements
        this.updateResponsiveElements();
    }

    recalculateParticles() {
        const particles = document.querySelectorAll('.particle');
        particles.forEach(particle => {
            const newLeft = Math.random() * 100;
            particle.style.left = newLeft + '%';
        });
    }

    updateResponsiveElements() {
        const windowWidth = window.innerWidth;
        
        if (windowWidth < 768) {
            document.body.classList.add('mobile-view');
        } else {
            document.body.classList.remove('mobile-view');
        }
    }

    optimizeAnimations() {
        // Use transform instead of changing layout properties
        const animatedElements = document.querySelectorAll('.feature-card, .stat-item');
        animatedElements.forEach(element => {
            element.style.willChange = 'transform';
        });
    }

    // Accessibility Features
    initAccessibilityFeatures() {
        // Keyboard navigation
        this.initKeyboardNavigation();
        
        // Reduced motion support
        this.initReducedMotion();
        
        // High contrast support
        this.initHighContrast();
    }

    initKeyboardNavigation() {
        document.addEventListener('keydown', (event) => {
            if (event.key === 'Tab') {
                document.body.classList.add('keyboard-navigation');
            }
        });

        document.addEventListener('mousedown', () => {
            document.body.classList.remove('keyboard-navigation');
        });
    }

    initReducedMotion() {
        if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
            document.body.classList.add('reduced-motion');
            
            // Disable animations
            const style = document.createElement('style');
            style.textContent = `
                *, *::before, *::after {
                    animation-duration: 0.01ms !important;
                    animation-iteration-count: 1 !important;
                    transition-duration: 0.01ms !important;
                }
            `;
            document.head.appendChild(style);
        }
    }

    initHighContrast() {
        if (window.matchMedia('(prefers-contrast: high)').matches) {
            document.body.classList.add('high-contrast');
        }
    }
}

// CSS for ripple effect
const rippleCSS = `
    @keyframes ripple {
        to {
            transform: scale(4);
            opacity: 0;
        }
    }
`;

// Add CSS to document
const style = document.createElement('style');
style.textContent = rippleCSS;
document.head.appendChild(style);

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new AdvancedHomePage();
});

// Export for module usage
if (typeof module !== 'undefined' && module.exports) {
    module.exports = AdvancedHomePage;
}

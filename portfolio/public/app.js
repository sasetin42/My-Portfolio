/* ===========================
   Navigation
   =========================== */
const navbar = document.getElementById('navbar');
const hamburger = document.getElementById('hamburger');
const navLinks = document.getElementById('nav-links');
const navLinkItems = document.querySelectorAll('.nav-link');

// Hamburger toggle
hamburger.addEventListener('click', () => {
  const isOpen = navLinks.classList.toggle('open');
  hamburger.classList.toggle('open', isOpen);
  hamburger.setAttribute('aria-expanded', isOpen);
});

// Close menu when a nav link is clicked
navLinkItems.forEach(link => {
  link.addEventListener('click', () => {
    navLinks.classList.remove('open');
    hamburger.classList.remove('open');
    hamburger.setAttribute('aria-expanded', 'false');
  });
});

// Navbar scroll effect
window.addEventListener('scroll', () => {
  navbar.classList.toggle('scrolled', window.scrollY > 20);
  updateActiveNavLink();
});

// Active nav link based on scroll position
function updateActiveNavLink() {
  const sections = document.querySelectorAll('section[id]');
  const scrollY = window.pageYOffset + 100;

  sections.forEach(section => {
    const top = section.offsetTop;
    const height = section.offsetHeight;
    const id = section.getAttribute('id');
    const link = document.querySelector(`.nav-link[data-section="${id}"]`);

    if (link) {
      link.classList.toggle('active', scrollY >= top && scrollY < top + height);
    }
  });
}

/* ===========================
   Role Cycle Animation
   =========================== */
const roles = [
  'web applications',
  'mobile apps',
  'backend APIs',
  'cloud solutions',
  'digital experiences'
];

let roleIndex = 0;
let charIndex = 0;
let isDeleting = false;
const roleEl = document.getElementById('role-cycle');

function typeRole() {
  const current = roles[roleIndex];

  if (isDeleting) {
    charIndex--;
  } else {
    charIndex++;
  }

  roleEl.textContent = current.slice(0, charIndex);

  let delay = isDeleting ? 60 : 100;

  if (!isDeleting && charIndex === current.length) {
    delay = 2000;
    isDeleting = true;
  } else if (isDeleting && charIndex === 0) {
    isDeleting = false;
    roleIndex = (roleIndex + 1) % roles.length;
    delay = 400;
  }

  setTimeout(typeRole, delay);
}

setTimeout(typeRole, 1000);

/* ===========================
   Scroll Animations (Intersection Observer)
   =========================== */
const fadeElements = document.querySelectorAll('.section-header, .about-content, .about-cards, .skill-category, .project-card, .timeline-item, .contact-info, .contact-form, .info-card');

fadeElements.forEach(el => el.classList.add('fade-in'));

const observerOptions = {
  threshold: 0.1,
  rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver((entries) => {
  entries.forEach((entry, i) => {
    if (entry.isIntersecting) {
      setTimeout(() => {
        entry.target.classList.add('visible');
      }, i * 60);
      observer.unobserve(entry.target);
    }
  });
}, observerOptions);

fadeElements.forEach(el => observer.observe(el));

/* ===========================
   Skill Bar Animation
   =========================== */
const skillFills = document.querySelectorAll('.skill-fill');

const skillObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      const fill = entry.target;
      const width = fill.getAttribute('data-width');
      fill.style.width = width + '%';
      skillObserver.unobserve(fill);
    }
  });
}, { threshold: 0.3 });

skillFills.forEach(fill => skillObserver.observe(fill));

/* ===========================
   Project Filtering
   =========================== */
const filterBtns = document.querySelectorAll('.filter-btn');
const projectCards = document.querySelectorAll('.project-card');

filterBtns.forEach(btn => {
  btn.addEventListener('click', () => {
    filterBtns.forEach(b => b.classList.remove('active'));
    btn.classList.add('active');

    const filter = btn.getAttribute('data-filter');

    projectCards.forEach(card => {
      const category = card.getAttribute('data-category');
      const show = filter === 'all' || category === filter;

      if (show) {
        card.style.display = '';
        card.classList.remove('hidden-card');
      } else {
        card.classList.add('hidden-card');
        setTimeout(() => {
          if (card.classList.contains('hidden-card')) {
            card.style.display = 'none';
          }
        }, 300);
      }
    });
  });
});

/* ===========================
   Contact Form
   =========================== */
const contactForm = document.getElementById('contact-form');
const submitBtn = document.getElementById('submit-btn');
const btnText = document.getElementById('btn-text');
const btnSpinner = document.getElementById('btn-spinner');
const formSuccess = document.getElementById('form-success');

function validateField(id, errorId, message, validator) {
  const field = document.getElementById(id);
  const error = document.getElementById(errorId);
  const isValid = validator(field.value.trim());

  error.textContent = isValid ? '' : message;
  field.style.borderColor = isValid ? '' : '#ef4444';
  return isValid;
}

function validateEmail(value) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value);
}

contactForm.addEventListener('submit', (e) => {
  e.preventDefault();

  const validName = validateField('name', 'name-error', 'Please enter your full name.', v => v.length >= 2);
  const validEmail = validateField('email', 'email-error', 'Please enter a valid email address.', validateEmail);
  const validSubject = validateField('subject', 'subject-error', 'Please enter a subject.', v => v.length >= 3);
  const validMessage = validateField('message', 'message-error', 'Message must be at least 20 characters.', v => v.length >= 20);

  if (!validName || !validEmail || !validSubject || !validMessage) return;

  // Simulate form submission
  submitBtn.disabled = true;
  btnText.textContent = 'Sending...';
  btnSpinner.classList.remove('hidden');

  setTimeout(() => {
    submitBtn.disabled = false;
    btnText.textContent = 'Send Message';
    btnSpinner.classList.add('hidden');
    formSuccess.classList.remove('hidden');
    contactForm.reset();

    setTimeout(() => {
      formSuccess.classList.add('hidden');
    }, 5000);
  }, 1800);
});

// Live validation clear on input
['name', 'email', 'subject', 'message'].forEach(id => {
  const field = document.getElementById(id);
  const error = document.getElementById(id + '-error');
  field.addEventListener('input', () => {
    error.textContent = '';
    field.style.borderColor = '';
  });
});

/* ===========================
   Smooth scroll for anchor links
   =========================== */
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
  anchor.addEventListener('click', (e) => {
    const target = document.querySelector(anchor.getAttribute('href'));
    if (target) {
      e.preventDefault();
      const offset = parseInt(getComputedStyle(document.documentElement).getPropertyValue('--nav-height')) || 70;
      const top = target.getBoundingClientRect().top + window.pageYOffset - offset;
      window.scrollTo({ top, behavior: 'smooth' });
    }
  });
});

/* ===========================
   Initialize
   =========================== */
updateActiveNavLink();
console.log('Portfolio loaded successfully!');

/* ================================================
   AMAR GARI — Global JavaScript
   Navigation, Accordion, Tabs, Modal, Quiz
   ================================================ */

// ── Navbar Scroll Effect ──
const navbar = document.getElementById('navbar');
const navMain = document.querySelector('.nav-main');

if (navbar) {
  window.addEventListener('scroll', () => {
    if (window.scrollY > 80) {
      navMain?.classList.add('scrolled');
    } else {
      navMain?.classList.remove('scrolled');
    }
  });
}

// ── Mobile Hamburger ──
const hamburger = document.querySelector('.hamburger');
const mobileNav = document.querySelector('.mobile-nav');

if (hamburger && mobileNav) {
  hamburger.addEventListener('click', () => {
    hamburger.classList.toggle('open');
    mobileNav.classList.toggle('open');
  });
  // Close on outside click
  document.addEventListener('click', (e) => {
    if (!hamburger.contains(e.target) && !mobileNav.contains(e.target)) {
      hamburger.classList.remove('open');
      mobileNav.classList.remove('open');
    }
  });
}

// ── Accordion ──
document.querySelectorAll('.accordion-btn').forEach(btn => {
  btn.addEventListener('click', () => {
    const item = btn.closest('.accordion-item');
    const isOpen = item.classList.contains('open');
    // Close all
    document.querySelectorAll('.accordion-item.open').forEach(i => i.classList.remove('open'));
    if (!isOpen) item.classList.add('open');
  });
});

// ── Tabs ──
document.querySelectorAll('.tab-btn').forEach(btn => {
  btn.addEventListener('click', () => {
    const tabGroup = btn.closest('[data-tabs]') || btn.parentElement.parentElement;
    const targetId = btn.getAttribute('data-tab');
    // Deactivate all in group
    const allBtns = btn.closest('.tabs').querySelectorAll('.tab-btn');
    allBtns.forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
    // Show target panel
    document.querySelectorAll('.tab-panel').forEach(p => p.classList.remove('active'));
    const panel = document.getElementById(targetId);
    if (panel) panel.classList.add('active');
  });
});

// ── Modal ──
function openModal(id) {
  const modal = document.getElementById(id);
  if (modal) {
    modal.classList.add('active');
    document.body.style.overflow = 'hidden';
  }
}
function closeModal(id) {
  const modal = document.getElementById(id);
  if (modal) {
    modal.classList.remove('active');
    document.body.style.overflow = '';
  }
}
document.querySelectorAll('[data-modal-open]').forEach(btn => {
  btn.addEventListener('click', () => openModal(btn.getAttribute('data-modal-open')));
});
document.querySelectorAll('[data-modal-close]').forEach(btn => {
  btn.addEventListener('click', () => closeModal(btn.getAttribute('data-modal-close')));
});
document.querySelectorAll('.modal-overlay').forEach(overlay => {
  overlay.addEventListener('click', (e) => {
    if (e.target === overlay) {
      overlay.classList.remove('active');
      document.body.style.overflow = '';
    }
  });
});

// ── Sidebar Toggle (Dashboard) ──
const sidebarToggle = document.querySelector('.sidebar-toggle-btn');
const sidebar = document.querySelector('.sidebar');
const sidebarOverlay = document.querySelector('.sidebar-overlay');

if (sidebarToggle && sidebar) {
  sidebarToggle.addEventListener('click', () => {
    sidebar.classList.toggle('open');
    sidebarOverlay?.classList.toggle('active');
  });
  sidebarOverlay?.addEventListener('click', () => {
    sidebar.classList.remove('open');
    sidebarOverlay.classList.remove('active');
  });
}

// ── Counter Animation ──
function animateCounter(el) {
  const target = parseInt(el.getAttribute('data-target') || el.textContent.replace(/[^0-9]/g, ''));
  const suffix = el.textContent.replace(/[0-9]/g, '').trim();
  let current = 0;
  const duration = 2000;
  const step = Math.ceil(target / (duration / 16));
  const timer = setInterval(() => {
    current = Math.min(current + step, target);
    el.textContent = current.toLocaleString() + suffix;
    if (current >= target) clearInterval(timer);
  }, 16);
}

// Intersection Observer for counters
const counterObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting && !entry.target.classList.contains('counted')) {
      entry.target.classList.add('counted');
      animateCounter(entry.target);
    }
  });
}, { threshold: 0.5 });

document.querySelectorAll('.stats-value, .counter').forEach(el => {
  el.setAttribute('data-target', el.textContent.replace(/[^0-9]/g, ''));
  counterObserver.observe(el);
});

// ── Scroll Reveal Animation ──
const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.style.opacity = '1';
      entry.target.style.transform = 'translateY(0)';
    }
  });
}, { threshold: 0.1 });

document.querySelectorAll('.glass-card, .course-card, .why-card, .service-card, .step-card').forEach(el => {
  el.style.opacity = '0';
  el.style.transform = 'translateY(20px)';
  el.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
  revealObserver.observe(el);
});

// ── Image Preview Upload ──
document.querySelectorAll('input[type="file"].img-upload').forEach(input => {
  input.addEventListener('change', (e) => {
    const file = e.target.files[0];
    if (!file) return;
    const previewId = input.getAttribute('data-preview');
    const preview = document.getElementById(previewId);
    if (preview) {
      const reader = new FileReader();
      reader.onload = (ev) => {
        preview.src = ev.target.result;
      };
      reader.readAsDataURL(file);
    }
  });
});

// ── Quiz Logic ──
let quizState = {
  currentQ: 0,
  answers: [],
  timer: null,
  timeLeft: 0
};

function initQuiz(questions, timeMinutes) {
  quizState.currentQ = 0;
  quizState.answers = new Array(questions.length).fill(null);
  quizState.timeLeft = timeMinutes * 60;
  renderQuestion(questions);
  startTimer();
}

function renderQuestion(questions) {
  const q = questions[quizState.currentQ];
  if (!q) return;
  document.querySelector('.quiz-question').textContent = `${quizState.currentQ + 1}. ${q.text}`;
  const optionsEl = document.querySelector('.quiz-options');
  if (!optionsEl) return;
  const letters = ['A', 'B', 'C', 'D'];
  optionsEl.innerHTML = q.options.map((opt, i) => `
    <div class="quiz-option ${quizState.answers[quizState.currentQ] === i ? 'selected' : ''}" 
         onclick="selectOption(${i})">
      <span class="quiz-option-letter">${letters[i]}</span>
      ${opt}
    </div>
  `).join('');
  const total = questions.length;
  document.querySelector('.quiz-progress-fill').style.width = `${((quizState.currentQ + 1) / total) * 100}%`;
  document.querySelector('.quiz-q-counter').textContent = `${quizState.currentQ + 1} / ${total}`;
}

function selectOption(idx) {
  quizState.answers[quizState.currentQ] = idx;
  document.querySelectorAll('.quiz-option').forEach((el, i) => {
    el.classList.toggle('selected', i === idx);
    el.querySelector('.quiz-option-letter').style.background = i === idx ? 'var(--yellow)' : '';
  });
}

function startTimer() {
  const timerEl = document.querySelector('.quiz-timer');
  if (!timerEl) return;
  clearInterval(quizState.timer);
  quizState.timer = setInterval(() => {
    quizState.timeLeft--;
    const m = Math.floor(quizState.timeLeft / 60).toString().padStart(2, '0');
    const s = (quizState.timeLeft % 60).toString().padStart(2, '0');
    timerEl.textContent = `${m}:${s}`;
    if (quizState.timeLeft <= 0) {
      clearInterval(quizState.timer);
    }
  }, 1000);
}

// ── Search & Filter (Courses/Blog) ──
const searchInput = document.querySelector('.search-input');
const filterCards = document.querySelectorAll('[data-searchable]');
if (searchInput) {
  searchInput.addEventListener('input', () => {
    const q = searchInput.value.toLowerCase();
    filterCards.forEach(card => {
      const text = card.textContent.toLowerCase();
      card.style.display = text.includes(q) ? '' : 'none';
    });
  });
}

// ── Role Switch on Login ──
document.querySelectorAll('.role-btn').forEach(btn => {
  btn.addEventListener('click', () => {
    document.querySelectorAll('.role-btn').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
  });
});

// ── Login Form ──
const loginForm = document.getElementById('loginForm');
if (loginForm) {
  loginForm.addEventListener('submit', (e) => {
    e.preventDefault();
    const role = document.querySelector('.role-btn.active')?.getAttribute('data-role') || 'student';
    const redirectMap = {
      admin:   'admin/dashboard.html',
      student: 'student/dashboard.html',
      branch:  'branch/dashboard.html'
    };
    window.location.href = redirectMap[role] || 'student/dashboard.html';
  });
}

// ── Certificate Verification ──
const certForm = document.getElementById('certVerifyForm');
if (certForm) {
  certForm.addEventListener('submit', (e) => {
    e.preventDefault();
    const result = document.querySelector('.cert-result');
    if (result) {
      result.classList.add('show');
    }
  });
}

// ── Smooth Scroll for anchor links ──
document.querySelectorAll('a[href^="#"]').forEach(a => {
  a.addEventListener('click', (e) => {
    const id = a.getAttribute('href').slice(1);
    const el = document.getElementById(id);
    if (el) {
      e.preventDefault();
      el.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  });
});

// ── Chart Bars Animation ──
const chartBars = document.querySelectorAll('.chart-bar');
if (chartBars.length > 0) {
  const heights = [45, 70, 55, 85, 65, 90, 72, 80, 60, 75, 88, 95];
  chartBars.forEach((bar, i) => {
    bar.style.height = '4px';
    setTimeout(() => {
      bar.style.height = `${heights[i % heights.length]}%`;
    }, i * 80 + 200);
  });
}

// ── Admin Image Section Filter ──
const sectionFilter = document.getElementById('sectionFilter');
const imgRows = document.querySelectorAll('.img-manage-row[data-section]');
if (sectionFilter) {
  sectionFilter.addEventListener('change', () => {
    const val = sectionFilter.value;
    imgRows.forEach(row => {
      row.style.display = (val === 'all' || row.getAttribute('data-section') === val) ? '' : 'none';
    });
  });
}

// ── Notification on page load ──
window.addEventListener('load', () => {
  // Trigger chart bar animation
  document.querySelectorAll('.chart-bar').forEach((bar, i) => {
    const heights = [45, 70, 55, 85, 65, 90, 72, 80, 60, 75, 88, 95];
    setTimeout(() => {
      bar.style.height = `${heights[i % heights.length]}%`;
    }, i * 60 + 400);
  });
});

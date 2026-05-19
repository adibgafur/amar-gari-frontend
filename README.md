# Amar Gari — Driving Training Institute Website

## 🚗 Project Overview

Complete UI design system for **Amar Gari** — a professional driving training institute in Bangladesh. Built using the **Stitch MCP design system** with Tailwind CSS, liquid glass aesthetic, and yellow/black branding.

---

## 📁 Project Structure

```
G:\New business\
├── index.html              ← Home page
├── about.html              ← About page
├── courses.html            ← Course listing
├── course-details.html     ← Course detail page
├── apply.html              ← Course application form
├── license-services.html   ← License services
├── ebooks.html             ← E-books listing
├── blog.html               ← Blog listing
├── blog-details.html       ← Blog article
├── contact.html            ← Contact page
├── login.html              ← Login (Student/Manager/Admin)
├── certificate-verify.html ← Certificate verification
├── payment-pending.html    ← Payment pending
├── payment-success.html    ← Payment success
├── payment-failed.html     ← Payment failed
│
├── admin/
│   ├── dashboard.html      ← Admin overview
│   ├── admissions.html     ← Student admissions
│   ├── branches.html       ← Branch management
│   ├── courses.html        ← Course management
│   ├── payments.html       ← Payment tracking
│   ├── ebooks.html         ← E-book management
│   ├── quiz.html           ← Quiz management
│   ├── certificates.html   ← Certificate management
│   ├── website-images.html ← Dynamic image management
│   ├── reports.html        ← Analytics & reports
│   ├── role-permissions.html ← Role permissions
│   └── settings.html       ← System settings
│
├── student/
│   ├── dashboard.html      ← Student overview
│   ├── my-courses.html     ← My enrolled courses
│   ├── course-progress.html ← Course progress
│   ├── schedule.html       ← Session schedule
│   ├── payments.html       ← Payment history
│   ├── exam.html           ← MCQ online exam
│   ├── certificate.html    ← My certificates
│   └── profile.html        ← Profile settings
│
├── branch/
│   ├── dashboard.html      ← Branch manager overview
│   ├── dashboard-uttara.html ← Branch-specific view
│   ├── students.html       ← Branch students
│   ├── schedule.html       ← Branch schedule
│   ├── payments.html       ← Branch payments
│   ├── discounts.html      ← Discount management
│   ├── monthly-report.html ← Monthly reports
│   └── fleet-instructors.html ← Fleet & instructors
│
└── assets/
    ├── logo.png            ← Amar Gari logo
    └── images/
        ├── hero-banner.png
        ├── about-instructor.png
        ├── course-training.png
        ├── license-service.png
        ├── video-thumbnail.png
        └── ebook-cover.png
```

---

## 🎨 Design System

| Property | Value |
|---|---|
| **Primary Yellow** | `#FFD700` (primary-container) |
| **Dark Text on Yellow** | `#705E00` (on-primary-container) |
| **Background** | `#131313` |
| **Surface** | `#131313` |
| **Text** | `#E4E2E1` |
| **Muted Text** | `#D0C6AB` |
| **Headline Font** | Sora |
| **Body Font** | Hanken Grotesk |
| **Icons** | Material Symbols Outlined |
| **Framework** | Tailwind CSS (CDN) |

---

## 🔑 Login Credentials (Demo)

| Role | Redirects To |
|---|---|
| **Student** | `/student/dashboard.html` |
| **Branch Manager** | `/branch/dashboard.html` |
| **Admin** | `/admin/dashboard.html` |

---

## 🚀 How to Open

Simply open `index.html` in any modern browser (Chrome, Firefox, Edge).
No server or build step required — everything runs from static files.

---

## 📱 Responsive Breakpoints

- **Mobile**: < 768px — hamburger nav, stacked layout, bottom nav bar
- **Tablet**: 768px–1024px — 2-col layouts, collapsible sidebar
- **Desktop**: > 1024px — full sidebar, multi-column layouts

---

## 💳 Payment Notes

- Online payment gateway (bKash) UI is **ready but disabled**
- All payment flows are designed for future bKash integration
- Manual payment submission is fully functional in UI

---

*Built with Stitch MCP design system — Liquid Glass Aesthetic — Yellow & Black Brand*

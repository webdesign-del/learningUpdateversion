# Learning Management System (LMS) - Technical Documentation

## Table of Contents

1. [Project Overview](#project-overview)
2. [Technology Stack](#technology-stack)
3. [Directory Structure](#directory-structure)
4. [Main Features & Pages](#main-features--pages)
5. [Routing Overview](#routing-overview)
6. [Frontend Structure](#frontend-structure)
7. [Backend Structure](#backend-structure)
8. [Database](#database)
9. [Customization Guidelines](#customization-guidelines)
10. [Deployment & Environment](#deployment--environment)
11. [Appendix: Key Files](#appendix-key-files)

---

## 1. Project Overview

This project is a Learning Management System (LMS) built with Laravel. It supports user registration, authentication (including OTP), course management, instructor and student roles, payment integration, and more.

---

## 2. Technology Stack

- **Backend:** PHP (Laravel Framework)
- **Frontend:** Blade Templates, Bootstrap, jQuery, CSS
- **Database:** MySQL
- **Other:** Composer (PHP dependencies), NPM/Yarn (JS/CSS assets), Artisan CLI

---

## 3. Directory Structure (Key Folders)

```
app/
  Console/Commands/         # Custom Artisan commands
  Events/                   # Event classes
  Exports/                  # Data export classes
  Helper/                   # Helper functions
  Http/
    Controllers/            # All controllers (Admin, Auth, API, etc.)
    Middleware/             # HTTP middleware
    Requests/               # Form request validation
    Services/               # Service classes (Email, Payment, etc.)
  Imports/                  # Data import classes
  Jobs/                     # Queued jobs
  Mail/                     # Mailable classes
  Models/                   # Eloquent models
  Providers/                # Service providers
  Traits/                   # Reusable traits
  View/Components/          # Blade components

resources/
  views/
    frontend/               # All frontend Blade templates
    admin/                  # Admin panel views
    auth/                   # Authentication views
    layouts/                # Layouts and partials
  js/                       # JS assets
  css/                      # CSS assets

public/
  frontend/assets/          # Compiled frontend assets (CSS, JS, images)
  uploads_demo/             # Uploaded files

routes/
  web.php                   # Web routes
  api.php                   # API routes

config/                     # Configuration files
database/                   # Migrations, seeders, factories
```

---

## 4. Main Features & Pages

| Page/Feature         | Blade File Location                                 | Description                        |
|----------------------|-----------------------------------------------------|------------------------------------|
| Home Page            | `resources/views/frontend/home/home.blade.php`      | Main landing page                  |
| About Page           | `resources/views/frontend/about.blade.php`          | About the platform                 |
| Contact Page         | `resources/views/frontend/contact.blade.php`        | Contact form and info              |
| FAQ Page             | `resources/views/frontend/faq.blade.php`            | Frequently asked questions         |
| Course List          | `resources/views/frontend/course/course-list.blade.php` | All courses                        |
| Course Details       | `resources/views/frontend/course/course-details.blade.php` | Course detail page                 |
| Blog                 | `resources/views/frontend/blog/blogs.blade.php`     | Blog listing                       |
| Blog Details         | `resources/views/frontend/blog/blog-details.blade.php` | Blog post details                  |
| Register/Sign Up     | `resources/views/auth/sign-up.blade.php`            | User registration                  |
| Login                | `resources/views/auth/login.blade.php`              | User login                         |
| OTP Login            | `resources/views/auth/otp-login.blade.php`          | Login via SMS OTP                  |
| OTP Verify           | `resources/views/auth/otp-verify.blade.php`         | OTP verification                   |
| Forgot Password      | `resources/views/auth/forgot.blade.php`             | Password reset request             |
| Certificate Verify   | `resources/views/frontend/certificate_verify.blade.php` | Certificate verification           |
| User Profile         | `resources/views/frontend/user-details.blade.php`   | User profile page                  |
| Thank You Pages      | `resources/views/frontend/thankyou.blade.php`       | Post-purchase/registration thanks  |

---

## 5. Routing Overview

- **Web routes:** Defined in `routes/web.php`
  - Handles all main site, authentication, OTP, payment, and certificate routes.
- **API routes:** Defined in `routes/api.php`
  - For RESTful API endpoints (not detailed here).

**Example Route Definitions:**
```php
Route::get('/otp-login', [OtpLoginController::class, 'showOtpLoginForm'])->name('otp.login');
Route::get('/home', [HomeController::class, 'index'])->name('home');
Route::get('/about', function() { return view('frontend.about'); })->name('about');
```

---

## 6. Frontend Structure

- **Layout:** `resources/views/frontend/layouts/app.blade.php`
- **Navbar:** `resources/views/frontend/layouts/navbar.blade.php`
- **Footer:** `resources/views/frontend/layouts/footer.blade.php`
- **CSS:** `public/frontend/assets/css/style.css`, `extra.css`, `responsive.css`
- **JS:** `public/frontend/assets/js/`

**Customization:**  
Edit the Blade files for UI changes. Use the CSS files for styling.  
**Do not** remove or alter dynamic PHP/Blade logic unless you know its purpose.

---

## 7. Backend Structure

- **Controllers:** Handle business logic, located in `app/Http/Controllers/`
- **Models:** Eloquent ORM models in `app/Models/`
- **Requests:** Form validation in `app/Http/Requests/`
- **Services:** Email, payment, OTP, etc. in `app/Http/Services/`
- **Events/Jobs/Mail:** For asynchronous tasks, notifications, and emails

---

## 8. Database

- **Migrations:** `database/migrations/` (users, courses, payments, etc.)
- **Seeders:** `database/seeders/`
- **Factories:** `database/factories/`

---

## 9. Customization Guidelines

- **UI:** Edit Blade files in `resources/views/frontend/`
- **Functionality:** Update controllers/services, but keep route names and data structure consistent
- **Assets:** Place images, CSS, JS in `public/frontend/assets/`
- **Environment:** Configure `.env` for DB, mail, and other settings

---

## 10. Deployment & Environment

- **Environment Variables:** `.env` file in project root
- **Composer:** `composer install` for PHP dependencies
- **NPM/Yarn:** `npm install && npm run dev` for JS/CSS assets
- **Artisan:** Use `php artisan` for migrations, cache, etc.
- **Web Server:** Point document root to `/public`

---

## 11. Appendix: Key Files

| File/Folder                                 | Purpose                                 |
|----------------------------------------------|-----------------------------------------|
| `routes/web.php`                            | Main web routes                         |
| `app/Http/Controllers/`                     | All controllers                         |
| `resources/views/frontend/`                  | All frontend Blade templates            |
| `public/frontend/assets/`                    | All static assets (CSS, JS, images)     |
| `config/`                                   | Application configuration               |
| `database/migrations/`                       | Database schema                         |

---

**For further customization or development, always back up your files and test changes in a development environment first.**

If you need a more detailed breakdown of any section (e.g., database schema, API endpoints, or a specific feature), see the codebase or contact the maintainer.

| **Color Use**                                                                              | **Hex Code** | **RGB**        | **Pantone**   | **CMYK**       |
| ------------------------------------------------------------------------------------------ | ------------ | -------------- | ------------- | -------------- |
| **Primary Pink** (likely for main call-to-action buttons like "Book Now" or "Get Started") | `#d45276`    | `212, 82, 118` | Pantone 702 C | 14c 83m 36y 0k |
| **Primary Blue** (used for secondary buttons or accents)                                   | `#3e73b9`    | `62, 115, 185` | Pantone 660 C | 79c 53m 0y 0k  |
| **Dark Grey (optional for neutral buttons)**                                               | `#414042`    | `65, 64, 66`   | Pantone 446 C | 0c 0m 0y 90k   |

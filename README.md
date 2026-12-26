# Burjo Tama — Sales & Expense Management System

Burjo Tama is an Indonesian-language web app developed as a capstone for the Software Engineering (Rekayasa Perangkat Lunak) course. The assignment called for applying software engineering stages to an organizational problem and producing a software application and a scientific article. After observing the area around the university campus, the project selected Kantin Burjo Tama as its case study.

The project addressed the need for a single place to record daily sales and spending on essential supplies, calculate profit, and look up past records. It was designed to help canteen administrators review daily results without calculating profit by hand.

## Features and workflow

1. Sign in with an existing account to open the finance dashboard.
2. Enter a date, daily cost of goods (HPP), and gross sales (omzet). The app stores profit as gross sales minus HPP and recalculates it when an entry is edited.
3. Review entries in the paginated history, ordered newest first. Edit or delete records from the history.
4. Use the dashboard to compare sales and costs by date and see totals for sales, costs, and profit across all entries. The app displays amounts in Indonesian rupiah (IDR).

## Technology

- PHP 8.2+ and Laravel 12 for routing, session-based sign-in, validation, and database access through Eloquent.
- MySQL in the example environment, with Laravel migrations for the database schema.
- Blade templates, Bootstrap 5.3 for the interface, and Chart.js for the dashboard. The finance views load Bootstrap and Chart.js from a CDN. The repository also includes Vite and Tailwind tooling.

## Scope

The application records daily totals in a shared finance history. Itemized sales and purchases, inventory tracking, exports, and role management are outside the current scope.

## Local setup

Use PHP 8.2 or later with the PDO MySQL extension, Composer, and a local MySQL server. Copy `.env.example` to `.env`, create an empty database, and set the `DB_*` values in `.env` for that database. Start with the migrations and a fresh local account.

```sh
composer install
php artisan key:generate
php artisan migrate
php artisan tinker
```

In Tinker, create a local account. Replace the example email and password with values for your local setup, then exit Tinker.

```php
\App\Models\User::create([
    'name' => 'Local Admin',
    'email' => 'admin@example.test',
    'password' => 'replace-with-a-unique-local-password',
]);
```

```sh
php artisan serve
```

Open [the local login page](http://127.0.0.1:8000/login). An internet connection lets the browser load Bootstrap and Chart.js for the interface and chart.

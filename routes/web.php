<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\FinanceController;
use App\Http\Controllers\AuthController;

// ---------------------
// Public Routes (tanpa login)
// ---------------------
Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
Route::post('/login', [AuthController::class, 'doLogin'])->name('login.post');
Route::post('/logout', [AuthController::class, 'doLogout'])->name('logout');

// ---------------------
// Protected Routes (butuh login)
// ---------------------
Route::middleware(['auth.simple'])->group(function () {

    Route::get('/', [FinanceController::class, 'dashboard'])->name('dashboard');

    Route::get('/input', [FinanceController::class, 'create'])->name('input');
    Route::post('/input', [FinanceController::class, 'store'])->name('input.store');

    Route::get('/riwayat', [FinanceController::class, 'index'])->name('riwayat');

    Route::get('/edit/{id}', [FinanceController::class, 'edit'])->name('edit');
    Route::post('/update/{id}', [FinanceController::class, 'update'])->name('update');

    Route::post('/delete/{id}', [FinanceController::class, 'destroy'])->name('delete');
});

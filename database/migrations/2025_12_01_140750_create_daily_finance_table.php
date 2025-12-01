<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('daily_finance', function (Blueprint $table) {
            $table->id();
            $table->date('date');                 // tanggal transaksi
            $table->decimal('hpp', 15, 2);        // modal harian
            $table->decimal('omzet', 15, 2);      // pendapatan kotor
            $table->decimal('profit', 15, 2);     // omzet - hpp
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('daily_finance');
    }
};

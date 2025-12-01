<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\DailyFinance;

class FinanceController extends Controller
{
    // Dashboard (Grafik)
    public function dashboard()
    {
        $data = DailyFinance::orderBy('date', 'ASC')->get();

        // Kirim data ke view
        return view('dashboard', compact('data'));
    }

    // Halaman daftar/riwayat
    public function index()
    {
        // $data = DailyFinance::orderBy('date', 'DESC')->get();
        $data = DailyFinance::orderBy('date','desc')->paginate(10);
        return view('riwayat', compact('data'));
    }

    // Form input
    public function create()
    {
        return view('input');
    }

    // Simpan data
    public function store(Request $request)
    {
        // Validasi
        $request->validate([
            'date' => 'required',
            'hpp' => 'required|numeric',
            'omzet' => 'required|numeric',
        ]);

        // Hitung profit otomatis
        $profit = $request->omzet - $request->hpp;

        // Simpan ke database
        DailyFinance::create([
            'date' => $request->date,
            'hpp' => $request->hpp,
            'omzet' => $request->omzet,
            'profit' => $profit,
        ]);

        return redirect('/riwayat')->with('success', 'Data berhasil disimpan!');
    }

    // Form edit
    public function edit($id)
    {
        $item = DailyFinance::findOrFail($id);
        return view('edit', compact('item'));
    }

    // Update data
    public function update(Request $request, $id)
    {
        $request->validate([
            'date' => 'required',
            'hpp' => 'required|numeric',
            'omzet' => 'required|numeric',
        ]);

        $profit = $request->omzet - $request->hpp;

        DailyFinance::where('id', $id)->update([
            'date' => $request->date,
            'hpp' => $request->hpp,
            'omzet' => $request->omzet,
            'profit' => $profit,
        ]);

        return redirect('/riwayat')->with('success', 'Data berhasil diperbarui!');
    }

    // Hapus data
    public function destroy($id)
    {
        DailyFinance::where('id', $id)->delete();
        return redirect('/riwayat')->with('success', 'Data berhasil dihapus!');
    }
}

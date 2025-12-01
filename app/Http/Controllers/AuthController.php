<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use App\Models\User; // model Users default

class AuthController extends Controller
{
    // tampilkan form login
    public function showLogin()
    {
        return view('login');
    }

    // proses login
    public function doLogin(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required'
        ]);

        $user = User::where('email', $request->email)->first();

        if (!$user) {
            return back()->with('error', 'Email tidak ditemukan')->withInput();
        }

        // user punya kolom password hashed
        if (!Hash::check($request->password, $user->password)) {
            return back()->with('error', 'Kata sandi salah')->withInput();
        }

        // sukses → simpan session sederhana
        session(['user_id' => $user->id, 'username' => $user->name]);

        return redirect()->route('dashboard')->with('success', 'Berhasil login.');
    }

    // logout
    public function doLogout(Request $request)
    {
        $request->session()->forget(['user_id','username']);
        $request->session()->flush();
        return redirect()->route('login')->with('success', 'Anda telah logout.');
    }
}

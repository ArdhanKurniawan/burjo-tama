<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Burjo Tama Finance</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    {{-- Bootstrap --}}
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
            min-height: 100vh;
        }
        .sidebar {
            height: 100vh;
            background: #343a40;
            padding: 20px;
            position: fixed;
            width: 230px;
        }
        .sidebar a {
            color: white;
            display: block;
            margin: 12px 0;
            text-decoration: none;
        }
        .sidebar a:hover {
            text-decoration: underline;
        }
        .main-content {
            margin-left: 230px;
            padding: 28px;
        }
        .card-small { border-radius: 8px; }
    </style>
</head>
<body>

<div class="sidebar">
    <h4 class="text-white">Burjo Tama</h4>
    @if(session('user_id'))
        <p class="text-white small">Hai, {{ session('username') }}</p>
        <a href="{{ route('dashboard') }}">Dashboard</a>
        <a href="{{ route('input') }}">Input Data</a>
        <a href="{{ route('riwayat') }}">Riwayat</a>

        <form action="{{ route('logout') }}" method="POST" style="margin-top:18px;">
            @csrf
            <button type="submit" class="btn btn-sm btn-light">Logout</button>
        </form>
    @else
        <a href="{{ route('login') }}">Login</a>
    @endif
</div>

<div class="main-content">
    {{-- Global alert area (flash messages) --}}
    <div class="container-fluid">
        @if(session('success'))
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                {{ session('success') }}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        @endif

        @if(session('error'))
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                {{ session('error') }}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        @endif
    </div>

    @yield('content')
</div>

{{-- Bootstrap JS --}}
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

@stack('scripts')
</body>
</html>

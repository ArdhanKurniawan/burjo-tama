@extends('layout')

@section('content')
<div class="container-fluid">
    <h2>Input Data Keuangan</h2>

    {{-- Validation errors --}}
    @if($errors->any())
      <div class="alert alert-danger">
        <ul class="mb-0">
          @foreach($errors->all() as $e)
            <li>{{ $e }}</li>
          @endforeach
        </ul>
      </div>
    @endif

    <form action="{{ route('input.store') }}" method="POST" class="mt-3" style="max-width:760px;">
        @csrf

        <div class="mb-3">
            <label class="form-label">Tanggal:</label>
            <input type="date" name="date" class="form-control" value="{{ old('date') }}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Modal (HPP):</label>
            <input type="number" name="hpp" class="form-control" value="{{ old('hpp') }}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Omzet:</label>
            <input type="number" name="omzet" class="form-control" value="{{ old('omzet') }}" required>
        </div>

        <button class="btn btn-primary">Simpan</button>
    </form>
</div>
@endsection

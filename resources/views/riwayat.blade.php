@extends('layout')

@section('content')
<div class="container-fluid">
    <h2>Riwayat Keuangan</h2>

    <div class="card mt-3 p-3" style="overflow:auto;">
        <table class="table table-bordered mb-0">
            <thead class="table-light">
                <tr>
                    <th style="width:160px">Tanggal</th>
                    <th>HPP</th>
                    <th>Omzet</th>
                    <th>Profit</th>
                    <th style="width:160px">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($data as $d)
                <tr>
                    <td>{{ $d->date }}</td>
                    <td>Rp {{ number_format($d->hpp,0,',','.') }}</td>
                    <td>Rp {{ number_format($d->omzet,0,',','.') }}</td>
                    <td>Rp {{ number_format($d->profit,0,',','.') }}</td>
                    <td>
                        <a href="{{ route('edit', $d->id) }}" class="btn btn-warning btn-sm">Edit</a>

                        {{-- Hapus via GET + JS confirm (cepat) --}}
                        <form action="{{ route('delete', $d->id) }}" method="POST" style="display:inline-block;" onsubmit="return confirm('Yakin ingin menghapus data tanggal {{ $d->date }} ?')">
                            @csrf
                            <button type="submit" class="btn btn-danger btn-sm">Hapus</button>
                        </form>
                    </td>
                </tr>
                @empty
                <tr><td colspan="5" class="text-center">Belum ada data.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
@endsection

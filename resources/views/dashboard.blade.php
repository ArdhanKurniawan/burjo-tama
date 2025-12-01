@extends('layout')

@section('content')
<div class="container-fluid">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Dashboard Keuangan</h2>
    </div>

    {{-- Summary cards --}}
    <div class="row mb-4">
      <div class="col-md-4">
        <div class="card card-small p-3">
          <h6 class="mb-1">Total Omzet</h6>
          <h4 class="mb-0">Rp {{ number_format($data->sum('omzet'),0,',','.') }}</h4>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card card-small p-3">
          <h6 class="mb-1">Total HPP</h6>
          <h4 class="mb-0">Rp {{ number_format($data->sum('hpp'),0,',','.') }}</h4>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card card-small p-3">
          <h6 class="mb-1">Total Profit</h6>
          <h4 class="mb-0">Rp {{ number_format($data->sum('profit'),0,',','.') }}</h4>
        </div>
      </div>
    </div>

    {{-- Chart --}}
    <div class="card p-3">
      <canvas id="financeChart" height="120"></canvas>
    </div>
</div>
@endsection

@push('scripts')
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    const rawDates = @json($data->pluck('date'));
    const rawHpp = @json($data->pluck('hpp'));
    const rawOmzet = @json($data->pluck('omzet'));

    // Convert values to numbers just to be safe
    const dates = rawDates;
    const hpp = rawHpp.map(v => Number(v));
    const omzet = rawOmzet.map(v => Number(v));

    const ctx = document.getElementById('financeChart').getContext('2d');

    const rupiahFmt = new Intl.NumberFormat('id-ID', { style: 'currency', currency: 'IDR', maximumFractionDigits: 0 });

    new Chart(ctx, {
        type: 'line',
        data: {
            labels: dates,
            datasets: [
                {
                    label: 'HPP',
                    data: hpp,
                    borderColor: 'rgba(220,53,69,0.9)',
                    backgroundColor: 'rgba(220,53,69,0.05)',
                    tension: 0.2,
                    pointRadius: 4,
                    pointBackgroundColor: 'rgba(220,53,69,1)'
                },
                {
                    label: 'Omzet',
                    data: omzet,
                    borderColor: 'rgba(25,135,84,0.9)',
                    backgroundColor: 'rgba(25,135,84,0.05)',
                    tension: 0.2,
                    pointRadius: 4,
                    pointBackgroundColor: 'rgba(25,135,84,1)'
                }
            ]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { position: 'top' },
                tooltip: {
                    callbacks: {
                        label: function(context) {
                            return context.dataset.label + ': ' + rupiahFmt.format(context.parsed.y);
                        }
                    }
                }
            },
            scales: {
                y: {
                    ticks: {
                        callback: function(value) { return rupiahFmt.format(value); }
                    }
                },
                x: {
                    ticks: { autoSkip: true, maxRotation: 0 }
                }
            }
        }
    });
</script>
@endpush

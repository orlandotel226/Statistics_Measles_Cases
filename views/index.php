<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Measles Statistics in Mexico</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <link rel="stylesheet" href="../assets/css/styles.css">
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-danger px-4">
    <span class="navbar-brand mb-0 h1">📊 Measles Statistics in Mexico</span>
</nav>

<div class="container-fluid">
    <div class="row">

        <!-- SIDEBAR -->
        <div class="col-md-2 bg-light sidebar p-3">
            <h5>Panel</h5>
            <ul class="nav flex-column">
                <li class="nav-item">
                    <a class="nav-link active" href="#">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#">Statistical Reports</a>
                </li>
            </ul>
        </div>

        <!-- PRINCIPAL CONTENT -->
        <div class="col-md-10 p-4">

            <!-- KPI CARDS -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card shadow-sm text-center">
                        <div class="card-body">
                            <h6>Total Confirmed</h6>
                            <h3 id="totalConfirmed">0</h3>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="card shadow-sm text-center">
                        <div class="card-body">
                            <h6>Total Suspected</h6>
                            <h3 id="totalSuspected">0</h3>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="card shadow-sm text-center">
                        <div class="card-body">
                            <h6>State with the Most Cases</h6>
                            <h6 id="GeneralStaff">-</h6>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="card shadow-sm text-center">
                        <div class="card-body">
                            <h6>Peak Date</h6>
                            <h6 id="PeakDate">-</h6>
                        </div>
                    </div>
                </div>
            </div>

            <!-- FILTERS -->
            <div class="card mb-4 shadow-sm">
                <div class="card-body">
                    <div class="row g-3">

                        <div class="col-md-3">
                            <label>State</label>
                            <select id="state" class="form-select">
                                <option value="">All</option>
                            </select>
                        </div>

                        <div class="col-md-3">
                            <label>Start Date</label>
                            <input type="date" id="startDate" class="form-control">
                        </div>

                        <div class="col-md-3">
                            <label>End Date</label>
                            <input type="date" id="endDate" class="form-control">
                        </div>

                        <div class="col-md-3 d-flex align-items-end">
                            <button id="btnFilter" class="btn btn-danger w-100">
                                Filter
                            </button>
                        </div>

                    </div>
                </div>
            </div>

            <!-- GRAPHICS -->
            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="card shadow-sm p-3">
                        <h6>Cases by Date</h6>
                        <canvas id="lineChart"></canvas>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="card shadow-sm p-3">
                        <h6>Cases by State</h6>
                        <canvas id="barChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- TABLE -->
            <div class="card shadow-sm">
                <div class="card-body">
                    <h6>Record Details</h6>
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>State</th>
                                <th>Date</th>
                                <th>Confirmed</th>
                                <th>Suspected</th>
                            </tr>
                        </thead>
                        <tbody id="dataTable">
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script src="../assets/js/main.js"></script>


</body>
</html>
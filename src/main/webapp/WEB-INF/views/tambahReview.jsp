<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <title>Tambah Review | JajanYuk</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f5eecd;
            font-family: 'Poppins', sans-serif;
        }

        /* Navbar dari beranda.jsp */
        .navbar {
            background-color: #f5eecd;
            padding: 12px 0;
        }

        .navbar-brand {
            font-weight: 700;
            color: #3d1d00;
            font-size: 22px;
            margin-right: 30px;
        }

        .nav-link {
            font-weight: 600;
            color: #3d1d00 !important;
            padding: 5px 10px;
        }

        .nav-link:hover {
            color: #9a5c1f !important;
        }

        .search-box {
            position: relative;
            width: 250px;
        }

        .search-box input {
            border-radius: 10px;
            border: none;
            padding-left: 40px;
            height: 36px;
        }

        .search-box .bi-search {
            position: absolute;
            top: 8px;
            left: 12px;
            color: #3d1d00;
            font-size: 18px;
        }

        .dropdown-toggle::after {
            display: none !important;
        }

        .bi-person-circle {
            font-size: 2rem;
            cursor: pointer;
            color: #3d1d00;
        }

        /* FORM REVIEW */
        .review-container {
            margin-top: 50px;
            max-width: 900px;
        }

        .review-label {
            font-size: 18px;
            font-weight: 600;
            color: #3d1d00;
        }

        .rating-box, .review-box {
            border-radius: 10px;
            border: 2px solid #3d1d00;
            background: white;
        }

        .btn-submit {
            background-color: #4e2616;
            color: white;
            font-size: 18px;
            padding: 8px 35px;
            border-radius: 10px;
            border: none;
            font-weight: 600;
            float: right;
        }

        .btn-submit:hover {
            opacity: .85;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg shadow-sm">
    <div class="container">

        <a class="navbar-brand" href="/beranda">JajanYuk</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="/beranda">Beranda</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/AllMenu">All Menu</a>
                </li>
            </ul>

            <div class="d-flex align-items-center">

                <div class="search-box me-3">
                    <i class="bi bi-search"></i>
                    <input type="text" class="form-control" placeholder="Cari makanan...">
                </div>

                <div class="dropdown">
                    <i class="bi bi-person-circle dropdown-toggle" id="profileDropdown" data-bs-toggle="dropdown"></i>

                    <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="profileDropdown">
                        <li><a class="dropdown-item" href="/profile">Profile</a></li>
                        <li><a class="dropdown-item" href="/tambahTempat">Tambahkan Tempat</a></li>
                        <li><a class="dropdown-item" href="/index">Logout</a></li>
                    </ul>
                </div>

            </div>

        </div>

    </div>
</nav>

<!-- CONTENT -->
<div class="container review-container">

    <h3 class="fw-bold mb-4">Review Makanan</h3>

    <form action="/viewMenu" method="post">

        <label class="review-label">Rating Makanan</label>
        <input type="number" min="1" max="5" class="form-control rating-box mb-4" required>

        <label class="review-label">Tulis Ulasan minimal 50 Karakter</label>
        <textarea rows="8" minlength="50" class="form-control review-box mb-4" required></textarea>

        <button type="submit" class="btn-submit">Kirim</button>

    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

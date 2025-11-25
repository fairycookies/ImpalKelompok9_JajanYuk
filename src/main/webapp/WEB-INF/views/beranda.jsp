<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Beranda | JajanYuk</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f5eecd;
            font-family: 'Poppins', sans-serif;
        }

        /* Navbar */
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

        .navbar-nav {
            gap: 15px;
        }

        .nav-link {
            font-weight: 600;
            color: #3d1d00 !important;
            padding: 5px 10px;
            transition: color 0.3s ease;
        }

        .nav-link:hover {
            color: #9a5c1f !important;
        }

        .search-box {
            position: relative;
        }

        .search-box input {
            border-radius: 10px;
            border: none;
            padding-left: 35px;
            height: 36px;
        }

        .search-box .bi-search {
            position: absolute;
            left: 10px;
            top: 9px;
            color: #3d1d00;
        }

        /* Icon dropdown */
        .bi-person-circle {
            font-size: 1.7rem;
            color: #3d1d00;
            margin-left: 15px;
            cursor: pointer;
            transition: 0.3s;
        }

        .bi-person-circle:hover {
            color: #9a5c1f;
        }

        /* Hilangkan panah default Bootstrap */
        .dropdown-toggle::after {
            display: none !important;
        }

        .dropdown-menu {
            border-radius: 8px;
            border: none;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.15);
            font-weight: 500;
            background-color: #fffef5;
            animation: fadeIn 0.2s ease-in-out;
        }

        .dropdown-item:hover {
            background-color: #f5eecd;
            color: #9a5c1f;
        }

        /* Animasi muncul dropdown */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-5px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Hero */
        .hero img {
            width: 100%;
            height: auto;
            border-bottom: 3px solid #3d1d00;
        }

        /* Section Title */
        .section-title {
            font-weight: 700;
            color: #3d1d00;
            margin-top: 2rem;
            border-bottom: 2px solid #3d1d00;
            padding-bottom: 5px;
        }

        /* Menu Card */
        .menu-card {
            background-color: #ffffff;
            border-radius: 10px;
            text-align: center;
            padding: 12px;
            transition: 0.3s;
        }

        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0px 4px 10px rgba(0,0,0,0.15);
        }

        .menu-card img {
            width: 260px; /* fix ukuran sesuai permintaan */
            height: 233px;
            object-fit: cover;
            border-radius: 10px;
            margin: 0 auto;
            display: block;
        }

        .menu-name {
            font-weight: 700;
            margin-top: 10px;
            color: #3d1d00;
        }

        .menu-address {
            font-size: 0.9rem;
            color: #555;
        }

        .arrow-link {
            text-align: right;
            font-size: 1.5rem;
            color: #3d1d00;
            cursor: pointer;
            transition: 0.3s;
        }

        .arrow-link:hover {
            transform: translateX(5px);
            color: #9a5c1f;
        }

        /* Footer */
        footer {
            background-color: #3d1d00;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 3rem;
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="#">JajanYuk</a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="beranda.jsp">Beranda</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AllMenu">AllMenu</a>
                    </li>
                </ul>

                <div class="d-flex align-items-center">
                    <div class="search-box me-2">
                        <i class="bi bi-search"></i>
                        <input type="text" class="form-control" placeholder="Cari makanan...">
                    </div>

                    <!-- Dropdown untuk profil tanpa panah -->
                    <div class="dropdown">
                        <i class="bi bi-person-circle dropdown-toggle" id="profileDropdown" data-bs-toggle="dropdown" aria-expanded="false"></i>
                        <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="profileDropdown">
                            <li><a class="dropdown-item" href="profile">Profile</a></li>
                            <li><a class="dropdown-item" href="tambahTempat">Tambahkan Tempat</a></li>
                            <li><a class="dropdown-item" href="index">Logout</a></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </nav>

    <!-- Hero -->
    <section class="hero">
        <img src="/images/JajanYuk.png" alt="JajanYuk Header">
    </section>

    <div class="container my-5">

        <!-- Best Seller -->
        <h4 class="section-title">Best Seller</h4>
        <div class="row g-4 mt-3">
            <div class="col-md-4">
                <div class="menu-card">
                    <img src="/images/soto.jpg" alt="Soto Pak Odang">
                    <div class="menu-name">Soto Pak Odang</div>
                    <div class="menu-address">Jl. Contoh No. 12, Bandung</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="menu-card">
                    <img src="/images/ayamgeprek.jpg" alt="Ayam Geprek Arjuna">
                    <div class="menu-name">Ayam Geprek Arjuna</div>
                    <div class="menu-address">Jl. Kenangan No. 7, Bandung</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="menu-card">
                    <img src="/images/dimsum.jpg" alt="Dongmoon Dimsum">
                    <div class="menu-name">Dongmoon Dimsum</div>
                    <div class="menu-address">Jl. Bahagia No. 4, Bandung</div>
                </div>
            </div>
        </div>

        <!-- All Category -->
        <div class="d-flex justify-content-between align-items-center mt-5">
            <h4 class="section-title m-0">All Category</h4>
            <a href="AllMenu" class="arrow-link"><i class="bi bi-chevron-right"></i></a>
        </div>

        <div class="row g-4 mt-3 mb-5">
            <div class="col-md-4">
                <div class="menu-card">
                    <img src="/images/nasipadang.jpg" alt="Nasi Padang Palito">
                    <div class="menu-name">Nasi Padang Palito</div>
                    <div class="menu-address">Jl. Merdeka No. 1, Bandung</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="menu-card">
                    <img src="/images/cimolbojot.jpg" alt="Cimol Bojot AA">
                    <div class="menu-name">Cimol Bojot AA</div>
                    <div class="menu-address">Jl. Anggrek No. 5, Bandung</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="menu-card">
                    <img src="/images/Donat.jpg" alt="Pipin Donut">
                    <div class="menu-name">Pipin Donut</div>
                    <div class="menu-address">Jl. Sejahtera No. 8, Bandung</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>© 2025 JajanYuk | All Rights Reserved</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

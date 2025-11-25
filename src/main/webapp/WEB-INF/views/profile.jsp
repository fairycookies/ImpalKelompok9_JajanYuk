<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <title>Profile | JajanYuk</title>

    <!-- Bootstrap -->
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
            padding-left: 35px;
            height: 36px;
        }

        .search-box .bi-search {
            position: absolute;
            top: 9px;
            left: 10px;
            color: #3d1d00;
        }

        .bi-person-circle {
            font-size: 2rem;
            color: #3d1d00;
            cursor: pointer;
        }

        .dropdown-toggle::after {
            display: none !important;
        }

        .dropdown-menu {
            border-radius: 8px;
            border: none;
            background-color: #fffef5;
        }

        /* Profile box */
        .profile-box {
            background-color: #A67B68;
            padding: 30px;
            border-radius: 15px;
        }

        .pfp {
            width: 160px;
            height: 160px;
            border-radius: 50%;
            overflow: hidden;
            background-color: #D9D9D9;
            margin-bottom: 13px;
        }

        .pfp img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        input[type="text"], input[type="password"], input[type="file"] {
            border-radius: 10px;
            border: 2px solid #5D3D31;
            padding: 10px;
            width: 100%;
        }

        .btn-save {
            background-color: #5D3D31;
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 10px;
            float: right;
        }

        /* History */
        .history-title {
            margin-top: 60px;
            margin-bottom: 20px;
            font-weight: 700;
            color: #3d1d00;
        }

        .history-box {
            width: 240px;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            text-align: center;
            border: 1px solid #ddd;
            padding-bottom: 10px;
        }

        .history-box img {
            width: 100%;
            height: 150px;
            object-fit: cover;
        }
    </style>
</head>

<body>

<!-- NAVBAR SAMA SEPERTI BERANDA.JSP -->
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
<!-- END NAVBAR -->

<div class="container mt-4">

    <h3><b>Profile</b></h3>

    <div class="profile-box mt-3">

        <form action="/profileUpdated" method="post" enctype="multipart/form-data">

            <div class="row">

                <!-- FOTO PROFIL -->
                <div class="col-md-4 text-center">
                    <div class="pfp">
                        <img src="/images/defaultPFP.png" alt="Foto Profil">
                    </div>
                    <input type="file" name="photo">
                </div>

                <!-- FORM -->
                <div class="col-md-8">
                    <label>Username</label>
                    <input type="text" name="username" class="mb-3">

                    <label>Full Name</label>
                    <input type="text" name="fullname" class="mb-3">

                    <label>Password Lama</label>
                    <input type="password" name="oldPassword" class="mb-3">

                    <label>Password Baru</label>
                    <input type="password" name="newPassword" class="mb-3">

                    <button class="btn-save" type="submit">Simpan</button>
                </div>

            </div>

        </form>
    </div>

    <h4 class="history-title">Riwayat Menambahkan Tempat</h4>

    <div class="row g-4">

        <div class="col-md-3">
            <a href="/viewMenu" style="text-decoration:none; color:inherit;">
                <div class="history-box">
                    <img src="/images/soto.jpg">
                    <b>Soto Pak Odang</b>
                    <p>Jl. Bla bla bla</p>
                </div>
            </a>
        </div>

        <div class="col-md-3">
            <a href="/viewMenu" style="text-decoration:none; color:inherit;">
                <div class="history-box">
                    <img src="/images/nasikuning.jpg">
                    <b>Nasi Kuning Sukbir</b>
                    <p>Jl. Bla bla bla</p>
                </div>
            </a>
        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>

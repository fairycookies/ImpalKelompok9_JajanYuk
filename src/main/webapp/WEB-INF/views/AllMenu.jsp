<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.net.URLEncoder"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AllMenu | JajanYuk</title>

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

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-5px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Filter section */
        .filter-container {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 30px 0;
        }

        .filter-container label {
            font-weight: 600;
            color: #3d1d00;
        }

        select.form-select {
            width: 120px;
            border-radius: 8px;
        }

        /* Menu Card */
        .menu-card {
            background-color: #ffffff;
            border-radius: 10px;
            text-align: center;
            padding: 12px;
            transition: 0.3s;
            cursor: pointer;
        }

        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0px 4px 10px rgba(0,0,0,0.15);
        }

        .menu-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 10px;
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
                        <a class="nav-link" href="beranda">Beranda</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="All Menu">AllMenu</a>
                    </li>
                </ul>

                <div class="d-flex align-items-center">
                    <div class="search-box me-2">
                        <i class="bi bi-search"></i>
                        <input type="text" class="form-control" placeholder="Cari makanan...">
                    </div>

                    <!-- Dropdown -->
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

    <!-- Container -->
    <div class="container mt-4">
        <div class="filter-container">
            <label for="rating">Filter by:</label>
            <select id="rating" class="form-select">
                <option selected>Rating</option>
                <option value="1">1</option>
                <option value="2">2</option>
                <option value="3">3</option>
                <option value="4">4</option>
                <option value="5">5</option>
            </select>
        </div>

        <div class="row g-4">
            <%
                String[][] menus = {
                    {"Soto Pak Odang", "/images/soto.jpg", "Jl. Contoh No. 12, Bandung"},
                    {"Cimol Bojot AA", "/images/cimolbojot.jpg", "Jl. Anggrek No. 5, Bandung"},
                    {"Dongmoon Dimsum", "/images/dimsum.jpg", "Jl. Bahagia No. 4, Bandung"},
                    {"Nasi Padang Palito", "/images/nasipadang.jpg", "Jl. Merdeka No. 1, Bandung"},
                    {"Risol Mayo", "/images/Risol.jpg", "Jl. Mawar No. 9, Bandung"},
                    {"Bakso Budi", "/images/bakso.jpg", "Jl. Melati No. 3, Bandung"},
                    {"Warteg Podomoro", "/images/warteg.jpg", "Jl. Sukamaju No. 8, Bandung"},
                    {"Ayam Bersih Sukpur", "/images/chicken.jpg", "Jl. Cendana No. 2, Bandung"},
                    {"Seblak Azka", "/images/seblak.jpg", "Jl. Pahlawan No. 6, Bandung"},
                    {"Cireng Isi Bundaran", "/images/cireng.jpg", "Jl. Taman Sari No. 10, Bandung"},
                    {"Ayam Goreng SKB", "/images/ayamgoreng.jpg", "Jl. Riau No. 5, Bandung"},
                    {"Lumintu", "/images/ayamgoreng.jpg", "Jl. Dago No. 22, Bandung"},
                };

                for (int i = 0; i < menus.length; i++) {
                    String encodedMenu = URLEncoder.encode(menus[i][0], "UTF-8");
            %>
            <div class="col-md-3">
                <div class="menu-card" onclick="window.location.href='viewMenu?menu=<%=encodedMenu%>'">
                    <img src="<%=menus[i][1]%>" alt="<%=menus[i][0]%>">
                    <div class="menu-name"><%=menus[i][0]%></div>
                    <div class="menu-address"><%=menus[i][2]%></div>
                </div>
            </div>
            <% } %>
        </div>
    </div>

    <footer>
        <p>© 2025 JajanYuk | All Rights Reserved</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

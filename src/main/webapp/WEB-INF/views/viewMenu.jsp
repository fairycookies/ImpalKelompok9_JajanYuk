<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detail Menu | JajanYuk</title>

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
            background-color: #fffef5;
        }

        .dropdown-item:hover {
            background-color: #f5eecd;
            color: #9a5c1f;
        }

        /* Menu Detail */
        .menu-detail {
            background-color: #e5dfc8;
            padding: 20px;
            border-radius: 8px;
        }

        .menu-detail img {
            width: 100%;
            border-radius: 10px;
        }

        .menu-info h3 {
            font-weight: 700;
            color: #3d1d00;
        }

        .menu-info p {
            margin-bottom: 5px;
        }

        .menu-price {
            color: red;
            font-size: 1.3rem;
            font-weight: 700;
        }

        .menu-rating {
            color: #9a5c1f;
            font-weight: 700;
        }

        /* User Section */
        .user-section {
            background-color: #e5dfc8;
            padding: 15px;
            margin-top: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
            border-radius: 10px;
        }

        .user-section .profile-pic {
            width: 60px;
            height: 60px;
            background-color: #b13a3a;
            border-radius: 50%;
        }

        .user-name {
            font-weight: 600;
        }

        /* Reviews */
        .review-section {
            margin-top: 30px;
        }

        .review-card {
            background-color: #e5dfc8;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 15px;
            display: flex;
            align-items: flex-start;
            gap: 15px;
        }

        .review-card img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
        }

        .review-text {
            flex: 1;
        }

        .review-text h6 {
            font-weight: 700;
            margin-bottom: 3px;
        }

        /* Floating Button */
        .floating-btn {
            position: fixed;
            bottom: 25px;
            right: 25px;
            width: 65px;
            height: 65px;
            background-color: #3d1d00;
            color: #fff;
            font-size: 2rem;
            font-weight: bold;
            border-radius: 50%;
            text-align: center;
            line-height: 65px;
            cursor: pointer;
            box-shadow: 0 5px 15px rgba(0,0,0,0.4);
            z-index: 99999 !important;
            transition: all 0.3s ease-in-out;
        }

        .floating-btn:hover {
            background-color: #9a5c1f;
            transform: scale(1.1);
        }

        .dropdown-float {
            position: fixed;
            bottom: 100px;
            right: 35px;
            background-color: #fffef5;
            border-radius: 8px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.15);
            display: none;
            z-index: 99998;
            min-width: 180px;
        }

        .dropdown-float a {
            display: block;
            padding: 10px 15px;
            color: #3d1d00;
            text-decoration: none;
            font-weight: 600;
            border-bottom: 1px solid #eee;
        }

        .dropdown-float a:last-child {
            border-bottom: none;
        }

        .dropdown-float a:hover {
            background-color: #f5eecd;
            color: #9a5c1f;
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
                    <li class="nav-item"><a class="nav-link" href="beranda">Beranda</a></li>
                    <li class="nav-item"><a class="nav-link active" href="AllMenu.">All Menu</a></li>
                </ul>

                <div class="dropdown">
                    <i class="bi bi-person-circle dropdown-toggle" id="profileDropdown" data-bs-toggle="dropdown"></i>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="profile">Profile</a></li>
                        <li><a class="dropdown-item" href="tambahTempat">Tambahkan Tempat</a></li>
                        <li><a class="dropdown-item" href="index">Logout</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Konten Utama -->
    <div class="container mt-4">
        <%
            String menu = request.getParameter("menu");
            if(menu == null) menu = "Soto Pak Odang";
        %>

        <div class="row menu-detail">
            <div class="col-md-4">
                <img src="/images/soto.jpg" alt="<%=menu%>">
            </div>
            <div class="col-md-8 menu-info">
                <h3><%=menu%> <span class="menu-rating float-end">5 / 5</span></h3>
                <p class="menu-price">Rp. 20.000 - 25.000</p>
                <p><strong>Alamat:</strong> Jalan Anggrek No. Bla bla</p>
                <p><strong>Deskripsi:</strong> Soto khas Betawi dengan kuah kental susu dan rempah, cocok untuk cuaca dingin dan makan hangat.</p>
            </div>
        </div>

        <div class="user-section">
            <div class="profile-pic"></div>
            <div>
                <p class="user-name">Nama Pengguna</p>
            </div>
        </div>

        <div class="review-section">
            <h4 class="mt-4 mb-3 fw-bold">Penilaian Produk</h4>

            <div class="review-card">
                <img src="aset/user1.jpg" alt="user">
                <div class="review-text">
                    <h6>SooyaaCantik <span class="text-dark fw-bold">5/5</span></h6>
                    <p>Makanannya enak, murah, pelayanannya ramah banget. Ujan-ujan makan yang anget!</p>
                </div>
            </div>

            <div class="review-card">
                <img src="aset/user2.jpg" alt="user">
                <div class="review-text">
                    <h6>Rikuyaa <span class="text-dark fw-bold">5/5</span></h6>
                    <p>Comfort food banget, cocok dimakan pas hujan.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Floating Button -->
    <div class="floating-btn" id="toggleDropdown">+</div>

    <div class="dropdown-float" id="floatMenu">
        <a href="tambahReview">️ Review Makanan</a>
        <a href="tambahFeedback"> Feedback Tempat</a>
    </div>

    <footer class="text-center mt-5 p-3 bg-dark text-white">
        © 2025 JajanYuk | All Rights Reserved
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const toggle = document.getElementById("toggleDropdown");
        const menu = document.getElementById("floatMenu");

        toggle.addEventListener("click", () => {
            menu.style.display = menu.style.display === "block" ? "none" : "block";
        });

        document.addEventListener("click", (event) => {
            if (!toggle.contains(event.target) && !menu.contains(event.target)) {
                menu.style.display = "none";
            }
        });
    </script>
</body>
</html> 
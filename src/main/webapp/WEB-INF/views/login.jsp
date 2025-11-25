<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login | JajanYuk</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #F5ECCC;
            color: #000;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 40px;
            font-weight: bold;
        }

        .header-buttons {
            display: flex;
            gap: 10px;
        }

        .header-btn {
            background-color: transparent;
            border: 2px solid #391B0F;
            color: #391B0F;
            border-radius: 10px;
            padding: 8px 18px;
            cursor: pointer;
            font-weight: bold;
            text-decoration: none;
        }

        .header-btn:hover {
            background-color: #391B0F;
            color: #fff;
        }

        .form-container {
            width: 400px;
            margin: 80px auto;
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .logo-img {
            width: 120px;
            margin-bottom: 20px;
        }

        h1 {
            margin-bottom: 20px;
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
            align-items: center;
            width: 100%;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 10px;
            border: 2px solid #391B0F;
            border-radius: 10px;
            outline: none;
        }

        .btn {
            background-color: #391B0F;
            color: white;
            width: 244px;
            height: 59px;
            border: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
            display: block;
        }

        .btn:hover {
            opacity: 0.9;
        }

        p {
            font-size: 14px;
        }

        a {
            color: #391B0F;
            text-decoration: none;
            font-weight: bold;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <header>
        <h2 class="logo">JajanYuk</h2>
        <div class="header-buttons">
            <a href="login" class="header-btn">Login</a>
            <a href="signup" class="header-btn">Sign up</a>
        </div>
    </header>

    <main class="form-container">
        <img src="${pageContext.request.contextPath}/images/logo.png" alt="logo" class="logo-img"> 
        <h1>Login</h1>

        <%-- 
            Saat tombol diklik, langsung diarahkan ke beranda.jsp.
            Nanti kalau sudah pakai servlet, tinggal ubah action="LoginServlet"
        --%>
        <form action="beranda" method="post">
            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <p>Don't have an account? <a href="signup">Click signup</a></p>

            <button type="submit" class="btn">Login</button>
        </form>
    </main>
</body>
</html>

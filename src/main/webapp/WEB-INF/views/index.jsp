
<!DOCTYPE html>
<html>
<head>
    <title>JajanYuk</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background-color: #f8efd4; /* warna krem lembut */
            color: #000;
            text-align: center;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 60px;
        }

        .logo {
            font-size: 20px;
            font-weight: 700;
        }

        .auth-buttons {
            display: flex;
            gap: 10px;
        }

        .auth-buttons a {
            text-decoration: none;
        }

        .auth-buttons button {
            background-color: transparent;
            border: 2px solid #3b1d0b; /* coklat tua */
            color: #3b1d0b;
            font-weight: 600;
            padding: 10px 25px;
            border-radius: 10px;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .auth-buttons button:hover {
            background-color: #3b1d0b;
            color: #fff;
        }

        .container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 80vh;
        }

        .container img {
            width: 200px;
            height: auto;
            margin-bottom: 30px;
        }

        .title {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .desc {
            font-size: 18px;
            max-width: 500px;
            margin: 0 auto;
            color: #222;
        }
    </style>
</head>
<body>
<header>
    <div class="logo">JajanYuk</div>
    <div class="auth-buttons">
        <a href="login"><button>Login</button></a>
        <a href="signup"><button>Sign up</button></a>
    </div>
</header>

<div class="container">
    <img src="/images/logo.png" alt="JajanYuk Logo">
    <div class="title">JajanYuk</div>
    <div class="desc">
        Restaurant or Jajanan guide helper your everyday companion for exploring flavors.
    </div>
</div>

</body>
</html>

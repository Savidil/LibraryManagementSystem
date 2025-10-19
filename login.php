<?php if(!isset($Translation)){ @header('Location: index.php?signIn=1'); exit; } ?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Management - Ministry of Agriculture</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.1.3/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
    background: url('li.jpg') no-repeat center center fixed;
    background-size: cover;
    min-height: 100vh;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
    padding: 20px 0;
}


body::before {
    content: none;
}

        .login-container {
            max-width: 450px;
            margin: 50px auto;
            padding: 0;
            position: relative;
        }

        .login-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            border: none;
        }

        .login-header {
            text-align: center;
            padding: 40px 30px 20px;
            background: white;
        }

        .user-icon {
            display: inline-block;
            width: 200px;
            height: 100px;
            background: url('emblem.png') center/contain no-repeat;
            margin-bottom: 20px;
        }

        .system-title {
            color: #1f2937;
            font-size: 24px;
            font-weight: 700;
            margin: 0 0 5px 0;
            line-height: 1.2;
        }

        .ministry-title {
            color: #6b7280;
            font-size: 16px;
            font-weight: 500;
            margin: 0;
        }

        .login-body {
            padding: 20px 40px 40px;
            background: white;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-control {
            height: 55px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            padding: 15px 20px 15px 50px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f9fafb;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
            background: white;
            outline: none;
        }

        .input-icon {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 18px;
            z-index: 2;
        }

        .remember-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 25px 0;
        }

        .form-check {
            display: flex;
            align-items: center;
        }

        .form-check-input {
            width: 18px;
            height: 18px;
            margin-right: 8px;
            accent-color: #2563eb;
        }

        .form-check-label {
            color: #374151;
            font-size: 14px;
            font-weight: 500;
        }

        .forgot-password {
            color: #2563eb;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .forgot-password:hover {
            color: #1d4ed8;
            text-decoration: underline;
        }

        .login-btn {
            width: 100%;
            height: 55px;
            background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 18px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(37, 99, 235, 0.3);
        }

        .login-btn:active {
            transform: translateY(0);
        }

        .alert {
            border-radius: 12px;
            margin-bottom: 20px;
            border: none;
            padding: 15px 20px;
        }

        .alert-danger {
            background-color: #fee2e2;
            color: #dc2626;
            border-left: 4px solid #dc2626;
        }

        .guest-section {
            text-align: center;
            padding: 20px;
            background: #f8fafc;
            margin-top: 20px;
        }

        .guest-section a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 500;
        }

        .guest-section a:hover {
            text-decoration: underline;
        }

        @media (max-width: 576px) {
            .login-container {
                margin: 20px auto;
                padding: 0 15px;
            }

            .login-body {
                padding: 20px 25px 30px;
            }

            .system-title {
                font-size: 20px;
            }

            .ministry-title {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <?php if($_GET['loginFailed']){ ?>
            <div class="login-container">
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <?php echo $Translation['login failed']; ?>
                </div>
            </div>
        <?php } ?>

        <div class="login-container">
            <div class="card login-card">
                <div class="login-header">
                    <div class="user-icon"></div>
                    <h1 class="system-title">Library Management System</h1>
                    <p class="ministry-title">Ministry of Agriculture - Southern Province</p>
                </div>

                <div class="login-body">
                    <!-- 🔹 autocomplete disabled -->
                    <form method="post" action="index.php" autocomplete="off">
                        <div class="form-group">
                            <div class="input-icon">
                                <i class="fas fa-user"></i>
                            </div>
                            <input 
                                class="form-control" 
                                name="username" 
                                id="username" 
                                type="text" 
                                placeholder="USERNAME"
                                autocomplete="off"
                                required
                            >
                        </div>

                        <div class="form-group">
                            <div class="input-icon">
                                <i class="fas fa-lock"></i>
                            </div>
                            <input 
                                class="form-control" 
                                name="password" 
                                id="password" 
                                type="password" 
                                placeholder="PASSWORD"
                                autocomplete="new-password"
                                required
                            >
                        </div>

                        <div class="remember-section">
                            <div class="form-check">
                                <input 
                                    type="checkbox" 
                                    name="rememberMe" 
                                    id="rememberMe" 
                                    value="1"
                                    class="form-check-input"
                                >
                                <label class="form-check-label" for="rememberMe">
                                    <?php echo $Translation['remember me']; ?>
                                </label>
                            </div>
                            <a href="membership_passwordReset.php" class="forgot-password">
                                <?php echo $Translation['forgot password']; ?>
                            </a>
                        </div>

                        <button 
                            name="signIn" 
                            type="submit" 
                            id="submit" 
                            value="signIn" 
                            class="login-btn"
                        >
                            LOGIN
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            document.getElementById('username').focus();
        });
    </script>
</body>
</html>

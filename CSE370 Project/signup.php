<?php
require 'config.php';

$message = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name     = trim($_POST['name']);
    $email    = trim($_POST['email']);
    $password = $_POST['password'];
    $phone    = trim($_POST['phone']);

    if (!empty($name) && !empty($email) && !empty($password)) {
        // Check duplicate email
        $stmt = $pdo->prepare("SELECT UserId FROM user WHERE Email = ?");
        $stmt->execute([$email]);

        if ($stmt->fetch()) {
            $message = "Email is already registered.";
        } else {
            $hashedPassword = password_hash($password, PASSWORD_BCRYPT);

            // Insert new user
            $stmt = $pdo->prepare("INSERT INTO user (Name, Email, password) VALUES (?, ?, ?)");
            $stmt->execute([$name, $email, $hashedPassword]);
            $userId = $pdo->lastInsertId();

            // Insert phone into userphone table
            if (!empty($phone)) {
                $stmtPhone = $pdo->prepare("INSERT INTO userphone (UserId, Phone) VALUES (?, ?)");
                $stmtPhone->execute([$userId, $phone]);
            }

            header("Location: login.php?registered=success");
            exit;
        }
    } else {
        $message = "Please fill in all required fields.";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - Family Budget Management System</title>
    <style>
* { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', sans-serif; }

body { 
    display: flex; 
    min-height: 100vh; 
    background: #112818; /* Matching deep green base */
    color: #ffffff; 
}

.page-container { display: flex; width: 100%; min-height: 100vh; }

/* Left Side: Displays the full image without splitting */
.visual-side {
    flex: 1.2;
    background-image: url('images/auth-bg.jpg'); /* Adjust extension if .png */
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px;
}

.abstract-illustration {
    background: rgba(18, 53, 24, 0.55);
    backdrop-filter: blur(8px);
    padding: 40px;
    border-radius: 20px;
    text-align: center;
    color: #ffffff;
    border: 1px solid rgba(255, 255, 255, 0.25);
}

/* Right Side: Solid/Glassy Forest Green matching the image tone */
.form-side {
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px;
    background: #15331e; /* Deep green tone sampled from the image */
    border-left: 1px solid rgba(255, 255, 255, 0.1);
}

.form-wrapper { width: 100%; max-width: 380px; }
.form-wrapper h2 { color: #ffffff; margin-bottom: 8px; font-size: 28px; }
.form-wrapper p { color: #a3f3a8; margin-bottom: 24px; font-size: 14px; }

.input-group { margin-bottom: 18px; }
.input-group label { display: block; margin-bottom: 6px; font-weight: 600; color: #ffffff; font-size: 14px; }
.input-group input { 
    width: 100%; 
    padding: 12px 14px; 
    border: 1px solid rgba(255, 255, 255, 0.25); 
    border-radius: 8px; 
    outline: none; 
    font-size: 14px;
    background: rgba(255, 255, 255, 0.1);
    color: #ffffff;
}
.input-group input::placeholder { color: #8eb392; }
.input-group input:focus { border-color: #4caf50; background: rgba(255, 255, 255, 0.18); }

button { 
    width: 100%; 
    padding: 12px; 
    background-color: #2e7d32; 
    color: white; 
    border: none; 
    border-radius: 8px; 
    cursor: pointer; 
    font-weight: 600; 
    font-size: 15px;
    transition: 0.3s ease;
}
button:hover { background-color: #1b5e20; }

.msg, .error { 
    color: #ffcdd2; 
    background: rgba(198, 40, 40, 0.35); 
    padding: 10px; 
    border-radius: 6px; 
    font-size: 13px; 
    margin-bottom: 18px; 
    border: 1px solid rgba(239, 154, 154, 0.4);
}
.msg.success { color: #c8e6c9; background: rgba(46, 125, 50, 0.35); border-color: rgba(165, 214, 167, 0.4); }

.link-container { margin-top: 20px; text-align: center; font-size: 14px; color: #ffffff; }
.link-container a { color: #81c784; text-decoration: none; font-weight: 600; }
.home-link { display: inline-block; margin-top: 10px; color: #a3f3a8 !important; font-weight: normal !important; }

@media (max-width: 768px) { .visual-side { display: none; } }
    </style>
</head>
<body>

<div class="page-container">
    <!-- Left Image Banner -->
    <div class="visual-side">
        <div class="abstract-illustration">
            <h2>Start Saving Today</h2>
            <p style="margin-top: 8px; opacity: 0.9;">Create an account to track joint household budgets</p>
        </div>
    </div>

    <!-- Right Form Side -->
    <div class="form-side">
        <div class="form-wrapper">
            <h2>Create Account</h2>
            <p>Fill in your details below to register.</p>

            <?php if ($message): ?>
                <div class="error"><?= htmlspecialchars($message) ?></div>
            <?php endif; ?>

            <form action="signup.php" method="POST">
                <div class="input-group">
                    <label>Full Name</label>
                    <input type="text" name="name" placeholder="John Doe" required>
                </div>
                <div class="input-group">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="name@example.com" required>
                </div>
                <div class="input-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="••••••••" required>
                </div>
                <div class="input-group">
                    <label>Phone Number (Optional)</label>
                    <input type="text" name="phone" placeholder="017XXXXXXXX">
                </div>
                <button type="submit">Create Account</button>
            </form>

            <div class="link-container">
                <p>Already have an account? <a href="login.php">Log in</a></p>
                <a href="index.php" class="home-link">← Back to Homepage</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>
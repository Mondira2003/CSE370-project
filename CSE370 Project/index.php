<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Family Budget Management System</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { 
    margin: 0; 
    padding: 0; 
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
    color: #c5b6b6; 
    line-height: 1.6; 

    /* Full-screen background image */
    background-image: url('images/main-bg.jpg'); 
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    background-attachment: fixed;
}

        /* Top Navigation Bar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 80px;
            background: #50a0e2;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        .brand-title { font-size: 22px; font-weight: 700; color: #2b3674; }
        .nav-links .btn {
            text-decoration: none;
            padding: 10px 24px;
            border-radius: 8px;
            font-weight: 600;
            margin-left: 12px;
            transition: 0.3s ease;
        }
        .btn-login { color: #2736fff8; border: 1px solid #1827ff; }
        .btn-login:hover { background: #4121d1; color: #ffffff; }
        .btn-signup { background: #4318ff; color: #ffffff; }
        .btn-signup:hover { background: #3311cc; }

        /* Hero Section */
        .hero {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 80px;
            max-width: 1300px;
            margin: 0 auto;
            gap: 40px;
        }
        .hero-text { flex: 1; }
        .hero-text h1 { font-size: 48px; color: #cacedd; line-height: 1.2; margin-bottom: 20px; }
        .hero-text p { font-size: 18px; color: #b4ddd3; color: #d5d7e0; margin-bottom: 30px; }
        .hero-image { flex: 1; display: flex; justify-content: center; }

        /* Abstract Illustration Graphic */
        .abstract-card {
            width: 100%;
            max-width: 450px;
            height: 350px;
            background: linear-gradient(135deg, #868CFF 0%, #4318FF 100%);
            border-radius: 24px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: #fff;
            box-shadow: 0 20px 40px rgba(67, 24, 255, 0.25);
            transition: transform 0.3s ease;
        }
        .abstract-card:hover { transform: translateY(-8px); }
        .abstract-card svg { width: 100px; height: 100px; margin-bottom: 20px; }

        /* Feature Cards */
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 24px;
            padding: 0 80px 80px 80px;
            max-width: 1300px;
            margin: 0 auto;
        }
        .card {
            background: #ffffff;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.03);
            text-align: center;
        }
        .card h3 { color: #c0c3d4; margin-bottom: 10px; }
        .card p { color: #a4a9be; font-size: 14px; }

        @media (max-width: 900px) {
            .navbar, .hero, .features { padding: 30px 20px; }
            .hero { flex-direction: column; text-align: center; }
            .hero-text h1 { font-size: 36px; }
        }
    </style>
</head>
<body>

    <!-- Top Navigation Bar -->
    <nav class="navbar">
        <div class="brand-title">Family Budget Management System</div>
        <div class="nav-links">
            <a href="login.php" class="btn btn-login">Login</a>
            <a href="signup.php" class="btn btn-signup">Sign Up</a>
        </div>
    </nav>

<!-- Main Hero Section -->
<section class="hero">
    <div class="hero-text">
        <h1>Family Budget Management System</h1>
        <p>Take full control of your household finances. Track joint expenses, set monthly category limits, and reach your savings goals together smoothly.</p>
        <a href="signup.php" class="btn btn-signup" style="padding: 14px 32px; font-size: 16px;">Get Started Free</a>
    </div>

    <!-- Developer-Set Image Card -->
    <div class="hero-image">
        <div class="abstract-card" style="background-image: url('images/hero-bg.jpg'); background-size: cover; background-position: center;">
            <div style="background: rgba(0, 0, 0, 0.4); padding: 30px; border-radius: 16px; text-align: center; width: 100%;">
                <h2 style="color: #ffffff;">Smart Budgeting</h2>
                <p style="color: #ffffff; opacity: 0.9; margin-top: 8px;">Organized • Shared • Secure</p>
            </div>
        </div>
    </div>
</section>

</body>
</html>
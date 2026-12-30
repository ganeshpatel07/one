<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>NexusShop — Modern E-Commerce</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        /* ========== ROOT VARIABLES (NEW UI THEME) ========== */
        :root {
            --bg: #f8fafc;
            --bg-card: #ffffff;
            --primary: #0f172a;
            --primary-light: #1e293b;
            --accent: #6366f1;
            --accent-light: #e0e7ff;
            --accent-dark: #4f46e5;
            --muted: #64748b;
            --muted-light: #94a3b8;
            --surface: #f1f5f9;
            --border: rgba(15, 23, 42, 0.08);
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
            --radius: 20px;
            --radius-sm: 12px;
            --shadow: 0 4px 20px rgba(15, 23, 42, 0.05);
            --shadow-hover: 0 18px 40px rgba(15, 23, 42, 0.10);
            --transition: 0.28s cubic-bezier(0.22, 1, 0.36, 1);
            --container: 1260px;
        }

        /* ========== RESET & BASE ========== */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        html {
            scroll-behavior: smooth;
        }
        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background: var(--bg);
            color: var(--primary);
            line-height: 1.55;
            -webkit-font-smoothing: antialiased;
        }
        h1, h2, h3, h4, .brand {
            font-family: 'Plus Jakarta Sans', 'Inter', sans-serif;
        }
        a { color: inherit; text-decoration: none; }
        img { display: block; max-width: 100%; }
        button { cursor: pointer; font-family: inherit; border: none; background: none; color: inherit; }
        input { font-family: inherit; }

        .container {
            width: 100%;
            max-width: var(--container);
            margin: 0 auto;
            padding: 0 24px;
        }

        /* ========== BUTTONS ========== */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 13px 26px;
            border-radius: 999px;
            font-weight: 600;
            font-size: 14px;
            transition: var(--transition);
            border: 1.5px solid transparent;
        }
        .btn-primary {
            background: var(--accent);
            color: #fff;
            box-shadow: 0 6px 20px rgba(99, 102, 241, 0.28);
        }
        .btn-primary:hover {
            background: var(--accent-dark);
            transform: translateY(-2px);
            box-shadow: 0 10px 26px rgba(99, 102, 241, 0.36);
        }
        .btn-secondary {
            background: var(--primary);
            color: #fff;
        }
        .btn-secondary:hover {
            background: var(--primary-light);
            transform: translateY(-2px);
        }
        .btn-ghost {
            background: rgba(255, 255, 255, 0.10);
            color: #fff;
            border-color: rgba(255, 255, 255, 0.22);
            backdrop-filter: blur(8px);
        }
        .btn-ghost:hover {
            background: rgba(255, 255, 255, 0.20);
            transform: translateY(-2px);
        }
        .btn-sm { padding: 8px 18px; font-size: 13px; }

        /* ========== HEADER ========== */
        header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(248, 250, 252, 0.82);
            backdrop-filter: blur(18px);
            -webkit-backdrop-filter: blur(18px);
            border-bottom: 1px solid var(--border);
        }
        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            min-height: 72px;
        }
        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 800;
            font-size: 21px;
            letter-spacing: -0.5px;
            flex-shrink: 0;
        }
        .brand .logo-mark {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--accent), #8b5cf6);
            color: #fff;
            display: grid;
            place-items: center;
            font-size: 16px;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
        }
        .brand .accent { color: var(--accent); }

        nav.main-nav ul {
            display: flex;
            gap: 4px;
            list-style: none;
            background: var(--surface);
            padding: 4px;
            border-radius: 999px;
            border: 1px solid var(--border);
        }
        nav.main-nav li a {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 8px 16px;
            border-radius: 999px;
            font-weight: 500;
            font-size: 13.5px;
            color: var(--muted);
            transition: var(--transition);
        }
        nav.main-nav li a:hover,
        nav.main-nav li a.active {
            background: #fff;
            color: var(--primary);
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.06);
        }

        .search-wrap {
            display: flex;
            align-items: center;
            background: #fff;
            border-radius: 999px;
            padding: 0 14px 0 16px;
            border: 1px solid var(--border);
            min-width: 220px;
            transition: var(--transition);
        }
        .search-wrap:focus-within {
            border-color: var(--accent);
            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.12);
        }
        .search-wrap input {
            border: 0;
            background: transparent;
            outline: none;
            width: 100%;
            padding: 9px 0;
            font-size: 13.5px;
            color: var(--primary);
        }
        .search-wrap button { color: var(--muted); padding-left: 8px; }

        .header-actions {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .icon-btn {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: grid;
            place-items: center;
            background: #fff;
            border: 1px solid var(--border);
            color: var(--primary);
            font-size: 15px;
            transition: var(--transition);
            position: relative;
        }
        .icon-btn:hover {
            border-color: var(--accent);
            color: var(--accent);
            transform: translateY(-1px);
        }
        .cart-count {
            position: absolute;
            top: -4px;
            right: -4px;
            background: var(--accent);
            color: #fff;
            font-size: 10px;
            font-weight: 700;
            min-width: 19px;
            height: 19px;
            padding: 0 5px;
            border-radius: 999px;
            display: grid;
            place-items: center;
            border: 2px solid var(--bg);
        }

        .mobile-toggle { display: none; }
        #mobileMenu {
            display: none;
            background: #fff;
            border-top: 1px solid var(--border);
            padding: 12px 0 18px;
        }
        #mobileMenu.open { display: block; }
        #mobileMenu ul { list-style: none; display: flex; flex-direction: column; gap: 4px; }
        #mobileMenu a {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 11px 16px;
            border-radius: var(--radius-sm);
            font-weight: 500;
            font-size: 14px;
        }
        #mobileMenu a:hover { background: var(--surface); }

        /* ========== HERO (SPLIT GLASS LAYOUT) ========== */
        .hero {
            position: relative;
            margin: 22px auto 0;
            max-width: calc(var(--container) - 48px);
            border-radius: 28px;
            overflow: hidden;
            background: radial-gradient(circle at 80% 20%, rgba(99, 102, 241, 0.35), transparent 45%),
                        radial-gradient(circle at 15% 85%, rgba(16, 185, 129, 0.22), transparent 40%),
                        linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            padding: 58px 52px;
            color: #fff;
        }
        .hero-grid {
            display: grid;
            grid-template-columns: 1.2fr 0.8fr;
            gap: 40px;
            align-items: center;
            position: relative;
            z-index: 1;
        }
        .hero .badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255, 255, 255, 0.10);
            border: 1px solid rgba(255, 255, 255, 0.18);
            color: #c7d2fe;
            padding: 6px 14px;
            border-radius: 999px;
            font-size: 12.5px;
            font-weight: 600;
            margin-bottom: 20px;
        }
        .hero h1 {
            font-size: 50px;
            font-weight: 800;
            line-height: 1.1;
            letter-spacing: -1.2px;
            margin-bottom: 18px;
        }
        .hero p {
            color: #cbd5e1;
            font-size: 16.5px;
            max-width: 500px;
            margin-bottom: 30px;
        }
        .hero .actions { display: flex; gap: 12px; flex-wrap: wrap; }
        .hero-visual {
            position: relative;
            border-radius: 22px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.16);
            box-shadow: 0 24px 60px rgba(0, 0, 0, 0.35);
            aspect-ratio: 4 / 3;
        }
        .hero-visual img { width: 100%; height: 100%; object-fit: cover; }
        .hero-float {
            position: absolute;
            bottom: 16px;
            left: 16px;
            right: 16px;
            background: rgba(15, 23, 42, 0.72);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.15);
            padding: 12px 16px;
            border-radius: 14px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .hero-float strong { font-size: 14px; display: block; }
        .hero-float span { font-size: 12px; color: #94a3b8; }
        .hero-float .pill {
            background: var(--success);
            color: #fff;
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 999px;
        }

        /* ========== SECTION ========== */
        .section { padding: 56px 0; }
        .section-header {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 28px;
            flex-wrap: wrap;
        }
        .section-header h2 {
            font-size: 28px;
            font-weight: 800;
            letter-spacing: -0.6px;
        }
        .section-header p { color: var(--muted); font-size: 14.5px; margin-top: 4px; }
        .view-all {
            font-weight: 600;
            color: var(--accent);
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: var(--transition);
        }
        .view-all:hover { gap: 10px; color: var(--accent-dark); }

        /* ========== CATEGORIES ========== */
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 16px;
        }
        .cat-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius);
            padding: 22px 14px;
            text-align: center;
            cursor: pointer;
            transition: var(--transition);
        }
        .cat-card:hover, .cat-card.active {
            transform: translateY(-4px);
            border-color: var(--accent);
            box-shadow: var(--shadow-hover);
        }
        .cat-card .icon-wrap {
            width: 52px;
            height: 52px;
            border-radius: 14px;
            background: var(--accent-light);
            color: var(--accent);
            display: grid;
            place-items: center;
            margin: 0 auto 12px;
            font-size: 20px;
            transition: var(--transition);
        }
        .cat-card:hover .icon-wrap, .cat-card.active .icon-wrap {
            background: var(--accent);
            color: #fff;
        }
        .cat-card h4 { font-size: 14px; font-weight: 700; }
        .cat-card .count { font-size: 12px; color: var(--muted); margin-top: 2px; }

        /* ========== PRODUCTS ========== */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }
        .product-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: var(--radius);
            overflow: hidden;
            display: flex;
            flex-direction: column;
            transition: var(--transition);
        }
        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: var(--shadow-hover);
            border-color: rgba(99, 102, 241, 0.25);
        }
        .img-wrap {
            position: relative;
            background: var(--surface);
            aspect-ratio: 1 / 1;
            overflow: hidden;
        }
        .img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: var(--transition);
        }
        .product-card:hover .img-wrap img { transform: scale(1.06); }
        .product-card .badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: var(--primary);
            color: #fff;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
        }
        .product-card .badge.sale { background: var(--danger); }
        .wish-btn {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(6px);
            display: grid;
            place-items: center;
            color: var(--muted);
            font-size: 14px;
            transition: var(--transition);
        }
        .wish-btn:hover, .wish-btn.active { color: var(--danger); transform: scale(1.08); }
        .product-card .body {
            padding: 16px 16px 12px;
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }
        .category-tag {
            font-size: 11px;
            color: var(--accent);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .product-card h5 {
            font-size: 15px;
            font-weight: 600;
            line-height: 1.35;
        }
        .rating {
            font-size: 12.5px;
            color: var(--warning);
            display: flex;
            align-items: center;
            gap: 4px;
        }
        .rating span { color: var(--muted); }
        .price-row {
            display: flex;
            align-items: baseline;
            gap: 8px;
            margin-top: auto;
            padding-top: 6px;
        }
        .price { font-size: 18px; font-weight: 800; color: var(--primary); }
        .old-price { font-size: 13px; color: var(--muted-light); text-decoration: line-through; }
        .product-card .footer { padding: 0 16px 16px; }
        .add-btn {
            width: 100%;
            padding: 11px;
            border-radius: var(--radius-sm);
            background: var(--surface);
            color: var(--primary);
            font-weight: 600;
            font-size: 13.5px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: var(--transition);
        }
        .add-btn:hover { background: var(--accent); color: #fff; }
        .add-btn.added { background: var(--success); color: #fff; }

        /* ========== DEAL OF THE DAY ========== */
        .deal-wrap {
            display: grid;
            grid-template-columns: 1fr 1.1fr;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 24px;
            overflow: hidden;
            box-shadow: var(--shadow);
        }
        .deal-img { background: var(--surface); min-height: 320px; }
        .deal-img img { width: 100%; height: 100%; object-fit: cover; }
        .deal-content {
            padding: 44px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .deal-content .tag {
            display: inline-block;
            align-self: flex-start;
            background: #fef3c7;
            color: #b45309;
            padding: 4px 12px;
            border-radius: 999px;
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            margin-bottom: 14px;
        }
        .deal-content h3 { font-size: 30px; font-weight: 800; letter-spacing: -0.6px; margin-bottom: 8px; }
        .deal-content .desc { color: var(--muted); font-size: 15px; margin-bottom: 18px; }
        .price-big { font-size: 34px; font-weight: 800; color: var(--primary); }
        .price-big .old { font-size: 18px; font-weight: 500; color: var(--muted-light); text-decoration: line-through; margin-left: 10px; }
        .timer-grid { display: flex; gap: 10px; margin: 20px 0 24px; }
        .timer-box {
            background: var(--primary);
            color: #fff;
            padding: 10px 14px;
            border-radius: var(--radius-sm);
            min-width: 64px;
            text-align: center;
        }
        .timer-box .num { font-size: 22px; font-weight: 800; }
        .timer-box .label { font-size: 10px; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.5px; }

        /* ========== NEWSLETTER ========== */
        .newsletter-wrap {
            background: linear-gradient(135deg, var(--accent) 0%, #4338ca 100%);
            border-radius: 24px;
            padding: 48px 52px;
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 28px;
            flex-wrap: wrap;
        }
        .newsletter-wrap h3 { font-size: 26px; font-weight: 800; margin-bottom: 4px; }
        .newsletter-wrap p { color: #e0e7ff; font-size: 15px; }
        .newsletter-wrap form {
            display: flex;
            gap: 10px;
            flex: 1;
            max-width: 460px;
            flex-wrap: wrap;
        }
        .newsletter-wrap input {
            flex: 1;
            min-width: 200px;
            padding: 13px 18px;
            border-radius: 999px;
            border: 1px solid rgba(255, 255, 255, 0.25);
            background: rgba(255, 255, 255, 0.14);
            color: #fff;
            outline: none;
        }
        .newsletter-wrap input::placeholder { color: #e0e7ff; }
        .newsletter-wrap .btn { background: #fff; color: var(--accent-dark); }
        .newsletter-wrap .btn:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(0,0,0,0.15); }
        #newsletterMsg { width: 100%; font-size: 13px; color: #e0e7ff; margin-top: 6px; }

        /* ========== FOOTER ========== */
        footer {
            border-top: 1px solid var(--border);
            padding: 48px 0 28px;
            margin-top: 24px;
            background: #fff;
        }
        .footer-grid {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr;
            gap: 36px;
            margin-bottom: 32px;
        }
        .footer-grid p { color: var(--muted); font-size: 14px; max-width: 300px; margin-top: 10px; }
        .footer-grid h5 { font-size: 14px; font-weight: 700; margin-bottom: 12px; }
        .footer-grid ul { list-style: none; display: flex; flex-direction: column; gap: 8px; }
        .footer-grid ul a { color: var(--muted); font-size: 14px; transition: var(--transition); }
        .footer-grid ul a:hover { color: var(--accent); }
        .footer-bottom {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid var(--border);
            font-size: 13px;
            color: var(--muted-light);
        }

        /* ========== SLIDE-OVER CART DRAWER ========== */
        .drawer-overlay {
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.45);
            backdrop-filter: blur(4px);
            z-index: 200;
            opacity: 0;
            pointer-events: none;
            transition: opacity 0.25s ease;
        }
        .drawer-overlay.open { opacity: 1; pointer-events: auto; }
        .cart-drawer {
            position: fixed;
            top: 0;
            right: -400px;
            width: 100%;
            max-width: 380px;
            height: 100vh;
            background: #fff;
            z-index: 210;
            display: flex;
            flex-direction: column;
            box-shadow: -12px 0 40px rgba(15, 23, 42, 0.15);
            transition: right 0.3s cubic-bezier(0.22, 1, 0.36, 1);
        }
        .cart-drawer.open { right: 0; }
        .drawer-header {
            padding: 20px 22px;
            border-bottom: 1px solid var(--border);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .drawer-body {
            flex: 1;
            overflow-y: auto;
            padding: 18px 22px;
            display: flex;
            flex-direction: column;
            gap: 14px;
        }
        .cart-item {
            display: flex;
            gap: 12px;
            align-items: center;
            padding-bottom: 14px;
            border-bottom: 1px solid var(--border);
        }
        .cart-item img {
            width: 62px;
            height: 62px;
            border-radius: 12px;
            object-fit: cover;
            background: var(--surface);
        }
        .cart-item .info { flex: 1; }
        .cart-item .info h6 { font-size: 13.5px; font-weight: 600; }
        .cart-item .info .sub { font-size: 13px; color: var(--muted); }
        .qty-controls { display: flex; align-items: center; gap: 6px; margin-top: 6px; }
        .qty-controls button {
            width: 24px;
            height: 24px;
            border-radius: 6px;
            background: var(--surface);
            font-size: 12px;
            font-weight: 700;
        }
        .drawer-footer {
            padding: 20px 22px;
            border-top: 1px solid var(--border);
            background: var(--bg);
        }
        .subtotal-row {
            display: flex;
            justify-content: space-between;
            font-weight: 700;
            font-size: 17px;
            margin-bottom: 14px;
        }

        /* ========== TOAST ========== */
        .toast {
            position: fixed;
            bottom: 24px;
            left: 50%;
            transform: translateX(-50%) translateY(80px);
            background: var(--primary);
            color: #fff;
            padding: 12px 22px;
            border-radius: 999px;
            font-size: 13.5px;
            font-weight: 500;
            box-shadow: 0 12px 30px rgba(15, 23, 42, 0.25);
            z-index: 300;
            opacity: 0;
            transition: var(--transition);
        }
        .toast.show { transform: translateX(-50%) translateY(0); opacity: 1; }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1100px) {
            .products-grid { grid-template-columns: repeat(3, 1fr); }
            .categories-grid { grid-template-columns: repeat(3, 1fr); }
            .hero-grid { grid-template-columns: 1fr; }
            .hero { padding: 40px 32px; margin: 16px 16px 0; }
            .hero h1 { font-size: 38px; }
        }
        @media (max-width: 820px) {
            nav.main-nav { display: none; }
            .mobile-toggle { display: grid; place-items: center; }
            .deal-wrap { grid-template-columns: 1fr; }
            .footer-grid { grid-template-columns: 1fr 1fr; }
            .search-wrap { min-width: 150px; }
        }
        @media (max-width: 600px) {
            .products-grid { grid-template-columns: repeat(2, 1fr); gap: 12px; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); gap: 10px; }
            .footer-grid { grid-template-columns: 1fr; }
            .hero h1 { font-size: 30px; }
            .deal-content { padding: 24px; }
            .newsletter-wrap { padding: 28px 22px; }
            .search-wrap { display: none; }
        }
    </style>
</head>
<body>

    <!-- HEADER -->
    <header>
        <div class="container header-inner">
            <a href="#" class="brand">
                <span class="logo-mark"><i class="fa-solid fa-bolt"></i></span>
                <span>Nexus<span class="accent">Shop</span></span>
            </a>

            <nav class="main-nav">
                <ul>
                    <li><a href="#" class="active">Home</a></li>
                    <li><a href="#categories">Categories</a></li>
                    <li><a href="#products">Products</a></li>
                    <li><a href="#deal">Deals</a></li>
                </ul>
            </nav>

            <div class="header-actions">
                <div class="search-wrap">
                    <input type="text" id="searchInput" placeholder="Search products..." aria-label="Search products">
                    <button type="button" aria-label="Search"><i class="fa-solid fa-magnifying-glass"></i></button>
                </div>
                <button class="icon-btn" id="cartToggle" aria-label="Open cart">
                    <i class="fa-solid fa-bag-shopping"></i>
                    <span class="cart-count" id="cartCount">0</span>
                </button>
                <button class="icon-btn mobile-toggle" id="mobileToggle" aria-label="Toggle menu">
                    <i class="fa-solid fa-bars"></i>
                </button>
            </div>
        </div>

        <div id="mobileMenu">
            <div class="container">
                <ul>
                    <li><a href="#"><i class="fa-solid fa-house"></i> Home</a></li>
                    <li><a href="#categories"><i class="fa-solid fa-grid-2"></i> Categories</a></li>
                    <li><a href="#products"><i class="fa-solid fa-box"></i> Products</a></li>
                    <li><a href="#deal"><i class="fa-solid fa-fire"></i> Deals</a></li>
                </ul>
            </div>
        </div>
    </header>

    <!-- HERO -->
    <section class="hero">
        <div class="hero-grid">
            <div>
                <span class="badge"><i class="fa-solid fa-sparkles"></i> New Season Drop 2026</span>
                <h1>Elevate Your Everyday Tech &amp; Style.</h1>
                <p>Curated minimalist gear, studio audio, and smart essentials designed to look sharp and last longer.</p>
                <div class="actions">
                    <a href="#products" class="btn btn-primary">Shop Collection <i class="fa-solid fa-arrow-right"></i></a>
                    <a href="#deal" class="btn btn-ghost">View Flash Deal</a>
                </div>
            </div>
            <div class="hero-visual">
                <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=80" alt="Featured Wireless Headphones">
                <div class="hero-float">
                    <div>
                        <strong>AeroPulse ANC Pro</strong>
                        <span>Limited Matte Edition</span>
                    </div>
                    <span class="pill">-30% OFF</span>
                </div>
            </div>
        </div>
    </section>

    <!-- CATEGORIES -->
    <section class="section" id="categories">
        <div class="container">
            <div class="section-header">
                <div>
                    <h2>Browse by Category</h2>
                    <p>Filter our catalog with one click</p>
                </div>
                <button class="view-all" id="resetFilterBtn">Show All <i class="fa-solid fa-rotate-left"></i></button>
            </div>
            <div class="categories-grid" id="categoriesGrid"></div>
        </div>
    </section>

    <!-- PRODUCTS -->
    <section class="section" id="products" style="padding-top: 12px;">
        <div class="container">
            <div class="section-header">
                <div>
                    <h2>Trending Products</h2>
                    <p id="productSubtitle">Showing all curated essentials</p>
                </div>
            </div>
            <div class="products-grid" id="productsGrid"></div>
        </div>
    </section>

    <!-- DEAL OF THE DAY -->
    <section class="section" id="deal">
        <div class="container">
            <div class="deal-wrap">
                <div class="deal-img">
                    <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=80" alt="Smartwatch Flash Deal">
                </div>
                <div class="deal-content">
                    <span class="tag"><i class="fa-solid fa-fire"></i> Flash Deal of the Day</span>
                    <h3>Chronos Minimal Watch S3</h3>
                    <p class="desc">Titanium casing, sapphire glass, and 14-day battery life. Grab it before the timer hits zero.</p>
                    <div class="price-big">$129 <span class="old">$199</span></div>
                    <div class="timer-grid">
                        <div class="timer-box"><div class="num" id="tHours">08</div><div class="label">Hrs</div></div>
                        <div class="timer-box"><div class="num" id="tMins">42</div><div class="label">Min</div></div>
                        <div class="timer-box"><div class="num" id="tSecs">19</div><div class="label">Sec</div></div>
                    </div>
                    <button class="btn btn-secondary" style="align-self: flex-start;" onclick="addToCart(1)">
                        <i class="fa-solid fa-bag-shopping"></i> Claim Deal Now
                    </button>
                </div>
            </div>
        </div>
    </section>

    <!-- NEWSLETTER -->
    <section class="section">
        <div class="container">
            <div class="newsletter-wrap">
                <div>
                    <h3>Get 15% off your first order</h3>
                    <p>Join 24,000+ shoppers getting early access to product drops.</p>
                </div>
                <form id="newsletterForm">
                    <input type="email" id="newsletterEmail" placeholder="Enter your email address" required>
                    <button type="submit" class="btn">Subscribe</button>
                    <div id="newsletterMsg"></div>
                </form>
            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer>
        <div class="container">
            <div class="footer-grid">
                <div>
                    <a href="#" class="brand">
                        <span class="logo-mark"><i class="fa-solid fa-bolt"></i></span>
                        <span>Nexus<span class="accent">Shop</span></span>
                    </a>
                    <p>Modern essentials curated for design-conscious shoppers worldwide.</p>
                </div>
                <div>
                    <h5>Shop</h5>
                    <ul>
                        <li><a href="#products">All Products</a></li>
                        <li><a href="#deal">Flash Deals</a></li>
                        <li><a href="#categories">Categories</a></li>
                    </ul>
                </div>
                <div>
                    <h5>Support</h5>
                    <ul>
                        <li><a href="#">Shipping Info</a></li>
                        <li><a href="#">Returns &amp; Warranty</a></li>
                        <li><a href="#">Contact Us</a></li>
                    </ul>
                </div>
                <div>
                    <h5>Legal</h5>
                    <ul>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">&copy; 2026 NexusShop. All rights reserved.</div>
        </div>
    </footer>

    <!-- CART DRAWER -->
    <div class="drawer-overlay" id="drawerOverlay"></div>
    <aside class="cart-drawer" id="cartDrawer">
        <div class="drawer-header">
            <h3>Your Bag</h3>
            <button class="icon-btn" id="closeCart" aria-label="Close cart"><i class="fa-solid fa-xmark"></i></button>
        </div>
        <div class="drawer-body" id="cartItems"></div>
        <div class="drawer-footer">
            <div class="subtotal-row">
                <span>Subtotal</span>
                <span id="cartSubtotal">$0.00</span>
            </div>
            <button class="btn btn-primary" style="width: 100%;" onclick="showToast('Checkout flow coming soon!')">
                Proceed to Checkout
            </button>
        </div>
    </aside>

    <!-- TOAST -->
    <div class="toast" id="toast"></div>

    <script>
        const categories = [
            { name: 'All', icon: 'fa-border-all', count: 8 },
            { name: 'Audio', icon: 'fa-headphones', count: 2 },
            { name: 'Wearables', icon: 'fa-clock', count: 2 },
            { name: 'Accessories', icon: 'fa-briefcase', count: 2 },
            { name: 'Workspace', icon: 'fa-laptop', count: 1 },
            { name: 'Footwear', icon: 'fa-shoe-prints', count: 1 }
        ];

        const products = [
            { id: 1, name: 'Chronos Minimal Watch S3', category: 'Wearables', price: 129, oldPrice: 199, rating: 4.9, reviews: 142, badge: 'Sale', img: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=600&q=80' },
            { id: 2, name: 'AeroPulse Wireless Headphones', category: 'Audio', price: 189, oldPrice: 249, rating: 4.8, reviews: 210, badge: 'Hot', img: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80' },
            { id: 3, name: 'Nomad Leather Backpack', category: 'Accessories', price: 95, oldPrice: null, rating: 4.7, reviews: 88, badge: 'New', img: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80' },
            { id: 4, name: 'CloudStride Urban Sneakers', category: 'Footwear', price: 115, oldPrice: 140, rating: 4.8, reviews: 164, badge: 'Sale', img: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80' },
            { id: 5, name: 'EchoPod Studio Earbuds', category: 'Audio', price: 79, oldPrice: 99, rating: 4.6, reviews: 95, badge: null, img: 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?auto=format&fit=crop&w=600&q=80' },
            { id: 6, name: 'Lumen Desk Lamp Pro', category: 'Workspace', price: 64, oldPrice: null, rating: 4.9, reviews: 73, badge: 'New', img: 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=600&q=80' },
            { id: 7, name: 'Apex Polarized Sunglasses', category: 'Accessories', price: 54, oldPrice: 75, rating: 4.5, reviews: 61, badge: 'Sale', img: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?auto=format&fit=crop&w=600&q=80' },
            { id: 8, name: 'PulseFit Band Ultra', category: 'Wearables', price: 89, oldPrice: null, rating: 4.7, reviews: 119, badge: null, img: 'https://images.unsplash.com/photo-1579586337278-3befd40fd17a?auto=format&fit=crop&w=600&q=80' }
        ];

        let activeCategory = 'All';
        let searchQuery = '';
        let cart = [];

        const categoriesGrid = document.getElementById('categoriesGrid');
        const productsGrid = document.getElementById('productsGrid');
        const productSubtitle = document.getElementById('productSubtitle');

        function renderCategories() {
            categoriesGrid.innerHTML = categories.map(cat => `
                <div class="cat-card ${activeCategory === cat.name ? 'active' : ''}" onclick="setCategory('${cat.name}')">
                    <div class="icon-wrap"><i class="fa-solid ${cat.icon}"></i></div>
                    <h4>${cat.name}</h4>
                    <div class="count">${cat.count} items</div>
                </div>
            `).join('');
        }

        function renderProducts() {
            const filtered = products.filter(p => {
                const matchCat = activeCategory === 'All' || p.category === activeCategory;
                const matchSearch = p.name.toLowerCase().includes(searchQuery.toLowerCase());
                return matchCat && matchSearch;
            });

            productSubtitle.textContent = `Showing ${filtered.length} product${filtered.length !== 1 ? 's' : ''}${activeCategory !== 'All' ? ` in ${activeCategory}` : ''}`;

            if (filtered.length === 0) {
                productsGrid.innerHTML = `<p style="grid-column: 1/-1; text-align:center; color: var(--muted); padding: 40px 0;">No products found matching your search.</p>`;
                return;
            }

            productsGrid.innerHTML = filtered.map(p => `
                <article class="product-card">
                    <div class="img-wrap">
                        ${p.badge ? `<span class="badge ${p.badge === 'Sale' ? 'sale' : ''}">${p.badge}</span>` : ''}
                        <button class="wish-btn" onclick="this.classList.toggle('active'); this.innerHTML = this.classList.contains('active') ? '<i class=\\'fa-solid fa-heart\\'></i>' : '<i class=\\'fa-regular fa-heart\\'></i>'" aria-label="Wishlist">
                            <i class="fa-regular fa-heart"></i>
                        </button>
                        <img src="${p.img}" alt="${p.name}" loading="lazy">
                    </div>
                    <div class="body">
                        <span class="category-tag">${p.category}</span>
                        <h5>${p.name}</h5>
                        <div class="rating"><i class="fa-solid fa-star"></i> ${p.rating} <span>(${p.reviews})</span></div>
                        <div class="price-row">
                            <span class="price">$${p.price}</span>
                            ${p.oldPrice ? `<span class="old-price">$${p.oldPrice}</span>` : ''}
                        </div>
                    </div>
                    <div class="footer">
                        <button class="add-btn" onclick="addToCart(${p.id}, this)">
                            <i class="fa-solid fa-plus"></i> Add to Bag
                        </button>
                    </div>
                </article>
            `).join('');
        }

        function setCategory(cat) {
            activeCategory = cat;
            renderCategories();
            renderProducts();
        }

        function addToCart(id, btn) {
            const product = products.find(p => p.id === id);
            if (!product) return;

            const existing = cart.find(item => item.id === id);
            if (existing) {
                existing.qty += 1;
            } else {
                cart.push({ ...product, qty: 1 });
            }

            updateCartUI();
            showToast(`${product.name} added to bag`);

            if (btn) {
                const orig = btn.innerHTML;
                btn.classList.add('added');
                btn.innerHTML = `<i class="fa-solid fa-check"></i> Added`;
                setTimeout(() => {
                    btn.classList.remove('added');
                    btn.innerHTML = orig;
                }, 1000);
            }
        }

        function changeQty(id, delta) {
            const item = cart.find(i => i.id === id);
            if (!item) return;
            item.qty += delta;
            if (item.qty <= 0) {
                cart = cart.filter(i => i.id !== id);
            }
            updateCartUI();
        }

        function updateCartUI() {
            const totalItems = cart.reduce((sum, i) => sum + i.qty, 0);
            const subtotal = cart.reduce((sum, i) => sum + i.price * i.qty, 0);

            document.getElementById('cartCount').textContent = totalItems;
            document.getElementById('cartSubtotal').textContent = `$${subtotal.toFixed(2)}`;

            const container = document.getElementById('cartItems');
            if (cart.length === 0) {
                container.innerHTML = `<p style="text-align:center; color: var(--muted); margin-top: 40px;">Your bag is currently empty.</p>`;
                return;
            }

            container.innerHTML = cart.map(item => `
                <div class="cart-item">
                    <img src="${item.img}" alt="${item.name}">
                    <div class="info">
                        <h6>${item.name}</h6>
                        <div class="sub">$${item.price} each</div>
                        <div class="qty-controls">
                            <button onclick="changeQty(${item.id}, -1)">-</button>
                            <span>${item.qty}</span>
                            <button onclick="changeQty(${item.id}, 1)">+</button>
                        </div>
                    </div>
                    <strong>$${(item.price * item.qty).toFixed(0)}</strong>
                </div>
            `).join('');
        }

        let toastTimer;
        function showToast(msg) {
            const toast = document.getElementById('toast');
            toast.textContent = msg;
            toast.classList.add('show');
            clearTimeout(toastTimer);
            toastTimer = setTimeout(() => toast.classList.remove('show'), 2200);
        }

        // Events
        document.getElementById('searchInput').addEventListener('input', e => {
            searchQuery = e.target.value;
            renderProducts();
        });
        document.getElementById('resetFilterBtn').addEventListener('click', () => {
            activeCategory = 'All';
            searchQuery = '';
            document.getElementById('searchInput').value = '';
            renderCategories();
            renderProducts();
        });
        document.getElementById('mobileToggle').addEventListener('click', () => {
            document.getElementById('mobileMenu').classList.toggle('open');
        });

        const drawer = document.getElementById('cartDrawer');
        const overlay = document.getElementById('drawerOverlay');
        const openCart = () => { drawer.classList.add('open'); overlay.classList.add('open'); };
        const closeCart = () => { drawer.classList.remove('open'); overlay.classList.remove('open'); };
        document.getElementById('cartToggle').addEventListener('click', openCart);
        document.getElementById('closeCart').addEventListener('click', closeCart);
        overlay.addEventListener('click', closeCart);

        document.getElementById('newsletterForm').addEventListener('submit', e => {
            e.preventDefault();
            document.getElementById('newsletterMsg').textContent = 'Thanks for subscribing! Check your inbox for code WELCOME15.';
            e.target.reset();
        });

        // Countdown timer
        let remaining = 8 * 3600 + 42 * 60 + 19;
        setInterval(() => {
            if (remaining <= 0) return;
            remaining--;
            const h = String(Math.floor(remaining / 3600)).padStart(2, '0');
            const m = String(Math.floor((remaining % 3600) / 60)).padStart(2, '0');
            const s = String(remaining % 60).padStart(2, '0');
            document.getElementById('tHours').textContent = h;
            document.getElementById('tMins').textContent = m;
            document.getElementById('tSecs').textContent = s;
        }, 1000);

        // Init
        renderCategories();
        renderProducts();
        updateCartUI();
    </script>
</body>
</html>

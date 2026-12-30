
:root {
    --bg: #f5f6fa;
    --bg-card: #ffffff;
    --primary: #171923;
    --accent: #ff6b35;
    --muted: #777b8b;
    --surface: #eceef4;
    --success: #20a779;
    --radius: 18px;
    --shadow: 0 10px 35px rgba(20,25,40,.07);
}

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

html { scroll-behavior: smooth; }

body {
    font-family: 'Inter', sans-serif;
    background: var(--bg);
    color: var(--primary);
    line-height: 1.6;
}

a {
    text-decoration: none;
    color: inherit;
}

button { cursor: pointer; font-family: inherit; }

img { max-width: 100%; display: block; }

.container {
    max-width: 1300px;
    width: 100%;
    margin: auto;
    padding: 0 25px;
}

/* HEADER */

header {
    position: sticky;
    top: 0;
    z-index: 100;
    background: rgba(255,255,255,.95);
    backdrop-filter: blur(15px);
    border-bottom: 1px solid #eee;
}

.header-inner {
    min-height: 76px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
}

.brand {
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 25px;
    font-weight: 800;
    white-space: nowrap;
}

.brand i, .brand .accent { color: var(--accent); }

nav.main-nav ul {
    display: flex;
    list-style: none;
    gap: 8px;
}

nav.main-nav li a {
    padding: 10px 13px;
    border-radius: 10px;
    color: var(--muted);
    font-size: 14px;
    font-weight: 600;
    transition: .2s;
}

nav.main-nav li a:hover,
nav.main-nav li a.active {
    background: #fff0e9;
    color: var(--accent);
}

.search-wrap {
    display: flex;
    align-items: center;
    background: #f1f2f6;
    padding: 4px 15px;
    border-radius: 30px;
    min-width: 210px;
}

.search-wrap input {
    border: 0;
    outline: 0;
    background: transparent;
    padding: 10px 0;
    width: 100%;
}

.search-wrap button { color: var(--accent); }

.header-actions {
    display: flex;
    align-items: center;
    gap: 5px;
}

.header-actions .icon-btn {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    display: grid;
    place-items: center;
    font-size: 17px;
}

.header-actions .icon-btn:hover {
    background: #fff0e9;
    color: var(--accent);
}

.cart-wrap { position: relative; }

.cart-count {
    position: absolute;
    top: -3px;
    right: -3px;
    background: var(--accent);
    color: white;
    border-radius: 50%;
    width: 19px;
    height: 19px;
    font-size: 11px;
    display: grid;
    place-items: center;
}

.mobile-toggle { display: none; }

/* HERO */

.hero {
    min-height: 490px;
    margin: 25px auto 0;
    max-width: 1350px;
    border-radius: 25px;
    overflow: hidden;
    display: flex;
    align-items: center;
    position: relative;
    background: linear-gradient(110deg,#171923 20%,#33364c 100%);
}

.hero::before {
    content: "";
    position: absolute;
    inset: 0;
    background:
      linear-gradient(90deg,rgba(15,17,30,.96),rgba(15,17,30,.35)),
      url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=85') center/cover;
}

.hero .container {
    position: relative;
    z-index: 1;
}

.hero .badge {
    display: inline-block;
    color: #ffb18e;
    background: rgba(255,107,53,.16);
    padding: 8px 17px;
    border-radius: 30px;
    font-size: 13px;
    margin-bottom: 20px;
}

.hero h1 {
    font-family: 'Playfair Display',serif;
    font-size: clamp(35px,5vw,65px);
    color: white;
    line-height: 1.15;
    max-width: 650px;
}

.hero p {
    color: #d2d2da;
    max-width: 520px;
    margin: 20px 0 27px;
    font-size: 16px;
}

.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    padding: 13px 25px;
    border-radius: 30px;
    font-weight: 700;
    transition: .25s;
    border: 2px solid transparent;
}

.btn-primary {
    background: var(--accent);
    color: white;
}

.btn-primary:hover {
    background: #e95320;
    transform: translateY(-3px);
    box-shadow: 0 8px 20px #ff6b3545;
}

.btn-ghost {
    color: white;
    border-color: #ffffff65;
}

.btn-ghost:hover {
    background: white;
    color: var(--primary);
}

/* SECTIONS */

.section { padding: 65px 0; }

.section-header {
    display: flex;
    justify-content: space-between;
    align-items: end;
    margin-bottom: 30px;
    gap: 15px;
}

.section-header h2 {
    font-size: 30px;
    font-weight: 800;
    letter-spacing: -.8px;
}

.section-header p {
    color: var(--muted);
    font-size: 14px;
}

.view-all {
    color: var(--accent);
    font-size: 14px;
    font-weight: 700;
}

/* CATEGORIES */

.categories-grid {
    display: grid;
    grid-template-columns: repeat(6,1fr);
    gap: 18px;
}

.cat-card {
    padding: 25px 12px;
    text-align: center;
    background: white;
    border-radius: 18px;
    box-shadow: var(--shadow);
    border: 1px solid #eee;
    transition: .25s;
}

.cat-card:hover {
    transform: translateY(-7px);
    border-color: var(--accent);
}

.cat-card .icon-wrap {
    width: 65px;
    height: 65px;
    border-radius: 18px;
    background: #fff0e9;
    color: var(--accent);
    display: grid;
    place-items: center;
    font-size: 26px;
    margin: auto auto 14px;
}

.cat-card h4 { font-size: 14px; }

.cat-card .count {
    font-size: 12px;
    color: var(--muted);
    margin-top: 4px;
}

/* PRODUCTS */

.products-grid {
    display: grid;
    grid-template-columns: repeat(4,1fr);
    gap: 22px;
}

.product-card {
    background: white;
    border-radius: 19px;
    overflow: hidden;
    box-shadow: var(--shadow);
    border: 1px solid #eee;
    transition: .3s;
}

.product-card:hover {
    transform: translateY(-7px);
    box-shadow: 0 18px 40px #17192315;
}

.product-card .img-wrap {
    position: relative;
    overflow: hidden;
    aspect-ratio: 1/1;
    background: #f0f0f0;
}

.product-card .img-wrap img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: .4s;
}

.product-card:hover .img-wrap img {
    transform: scale(1.07);
}

.product-card .badge {
    position: absolute;
    top: 13px;
    left: 13px;
    padding: 5px 12px;
    border-radius: 20px;
    background: var(--accent);
    color: white;
    font-size: 11px;
    font-weight: 700;
}

.product-card .badge.sale {
    background: #ffca58;
    color: #333;
}

.product-card .wish-btn {
    position: absolute;
    top: 12px;
    right: 12px;
    width: 36px;
    height: 36px;
    border-radius: 50%;
    background: white;
    color: #555;
}

.product-card .wish-btn:hover { color: var(--accent); }

.product-card .body { padding: 17px; }

.product-card .body .category-tag {
    font-size: 11px;
    color: var(--accent);
    font-weight: 700;
    text-transform: uppercase;
}

.product-card .body h5 {
    font-size: 15px;
    margin: 5px 0;
}

.product-card .body .price-row {
    display: flex;
    align-items: center;
    gap: 10px;
}

.product-card .body .price {
    font-size: 20px;
    font-weight: 800;
}

.product-card .body .old-price {
    text-decoration: line-through;
    color: #aaa;
    font-size: 13px;
}

.product-card .body .rating {
    color: #f5a623;
    font-size: 13px;
    margin-top: 5px;
}

.product-card .body .rating span { color: #888; }

.product-card .footer { padding: 0 17px 17px; }

.product-card .footer .add-btn {
    width: 100%;
    padding: 12px;
    border-radius: 10px;
    background: var(--primary);
    color: white;
    font-weight: 700;
    transition: .2s;
}

.product-card .footer .add-btn:hover {
    background: var(--accent);
}

.product-card .footer .add-btn.added {
    background: var(--success);
}

/* FLASH DEAL */

.deal-wrap {
    display: flex;
    overflow: hidden;
    border-radius: 22px;
    background: white;
    box-shadow: var(--shadow);
}

.deal-wrap .deal-img {
    flex: 0 0 48%;
    min-height: 350px;
}

.deal-wrap .deal-img img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.deal-wrap .deal-content {
    flex: 1;
    padding: 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.deal-wrap .deal-content .tag {
    background: #fff0e9;
    color: var(--accent);
    padding: 6px 15px;
    border-radius: 30px;
    align-self: flex-start;
    font-size: 12px;
    font-weight: 700;
}

.deal-wrap .deal-content h3 {
    font-size: 30px;
    margin: 15px 0 5px;
}

.deal-wrap .deal-content .desc,
.deal-wrap .deal-content .stock {
    color: var(--muted);
}

.deal-wrap .deal-content .price-big {
    font-size: 34px;
    font-weight: 800;
    margin-top: 12px;
}

.deal-wrap .deal-content .price-big .old {
    font-size: 18px;
    color: #aaa;
    text-decoration: line-through;
}

.timer-grid {
    display: flex;
    gap: 12px;
    margin: 20px 0;
}

.timer-box {
    background: var(--primary);
    color: white;
    min-width: 65px;
    padding: 10px;
    text-align: center;
    border-radius: 12px;
}

.timer-box .num {
    font-size: 24px;
    font-weight: 800;
}

.timer-box .label {
    font-size: 10px;
    opacity: .7;
}

/* TESTIMONIALS */

.testimonials-scroll {
    display: flex;
    gap: 20px;
    overflow-x: auto;
    padding: 10px 5px 20px;
}

.testimonial-card {
    flex: 0 0 320px;
    background: white;
    border-radius: 18px;
    padding: 25px;
    box-shadow: var(--shadow);
}

.testimonial-card .stars {
    color: #ffb52e;
    margin-bottom: 12px;
}

.testimonial-card blockquote {
    font-size: 14px;
    margin-bottom: 17px;
}

.testimonial-card .author {
    display: flex;
    align-items: center;
    gap: 12px;
}

.testimonial-card .author .avatar {
    width: 45px;
    height: 45px;
    border-radius: 50%;
    object-fit: cover;
}

.testimonial-card .author .name {
    font-weight: 700;
    font-size: 14px;
}

.testimonial-card .author .role {
    color: var(--muted);
    font-size: 12px;
}

/* NEWSLETTER */

.newsletter-wrap {
    background: linear-gradient(120deg,#171923,#33364c);
    padding: 50px;
    border-radius: 22px;
    color: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 25px;
}

.newsletter-wrap .text h3 { font-size: 27px; }

.newsletter-wrap .text p {
    color: #ccc;
    font-size: 14px;
}

.newsletter-wrap form {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

.newsletter-wrap form input {
    padding: 14px 20px;
    border: 1px solid #ffffff40;
    background: #ffffff15;
    border-radius: 30px;
    color: white;
    outline: none;
    min-width: 220px;
}

.newsletter-wrap form input::placeholder { color: #ccc; }

.newsletter-wrap form .btn {
    background: var(--accent);
    color: white;
}

#newsletterMsg { width: 100%; }

/* FOOTER */

footer {
    padding: 55px 0 25px;
    margin-top: 20px;
    background: white;
}

.footer-grid {
    display: grid;
    grid-template-columns: 2fr 1fr 1fr 1fr;
    gap: 35px;
    margin-bottom: 35px;
}

.footer-grid .brand-col p {
    color: var(--muted);
    font-size: 14px;
    max-width: 300px;
}

.footer-grid .col h5 { margin-bottom: 15px; }

.footer-grid .col ul {
    list-style: none;
    display: flex;
    flex-direction: column;
    gap: 9px;
}

.footer-grid .col ul li a {
    color: var(--muted);
    font-size: 14px;
}

.footer-grid .col ul li a:hover { color: var(--accent); }

.footer-grid .brand-col .socials {
    display: flex;
    gap: 10px;
    margin-top: 17px;
}

.footer-grid .brand-col .socials a {
    width: 38px;
    height: 38px;
    display: grid;
    place-items: center;
    border-radius: 50%;
    background: #f1f2f6;
}

.footer-grid .brand-col .socials a:hover {
    background: var(--accent);
    color: white;
}

.footer-bottom {
    text-align: center;
    border-top: 1px solid #eee;
    padding-top: 20px;
    color: #999;
    font-size: 13px;
}

/* MOBILE */

@media(max-width:1050px) {
    .categories-grid { grid-template-columns: repeat(3,1fr); }
    .products-grid { grid-template-columns: repeat(3,1fr); }
    nav.main-nav { display: none; }
    .mobile-toggle {
        display: grid;
        place-items: center;
        width: 40px;
        height: 40px;
        background: var(--surface);
        border-radius: 50%;
    }
    #mobileMenu { display: none; }
}

@media(max-width:768px) {
    .products-grid { grid-template-columns: repeat(2,1fr); gap: 12px; }
    .categories-grid { grid-template-columns: repeat(2,1fr); gap: 12px; }
    .hero { min-height: 370px; margin: 12px; }
    .hero h1 { font-size: 34px; }
    .deal-wrap { flex-direction: column; }
    .deal-wrap .deal-img { min-height: 230px; }
    .deal-wrap .deal-content { padding: 25px; }
    .newsletter-wrap { flex-direction: column; text-align: center; padding: 30px 20px; }
    .newsletter-wrap form { justify-content: center; width: 100%; }
    .footer-grid { grid-template-columns: 1fr 1fr; }
    .section { padding: 40px 0; }
    .section-header h2 { font-size: 23px; }
    .header-inner { flex-wrap: wrap; }
    .search-wrap { min-width: 120px; }
}

@media(max-width:480px) {
    .container { padding: 0 14px; }
    .brand { font-size: 19px; }
    .header-actions .icon-btn { width: 32px; }
    .hero h1 { font-size: 28px; }
    .hero p { font-size: 14px; }
    .section-header { align-items: flex-start; }
    .product-card .body { padding: 12px; }
    .product-card .body h5 { font-size: 13px; }
    .product-card .body .price { font-size: 16px; }
    .product-card .footer { padding: 0 12px 12px; }
    .timer-box { min-width: 48px; padding: 7px; }
    .timer-box .num { font-size: 18px; }
    .footer-grid { grid-template-columns: 1fr; }
}

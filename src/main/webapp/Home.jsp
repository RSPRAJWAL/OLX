<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>OLX – Welcome Home</title>
    <meta name="description" content="OLX Marketplace – Buy, sell, and manage your wallet with a premium experience.">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/styles.css">
    <style>
        .hero {
            text-align: center;
            padding: 40px 20px 30px;
        }
        .hero-badge {
            display: inline-block;
            background: rgba(139,92,246,0.15);
            border: 1px solid rgba(139,92,246,0.3);
            color: #a78bfa;
            font-size: 0.85rem;
            font-weight: 600;
            padding: 6px 16px;
            border-radius: 999px;
            margin-bottom: 20px;
            letter-spacing: 0.5px;
        }
        .hero h1 {
            font-size: 2.8rem;
            margin-bottom: 12px;
            background: linear-gradient(135deg, #f8fafc 30%, #8b5cf6);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        .hero .subtitle {
            font-size: 1.15rem;
            max-width: 500px;
            margin: 0 auto 32px;
        }
        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin-top: 32px;
        }
        .feature-card {
            background: rgba(255,255,255,0.03);
            border: 1px solid var(--card-border);
            border-radius: 16px;
            padding: 24px 20px;
            text-align: center;
            transition: var(--transition);
        }
        .feature-card:hover {
            background: rgba(139,92,246,0.07);
            border-color: rgba(139,92,246,0.3);
            transform: translateY(-4px);
        }
        .feature-icon { font-size: 2rem; margin-bottom: 10px; }
        .feature-title { font-weight: 700; font-size: 1rem; margin-bottom: 4px; }
        .feature-desc { font-size: 0.85rem; color: var(--text-secondary); }
        .divider {
            border: none;
            border-top: 1px solid var(--card-border);
            margin: 28px 0;
        }
    </style>
</head>
<body>
    <%@ include file="fragments/header.jspf" %>
    <div class="page">
        <div class="card">
            <% if (request.getAttribute("msg") != null) { %>
                <div class="message message-<%= request.getAttribute("msg").toString().toLowerCase().contains("success") || request.getAttribute("msg").toString().toLowerCase().contains("created") || request.getAttribute("msg").toString().toLowerCase().contains("purchased") || request.getAttribute("msg").toString().toLowerCase().contains("login") ? "success" : "error" %>">
                    ${msg}
                </div>
            <% } %>

            <div class="hero">
                <div class="hero-badge">✨ India's #1 Marketplace</div>
                <h1>Buy & Sell Anything</h1>
                <p class="subtitle">A cleaner, faster way to list your items and discover great deals from sellers near you.</p>

                <div class="actions">
                    <a href="displayproducts" class="btn btn-success" id="browse-btn">🛒 Browse Products</a>
                    <% if (session.getAttribute("customer") == null) { %>
                        <a href="Login.jsp" class="btn btn-primary" id="login-btn">Login</a>
                        <a href="Signup.jsp" class="btn btn-secondary" id="signup-btn">Signup</a>
                    <% } else { %>
                        <a href="AddProduct.jsp" class="btn btn-primary" id="sell-btn">+ Sell a Product</a>
                        <a href="wallet" class="btn btn-secondary" id="wallet-btn">💰 My Wallet</a>
                        <a href="logout" class="btn btn-danger" id="logout-btn">Logout</a>
                    <% } %>
                </div>
            </div>

            <hr class="divider">

            <div class="feature-grid">
                <div class="feature-card">
                    <div class="feature-icon">🏷️</div>
                    <div class="feature-title">List Instantly</div>
                    <div class="feature-desc">Post your product with a photo and price in seconds</div>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🔒</div>
                    <div class="feature-title">Secure Wallet</div>
                    <div class="feature-desc">Your balance is stored safely with your account</div>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">⚡</div>
                    <div class="feature-title">Fast Purchase</div>
                    <div class="feature-desc">Buy securely with one-time password verification</div>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🤝</div>
                    <div class="feature-title">Trusted Community</div>
                    <div class="feature-desc">Verified users, transparent transactions</div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>

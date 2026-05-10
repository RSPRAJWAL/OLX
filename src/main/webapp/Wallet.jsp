<%@page import="mvc_olx.dto.Customer"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Wallet – OLX Marketplace</title>
    <meta name="description" content="View and manage your OLX Wallet balance.">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/styles.css">
    <style>
        .wallet-hero {
            background: linear-gradient(135deg, rgba(16,185,129,0.15), rgba(139,92,246,0.1));
            border: 1px solid rgba(16,185,129,0.25);
            border-radius: 20px;
            padding: 40px 28px;
            text-align: center;
            margin-bottom: 28px;
            position: relative;
            overflow: hidden;
        }
        .wallet-hero::before {
            content: '💰';
            position: absolute;
            font-size: 8rem;
            opacity: 0.06;
            top: -10px;
            right: -10px;
        }
        .wallet-label { font-size: 0.9rem; color: var(--text-secondary); letter-spacing: 0.5px; text-transform: uppercase; margin-bottom: 8px; }
        .wallet-amount {
            font-size: 3.5rem;
            font-weight: 800;
            color: var(--success);
            line-height: 1.1;
            margin-bottom: 6px;
        }
        .wallet-note { font-size: 0.85rem; color: var(--text-secondary); }
        .stats-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 24px;
        }
        .stat-card {
            background: rgba(255,255,255,0.03);
            border: 1px solid var(--card-border);
            border-radius: 14px;
            padding: 18px;
            text-align: center;
        }
        .stat-icon { font-size: 1.5rem; margin-bottom: 6px; }
        .stat-value { font-size: 1.2rem; font-weight: 700; color: var(--text-primary); }
        .stat-label { font-size: 0.8rem; color: var(--text-secondary); margin-top: 2px; }
    </style>
</head>
<body>
    <%@ include file="fragments/header.jspf" %>
    <div class="page" style="max-width: 520px;">
        <%
            Customer customer = (Customer) session.getAttribute("customer");
            if (customer == null) {
        %>
            <div class="card">
                <div class="message message-error">⚠️ Please login to view your wallet.</div>
                <a href="Login.jsp" class="btn btn-primary btn-block">Login</a>
                <div style="margin-top: 10px;">
                    <a href="Home.jsp" class="btn btn-secondary btn-block">← Home</a>
                </div>
            </div>
        <% } else { %>
            <div class="card">
                <h1>My Wallet 💳</h1>
                <p class="subtitle">Your secure OLX balance.</p>

                <div class="wallet-hero">
                    <div class="wallet-label">Available Balance</div>
                    <div class="wallet-amount">Rs <%= String.format("%.2f", customer.getWallet()) %></div>
                    <div class="wallet-note">Linked to account #<%= customer.getId() %> · <%= customer.getName() %></div>
                </div>

                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-icon">🛒</div>
                        <div class="stat-value"><%= customer.getProducts() != null ? customer.getProducts().size() : 0 %></div>
                        <div class="stat-label">Total Products</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon">🎂</div>
                        <div class="stat-value"><%= customer.getAge() %></div>
                        <div class="stat-label">Years Old</div>
                    </div>
                </div>

                <div class="row">
                    <a href="AddMoney.jsp" class="btn btn-success" style="flex:1">+ Add Money</a>
                    <a href="displayproducts" class="btn btn-primary" style="flex:1">🛒 Browse</a>
                    <a href="Home.jsp" class="btn btn-secondary" style="flex:1">← Home</a>
                </div>
            </div>
        <% } %>
    </div>
</body>
</html>

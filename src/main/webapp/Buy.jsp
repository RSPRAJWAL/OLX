<%@page import="mvc_olx.dto.Product"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>OLX Marketplace – Buy Products</title>
    <meta name="description" content="Browse and buy products listed on OLX Marketplace. Find deals on electronics, clothing, vehicles and more.">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/styles.css">
    <style>
        .search-bar-wrap {
            display: flex;
            gap: 12px;
            margin-bottom: 28px;
            flex-wrap: wrap;
            align-items: center;
        }
        .search-input {
            flex: 1;
            min-width: 220px;
            padding: 14px 18px;
            border-radius: 14px;
            border: 1px solid var(--card-border);
            background: rgba(15,23,42,0.8);
            color: var(--text-primary);
            font-size: 1rem;
            font-family: inherit;
            transition: var(--transition);
        }
        .search-input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(139,92,246,0.15);
        }
        .sort-select {
            padding: 14px 16px;
            border-radius: 14px;
            border: 1px solid var(--card-border);
            background: rgba(15,23,42,0.8);
            color: var(--text-primary);
            font-family: inherit;
            font-size: 0.95rem;
            cursor: pointer;
            transition: var(--transition);
        }
        .sort-select:focus { outline: none; border-color: var(--primary); }
        .sort-select option { background: #1e293b; }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 24px;
        }
        .product-card {
            background: rgba(30,41,59,0.7);
            border: 1px solid var(--card-border);
            border-radius: 18px;
            overflow: hidden;
            transition: var(--transition);
            display: flex;
            flex-direction: column;
            animation: fadeIn 0.5s ease-out forwards;
        }
        .product-card:hover {
            transform: translateY(-6px);
            border-color: rgba(139,92,246,0.4);
            box-shadow: 0 20px 40px rgba(0,0,0,0.4), 0 0 20px rgba(139,92,246,0.1);
        }
        .product-card-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            background: rgba(15,23,42,0.5);
            display: block;
        }
        .product-card-img-placeholder {
            width: 100%;
            height: 180px;
            background: linear-gradient(135deg, rgba(139,92,246,0.15), rgba(16,185,129,0.1));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: var(--text-secondary);
        }
        .product-card-body {
            padding: 18px;
            display: flex;
            flex-direction: column;
            flex: 1;
            gap: 8px;
        }
        .product-card-name {
            font-weight: 700;
            font-size: 1.05rem;
            color: var(--text-primary);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .product-card-price {
            font-size: 1.3rem;
            font-weight: 800;
            color: var(--success);
        }
        .product-card-price span {
            font-size: 0.85rem;
            font-weight: 400;
            color: var(--text-secondary);
        }
        .product-card-body .btn {
            margin-top: auto;
            width: 100%;
            padding: 11px;
        }
        .no-results {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-secondary);
            font-size: 1.1rem;
            display: none;
        }
        .no-results .icon { font-size: 3rem; margin-bottom: 12px; }
        .results-count {
            font-size: 0.9rem;
            color: var(--text-secondary);
            margin-bottom: 16px;
        }
        .results-count strong { color: var(--text-primary); }
    </style>
</head>
<body>
    <%@ include file="fragments/header.jspf" %>
    <%
        List<Product> products = (List<Product>) request.getAttribute("list");
    %>
    <div class="page">
        <div class="card">
            <h1>🛒 OLX Marketplace</h1>
            <p class="subtitle">Find great deals from sellers near you.</p>

            <div class="search-bar-wrap">
                <input type="text" id="searchInput" class="search-input" placeholder="🔍  Search products by name..." oninput="filterProducts()">
                <select id="sortSelect" class="sort-select" onchange="filterProducts()">
                    <option value="default">Sort: Default</option>
                    <option value="price-asc">Price: Low to High</option>
                    <option value="price-desc">Price: High to Low</option>
                    <option value="name-asc">Name: A → Z</option>
                    <option value="name-desc">Name: Z → A</option>
                </select>
                <select id="categoryFilter" class="sort-select" onchange="filterProducts()">
                    <option value="all">Category: All</option>
                    <option value="electronics">Electronics</option>
                    <option value="shoes">Shoes</option>
                    <option value="furniture">Furniture</option>
                    <option value="clothing">Clothing</option>
                    <option value="vehicles">Vehicles</option>
                    <option value="others">Others</option>
                </select>
            </div>

            <div class="results-count" id="resultsCount"></div>

            <% if (products == null || products.isEmpty()) { %>
                <div class="message message-error">No products available right now. Check back later!</div>
            <% } else { %>
                <div class="product-grid" id="productGrid">
                    <% for (Product product : products) { %>
                    <div class="product-card"
                         data-name="<%= product.getName().toLowerCase() %>"
                         data-price="<%= product.getPrice() %>"
                         data-category="<%= (product.getCategory() != null ? product.getCategory().toLowerCase() : "others") %>">
                        <% if (product.getImage() != null && product.getImage().length > 0) { %>
                            <img class="product-card-img"
                                 src="product-image?id=<%= product.getId() %>"
                                 alt="<%= product.getName() %>"
                                 loading="lazy">
                        <% } else { %>
                            <div class="product-card-img-placeholder">📦</div>
                        <% } %>
                        <div class="product-card-body">
                            <div class="product-card-name"><%= product.getName() %></div>
                            <div class="product-card-price">
                                Rs <%= String.format("%.2f", product.getPrice()) %>
                                <span>/ fixed price</span>
                            </div>
                            <% if (product.getAge() != null && !product.getAge().isEmpty()) { %>
                                <div style="font-size: 0.85rem; color: var(--text-secondary); display: flex; align-items: center; gap: 4px;">
                                    <span>⏳</span> <%= product.getAge() %>
                                </div>
                            <% } %>
                            <% if (session.getAttribute("customer") != null) { %>
                                <button onclick="buyProduct(<%= product.getId() %>)" class="btn btn-success">Buy Now</button>
                            <% } else { %>
                                <a href="Login.jsp" class="btn btn-primary">Login to Buy</a>
                            <% } %>
                        </div>
                    </div>
                    <% } %>
                </div>
                <div class="no-results" id="noResults">
                    <div class="icon">🔎</div>
                    No products match your search. Try a different keyword.
                </div>
            <% } %>

            <div style="margin-top: 16px;">
                <a href="Home.jsp" class="btn btn-secondary">← Back to Home</a>
            </div>
        </div>
    </div>

    <script>
        const allCards = Array.from(document.querySelectorAll('.product-card'));
        const grid = document.getElementById('productGrid');
        const noResults = document.getElementById('noResults');
        const resultsCount = document.getElementById('resultsCount');

        function filterProducts() {
            const query = document.getElementById('searchInput').value.trim().toLowerCase();
            const sort = document.getElementById('sortSelect').value;
            const category = document.getElementById('categoryFilter').value;

            let visible = allCards.filter(card => {
                const nameMatch = card.dataset.name.includes(query);
                const categoryMatch = (category === 'all' || card.dataset.category === category);
                return nameMatch && categoryMatch;
            });

            // Sort
            visible.sort((a, b) => {
                if (sort === 'price-asc') return parseFloat(a.dataset.price) - parseFloat(b.dataset.price);
                if (sort === 'price-desc') return parseFloat(b.dataset.price) - parseFloat(a.dataset.price);
                if (sort === 'name-asc') return a.dataset.name.localeCompare(b.dataset.name);
                if (sort === 'name-desc') return b.dataset.name.localeCompare(a.dataset.name);
                return 0;
            });

            // Hide all
            allCards.forEach(c => { c.style.display = 'none'; });

            // Show sorted visible
            if (visible.length === 0) {
                noResults.style.display = 'block';
                resultsCount.innerHTML = '';
            } else {
                noResults.style.display = 'none';
                visible.forEach(c => {
                    c.style.display = 'flex';
                    grid.appendChild(c);
                });
                resultsCount.innerHTML = '<strong>' + visible.length + '</strong> product' + (visible.length !== 1 ? 's' : '') + ' found';
            }
        }

        // Initialize count on load
        window.addEventListener('DOMContentLoaded', () => {
            if (allCards.length > 0) {
                resultsCount.innerHTML = '<strong>' + allCards.length + '</strong> product' + (allCards.length !== 1 ? 's' : '') + ' available';
            }
        });

        function buyProduct(id) {
            const pwd = prompt("Please enter your password to confirm purchase:");
            if(pwd) {
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = 'buy';
                
                const idField = document.createElement('input');
                idField.type = 'hidden';
                idField.name = 'id';
                idField.value = id;
                
                const pwdField = document.createElement('input');
                pwdField.type = 'hidden';
                pwdField.name = 'password';
                pwdField.value = pwd;
                
                form.appendChild(idField);
                form.appendChild(pwdField);
                document.body.appendChild(form);
                form.submit();
            }
        }
    </script>
</body>
</html>

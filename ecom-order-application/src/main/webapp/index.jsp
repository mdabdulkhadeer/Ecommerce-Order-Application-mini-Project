<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ShopZone | Online Shopping</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, Helvetica, sans-serif;
	background: #e3e6e6;
	color: #0f1111;
}

a {
	text-decoration: none;
}

/* HEADER */
.topbar {
	background: #131921;
	color: white;
	min-height: 70px;
	padding: 12px 4%;
	display: flex;
	align-items: center;
	gap: 28px;
	justify-content: space-between;
}

.brand {
	font-size: 27px;
	font-weight: 800;
	letter-spacing: -1px;
	color: white;
	white-space: nowrap;
}

.brand span {
	color: #ff9900;
}

.location {
	font-size: 12px;
	color: #ddd;
	white-space: nowrap;
}

.location strong {
	display: block;
	color: white;
	font-size: 14px;
	margin-top: 3px;
}

/* SEARCH BAR */
.search {
	display: flex;
	flex: 1;
	max-width: 650px;
	height: 42px;
}

.search input {
	flex: 1;
	min-width: 0;
	border: 0;
	padding: 0 14px;
	font-size: 15px;
	border-radius: 5px 0 0 5px;
	outline: none;
}

.search button {
	border: 0;
	background: #febd69;
	padding: 0 19px;
	font-size: 18px;
	border-radius: 0 5px 5px 0;
	cursor: pointer;
}

/* HEADER LINKS */
.head-links {
	display: flex;
	gap: 22px;
	align-items: center;
}

.head-links a {
	color: white;
	font-size: 13px;
	white-space: nowrap;
}

.head-links strong {
	display: block;
	font-size: 15px;
	margin-top: 3px;
}

/* SECOND NAVBAR */
.subnav {
	background: #232f3e;
	padding: 12px 4%;
	display: flex;
	gap: 28px;
	flex-wrap: wrap;
}

.subnav a {
	color: white;
	font-size: 14px;
}

/* HERO SECTION */
.hero {
	margin: 20px auto 18px;
	width: 94%;
	min-height: 310px;
	padding: 48px 7%;
	border-radius: 5px;
	background: linear-gradient(110deg, #fff 0%, #fff7e8 55%, #ffd89b 100%);
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 20px;
}

.hero-copy {
	max-width: 620px;
}

.eyebrow {
	color: #b12704;
	font-weight: bold;
	font-size: 13px;
	text-transform: uppercase;
	letter-spacing: 1px;
}

.hero h1 {
	font-size: 42px;
	line-height: 1.15;
	margin: 12px 0;
	color: #131921;
}

.hero p {
	font-size: 18px;
	color: #37475a;
	margin-bottom: 25px;
	line-height: 1.5;
}

.hero-art {
	font-size: 110px;
	filter: drop-shadow(0 10px 8px #0002);
}

/* BUTTONS */
.btn {
	display: inline-block;
	padding: 13px 22px;
	border-radius: 4px;
	font-weight: bold;
	margin: 4px 9px 4px 0;
}

.primary {
	background: #ff9900;
	color: #111;
}

.secondary {
	background: white;
	color: #131921;
	border: 1px solid #aab7b8;
}

.btn:hover {
	filter: brightness(.96);
	transform: translateY(-1px);
}

/* BENEFITS */
.benefits {
	width: 94%;
	margin: 0 auto 18px;
	background: white;
	padding: 22px;
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 16px;
	border-radius: 5px;
}

.benefit {
	text-align: center;
	padding: 8px;
}

.benefit b {
	display: block;
	color: #131921;
	margin-bottom: 7px;
}

.benefit span {
	font-size: 13px;
	color: #565959;
}

/* CATEGORIES */
.categories {
	width: 94%;
	margin: 0 auto 22px;
	background: white;
	padding: 25px;
	border-radius: 5px;
}

.section-title {
	font-size: 23px;
	margin-bottom: 20px;
}

.category-list {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 16px;
}

.category {
	background: #f7f8f8;
	border: 1px solid #eaeded;
	padding: 22px 10px;
	text-align: center;
	border-radius: 4px;
}

.category .emoji {
	font-size: 42px;
	margin-bottom: 10px;
}

.category h3 {
	font-size: 15px;
}

/* FOOTER */
.footer {
	background: #131921;
	color: #ddd;
	text-align: center;
	padding: 25px;
	font-size: 13px;
}

.footer strong {
	color: #ff9900;
}

/* RESPONSIVE DESIGN */
@media ( max-width :800px) {
	.topbar {
		flex-wrap: wrap;
		gap: 14px;
	}
	.search {
		order: 3;
		flex-basis: 100%;
		max-width: none;
	}
	.location {
		display: none;
	}
	.hero {
		padding: 32px 6%;
		min-height: 260px;
	}
	.hero h1 {
		font-size: 32px;
	}
	.hero-art {
		font-size: 75px;
	}
	.benefits {
		grid-template-columns: repeat(2, 1fr);
	}
	.category-list {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width :480px) {
	.head-links {
		gap: 12px;
	}
	.hero-art {
		display: none;
	}
	.hero h1 {
		font-size: 29px;
	}
	.subnav {
		gap: 15px;
	}
	.categories {
		padding: 18px;
	}
}
</style>
</head>

<body>

	<!-- HEADER -->

	<header class="topbar">

		<a class="brand" href="${pageContext.request.contextPath}/"> shop<span>zone</span>
		</a>

		<div class="location">
			Deliver to <strong>India</strong>
		</div>

		<div class="search">

			<input type="text" placeholder="Search ShopZone (demo search bar)">

			<button type="button">⌕</button>

		</div>

		<div class="head-links">

			<a href="${pageContext.request.contextPath}/place-order"> Hello,
				sign in <strong>Account</strong>
			</a> <a href="${pageContext.request.contextPath}/track-order">
				Returns <strong>&amp; Orders</strong>
			</a>

		</div>

	</header>

	<!-- NAVIGATION -->

	<nav class="subnav">

		<a href="${pageContext.request.contextPath}/">☰ All</a> <a
			href="#categories">Mobiles</a> <a href="#categories">Electronics</a>
		<a href="#categories">Fashion</a> <a href="#categories">Home &amp;
			Kitchen</a> <a href="#categories">Books</a> <a href="#categories">Beauty</a>
		<a href="#categories">Sports</a>

	</nav>

	<main>

		<!-- HERO -->

		<section class="hero">

			<div class="hero-copy">

				<div class="eyebrow">Everyday shopping made simple</div>

				<h1>Discover something you'll love.</h1>

				<p>Explore popular categories, place your order in a few simple
					steps, and track it whenever you need.</p>

				<a class="btn primary"
					href="${pageContext.request.contextPath}/place-order"> Start
					Shopping › </a> <a class="btn secondary"
					href="${pageContext.request.contextPath}/track-order"> Track
					Your Order </a>

			</div>

			<div class="hero-art">🛍️</div>

		</section>

		<!-- BENEFITS -->

		<section class="benefits">

			<div class="benefit">
				<b>🚚 Delivery Details</b> <span>Enter your delivery address
					at checkout</span>
			</div>

			<div class="benefit">
				<b>🔒 Simple Checkout</b> <span>Easy-to-use order placement
					form</span>
			</div>

			<div class="benefit">
				<b>📦 Order Tracking</b> <span>Find an order using its Order
					ID</span>
			</div>

			<div class="benefit">
				<b>💬 Support Ready</b> <span>A clean demo shopping
					experience</span>
			</div>

		</section>

		<!-- CATEGORIES -->

		<section class="categories" id="categories">

			<h2 class="section-title">Explore popular categories</h2>

			<div class="category-list">

				<div class="category">
					<div class="emoji">📱</div>
					<h3>Mobiles</h3>
				</div>

				<div class="category">
					<div class="emoji">💻</div>
					<h3>Laptops</h3>
				</div>

				<div class="category">
					<div class="emoji">🎧</div>
					<h3>Headphones</h3>
				</div>

				<div class="category">
					<div class="emoji">⌚</div>
					<h3>Smart Watches</h3>
				</div>

				<div class="category">
					<div class="emoji">👟</div>
					<h3>Footwear</h3>
				</div>

				<div class="category">
					<div class="emoji">🎒</div>
					<h3>Bags</h3>
				</div>

				<div class="category">
					<div class="emoji">🏠</div>
					<h3>Home &amp; Kitchen</h3>
				</div>

				<div class="category">
					<div class="emoji">💄</div>
					<h3>Beauty</h3>
				</div>

			</div>

		</section>

	</main>

	<footer class="footer">

		© 2026 <strong>ShopZone</strong> Demo Shopping Application | All
		Rights Reserved

	</footer>

</body>
</html>
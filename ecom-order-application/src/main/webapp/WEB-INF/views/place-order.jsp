<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ShopZone | Checkout</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, Helvetica, sans-serif;
}

body {
	background: #e3e6e6;
	color: #0f1111;
}

/* HEADER */
.topbar {
	background: #131921;
	color: white;
	padding: 17px 7%;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.brand {
	font-size: 27px;
	font-weight: 800;
	color: white;
	text-decoration: none;
}

.brand span {
	color: #ff9900;
}

.secure {
	font-size: 13px;
	color: #ddd;
}

.secure b {
	color: white;
}

/* MAIN */
.main {
	width: min(850px, 92%);
	margin: 30px auto;
}

.page-title {
	font-size: 25px;
	margin-bottom: 18px;
}

/* CHECKOUT CARD */
.checkout-card {
	background: white;
	border: 1px solid #d5d9d9;
	border-radius: 5px;
	margin-bottom: 16px;
	padding: 25px 30px;
	box-shadow: 0 2px 5px #0000000d;
}

/* HEADING */
.heading {
	display: flex;
	align-items: center;
	gap: 13px;
	margin-bottom: 23px;
	padding-bottom: 14px;
	border-bottom: 1px solid #eaeded;
}

.number {
	background: #232f3e;
	color: white;
	padding: 7px 11px;
	border-radius: 3px;
	font-weight: bold;
}

.heading h3 {
	font-size: 17px;
	color: #232f3e;
}

/* FORM */
.form-group {
	margin-bottom: 18px;
}

.form-group:last-child {
	margin-bottom: 0;
}

label {
	display: block;
	font-size: 13px;
	font-weight: bold;
	color: #333;
	margin-bottom: 8px;
}

input, textarea {
	width: 100%;
	padding: 12px 13px;
	border: 1px solid #a6a6a6;
	border-radius: 4px;
	font-size: 14px;
	background: white;
}

input:focus, textarea:focus {
	outline: 2px solid #e77600;
	border-color: #e77600;
}

textarea {
	resize: vertical;
}

/* BUTTON */
.submit-btn {
	width: 100%;
	padding: 14px;
	background: #ff9900;
	border: 1px solid #e68a00;
	border-radius: 4px;
	font-size: 15px;
	font-weight: bold;
	color: #111;
	cursor: pointer;
}

.submit-btn:hover {
	background: #f3a847;
}

/* ERROR */
.error {
	color: #b12704;
	background: #fff4f2;
	padding: 10px;
	border-radius: 4px;
	margin-bottom: 15px;
	font-size: 14px;
}

/* LINKS */
.track {
	text-align: center;
	margin: 18px 0;
}

.track a, .back {
	color: #007185;
	text-decoration: none;
	font-weight: bold;
	font-size: 14px;
}

.track a:hover, .back:hover {
	text-decoration: underline;
}

/* FOOTER */
.footer {
	text-align: center;
	color: #565959;
	padding: 22px;
	font-size: 12px;
}

@media ( max-width :600px) {
	.topbar {
		padding: 15px 5%;
	}
	.main {
		margin: 20px auto;
	}
	.checkout-card {
		padding: 20px;
	}
	.page-title {
		font-size: 22px;
	}
}
</style>

</head>

<body>

	<!-- HEADER -->

	<header class="topbar">

		<a class="brand" href="${pageContext.request.contextPath}/"> shop<span>zone</span>
		</a>

		<div class="secure">
			🔒 <b>Secure checkout</b>
		</div>

	</header>

	<main class="main">

		<h1 class="page-title">Complete your order</h1>

		<form action="${pageContext.request.contextPath}/place-order"
			method="post">

			<!-- DELIVERY DETAILS -->

			<div class="checkout-card">

				<div class="heading">

					<span class="number">1</span>

					<h3>DELIVERY ADDRESS</h3>

				</div>

				<p class="error">${error}</p>

				<div class="form-group">

					<label for="customerName"> Full name </label> <input
						id="customerName" type="text" name="customerName"
						placeholder="Enter your full name" value="${order.customerName}"
						required>

				</div>

				<div class="form-group">

					<label for="mobileNumber"> Mobile number </label> <input
						id="mobileNumber" type="tel" name="mobileNumber"
						placeholder="Enter 10 digit mobile number"
						value="${order.mobileNumber}" maxlength="10" required>

				</div>

				<div class="form-group">

					<label for="deliveryAddress"> Delivery address </label>

					<textarea id="deliveryAddress" name="deliveryAddress" rows="3"
						placeholder="House/flat, street, area, city, PIN code" required>${order.deliveryAddress}</textarea>

				</div>

			</div>

			<!-- ORDER DETAILS -->

			<div class="checkout-card">

				<div class="heading">

					<span class="number">2</span>

					<h3>ORDER DETAILS</h3>

				</div>

				<div class="form-group">

					<label for="productName"> Product name </label> <input
						id="productName" type="text" name="productName"
						placeholder="Enter product name" value="${order.productName}"
						required>

				</div>

				<div class="form-group">

					<label for="quantity"> Quantity </label> <input id="quantity"
						type="number" name="quantity" min="1" placeholder="Enter quantity"
						value="${order.quantity}" required>

				</div>

			</div>

			<!-- SUBMIT -->

			<div class="checkout-card">

				<button type="submit" class="submit-btn">PLACE YOUR ORDER</button>

			</div>

		</form>

		<div class="track">

			<a href="${pageContext.request.contextPath}/track-order"> Already
				placed an order? Track it here </a>

		</div>

		<a class="back" href="${pageContext.request.contextPath}/"> ← Back
			to ShopZone </a>

	</main>

	<footer class="footer"> © 2026 ShopZone Demo Shopping
		Application </footer>

</body>

</html>
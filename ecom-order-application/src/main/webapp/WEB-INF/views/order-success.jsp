<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ShopZone | Order Confirmed</title>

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
	padding: 17px 7%;
	color: white;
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

/* MAIN */
.main {
	width: min(850px, 92%);
	margin: 35px auto;
}

/* CARDS */
.success-card, .details-card {
	background: white;
	border: 1px solid #d5d9d9;
	border-radius: 5px;
	padding: 30px;
	margin-bottom: 18px;
	box-shadow: 0 2px 5px #0000000d;
}

/* SUCCESS */
.success-card {
	text-align: center;
}

.check {
	width: 58px;
	height: 58px;
	border-radius: 50%;
	background: #e7f4e4;
	color: #267a35;
	font-size: 36px;
	line-height: 58px;
	margin: 0 auto 15px;
}

.success-card h1 {
	font-size: 25px;
	color: #067d62;
	margin-bottom: 10px;
}

.success-card p {
	font-size: 14px;
	color: #565959;
	line-height: 1.5;
}

/* HEADING */
.heading {
	display: flex;
	align-items: center;
	gap: 12px;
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

.heading h2 {
	font-size: 17px;
	color: #232f3e;
}

/* DETAILS */
.details {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 22px;
}

.detail-item label {
	display: block;
	color: #565959;
	font-size: 12px;
	font-weight: bold;
	margin-bottom: 7px;
}

.detail-item p {
	font-size: 15px;
	font-weight: bold;
	color: #0f1111;
	overflow-wrap: anywhere;
}

/* BUTTONS */
.buttons {
	display: flex;
	gap: 13px;
	margin-top: 28px;
}

.buttons a {
	flex: 1;
	text-align: center;
	padding: 13px 15px;
	border-radius: 4px;
	text-decoration: none;
	font-size: 14px;
	font-weight: bold;
}

.track {
	background: #ff9900;
	color: #111;
}

.shop {
	background: white;
	border: 1px solid #a6a6a6;
	color: #111;
}

.buttons a:hover {
	filter: brightness(.96);
}

/* FOOTER */
.footer {
	text-align: center;
	color: #565959;
	padding: 22px;
	font-size: 12px;
}

@media ( max-width :650px) {
	.main {
		margin: 20px auto;
	}
	.success-card, .details-card {
		padding: 22px;
	}
	.details {
		grid-template-columns: 1fr;
	}
	.buttons {
		flex-direction: column;
	}
}
</style>

</head>

<body>

	<!-- HEADER -->

	<header class="topbar">

		<a class="brand" href="${pageContext.request.contextPath}/"> shop<span>zone</span>
		</a>

	</header>

	<main class="main">

		<!-- SUCCESS MESSAGE -->

		<section class="success-card">

			<div class="check">✓</div>

			<h1>Order placed successfully!</h1>

			<p>Thank you for shopping with ShopZone. Your order has been
				received.</p>

		</section>

		<!-- ORDER DETAILS -->

		<section class="details-card">

			<div class="heading">

				<span class="number">1</span>

				<h2>ORDER SUMMARY</h2>

			</div>

			<div class="details">

				<div class="detail-item">

					<label>ORDER ID</label>

					<p>${order.orderId}</p>

				</div>

				<div class="detail-item">
					<label>ORDER DATE</label>
					<p>
						<fmt:formatDate value="${order.orderDate}" pattern="dd-MM-yyyy" />
					</p>
				</div>

				<div class="detail-item">
					<label>ORDER TIME</label>
					<p>
						<fmt:formatDate value="${order.orderTime}" pattern="hh:mm:ss a" />
					</p>
				</div>


				<div class="detail-item">

					<label>CUSTOMER NAME</label>

					<p>${order.customerName}</p>

				</div>

				<div class="detail-item">

					<label>MOBILE NUMBER</label>

					<p>${order.mobileNumber}</p>

				</div>

				<div class="detail-item">

					<label>PRODUCT NAME</label>

					<p>${order.productName}</p>

				</div>

				<div class="detail-item">

					<label>QUANTITY</label>

					<p>${order.quantity}</p>

				</div>

				<div class="detail-item">

					<label>DELIVERY ADDRESS</label>

					<p>${order.deliveryAddress}</p>

				</div>

			</div>

			<!-- NAVIGATION BUTTONS -->

			<div class="buttons">

				<a class="track"
					href="${pageContext.request.contextPath}/track-order"> TRACK
					YOUR ORDER </a> <a class="shop"
					href="${pageContext.request.contextPath}/place-order"> PLACE
					ANOTHER ORDER </a>

			</div>

		</section>

	</main>

	<footer class="footer"> © 2026 ShopZone Demo Shopping
		Application </footer>

</body>

</html>
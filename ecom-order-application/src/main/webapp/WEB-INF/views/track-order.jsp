<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ShopZone | Track Order</title>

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
.track-card, .details-card {
	background: white;
	border: 1px solid #d5d9d9;
	border-radius: 5px;
	padding: 28px 30px;
	margin-bottom: 18px;
	box-shadow: 0 2px 5px #0000000d;
}

/* HEADING */
.heading {
	display: flex;
	align-items: center;
	gap: 12px;
	margin-bottom: 22px;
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

.heading h1, .heading h2 {
	font-size: 18px;
	color: #232f3e;
}

/* FORM */
label {
	display: block;
	font-size: 13px;
	font-weight: bold;
	color: #333;
	margin-bottom: 8px;
}

input {
	width: 100%;
	padding: 13px;
	border: 1px solid #a6a6a6;
	border-radius: 4px;
	font-size: 15px;
	margin-bottom: 17px;
}

input:focus {
	outline: 2px solid #e77600;
	border-color: #e77600;
}

/* BUTTON */
button {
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

button:hover {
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

/* ORDER DETAILS */
.details {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 22px;
}

.detail-item label {
	font-size: 12px;
	color: #565959;
}

.detail-item p {
	font-size: 15px;
	font-weight: bold;
	overflow-wrap: anywhere;
}

.status {
	color: #067d62 !important;
}

/* HOME LINK */
.home {
	display: inline-block;
	margin: 5px 0 0;
	color: #007185;
	text-decoration: none;
	font-size: 14px;
	font-weight: bold;
}

.home:hover {
	text-decoration: underline;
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
	.track-card, .details-card {
		padding: 21px;
	}
	.details {
		grid-template-columns: 1fr;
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

		<!-- TRACK ORDER FORM -->

		<section class="track-card">

			<div class="heading">

				<span class="number">1</span>

				<h1>TRACK YOUR ORDER</h1>

			</div>

			<p class="error">${error}</p>

			<form action="${pageContext.request.contextPath}/track-order"
				method="post">

				<label for="orderId"> Enter your Order ID </label> <input
					id="orderId" type="text" name="orderId"
					placeholder="Example: ORD1234567890" required>

				<button type="submit">FIND MY ORDER</button>

			</form>

		</section>

		<!-- ORDER DETAILS -->

		<%
		if (request.getAttribute("order") != null) {
		%>

		<section class="details-card">

			<div class="heading">

				<span class="number">2</span>

				<h2>ORDER DETAILS</h2>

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

				<div class="detail-item">

					<label>ORDER STATUS</label>

					<p class="status">${order.orderStatus}</p>

				</div>

			</div>

		</section>

		<%
		}
		%>

		<a class="home" href="${pageContext.request.contextPath}/"> ← Back
			to ShopZone </a>

	</main>

	<footer class="footer"> © 2026 ShopZone Demo Shopping
		Application </footer>

</body>

</html>
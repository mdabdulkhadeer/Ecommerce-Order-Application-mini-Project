
package com.ecommerce.service;

import java.sql.Date;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ecommerce.dao.OrderDao;
import com.ecommerce.entity.OrderEntity;
import org.springframework.transaction.annotation.Transactional;

@Service
public class OrderService {

	@Autowired
	private OrderDao orderDao;

	// Placing a New Order
	@Transactional
	public OrderEntity placeOrder(OrderEntity orderEntity) {

		orderEntity.setOrderId("ORD" + UUID.randomUUID().toString().replace("-", "").substring(0, 10).toUpperCase());

		orderEntity.setOrderDate(new Date(System.currentTimeMillis()));
		
		// Setting exact order placement time
	    orderEntity.setOrderTime(new java.util.Date());
		
		orderEntity.setOrderStatus("PLACED");
		

		orderDao.save(orderEntity);

		return orderEntity;
	}

	// Getting Order By Id
	@Transactional(readOnly = true)
	public OrderEntity getOrder(String orderId) {

		return orderDao.findById(orderId == null ? "" : orderId.trim().toUpperCase()).orElse(null);

	}
}

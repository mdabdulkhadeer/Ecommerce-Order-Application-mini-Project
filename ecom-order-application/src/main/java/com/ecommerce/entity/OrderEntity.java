
package com.ecommerce.entity;

import java.util.Date;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;



@Entity
@Table(name = "ORDERS")
public class OrderEntity  {

    // Primary Key
    @Id
    @Column(name = "order_id", length = 20, nullable = false)
    private String orderId;

    // Customer Details
    @Column(name = "customer_name", length = 100, nullable = false)
    private String customerName;

    @Column(name = "mobile_number", length = 15, nullable = false)
    private String mobileNumber;

    
    @Column(name = "product_name", length = 150, nullable = false)
    private String productName;

    @Column(name = "quantity", nullable = false)
    private int quantity;

    
    @Column(name = "delivery_address", length = 500, nullable = false)
    private String deliveryAddress;

    // Order Details
    @Temporal(TemporalType.DATE)
    @Column(name = "order_date", nullable = false)
    private Date orderDate;
    
    @Temporal(TemporalType.TIME)
    @Column(name = "order_time")
    private Date orderTime;

    @Column(name = "order_status", length = 30, nullable = false)
    private String orderStatus;
    
    //---------------------------------------//

    
    //Simply Default Constructor
    public OrderEntity() {
		super();
	}
    
    @Enumerated(EnumType.STRING)
    private OrderStatus orderStats;

	// Getters and Setters

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getMobileNumber() {
        return mobileNumber;
    }

    public void setMobileNumber(String mobileNumber) {
        this.mobileNumber = mobileNumber;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public String getDeliveryAddress() {
        return deliveryAddress;
    }

    public void setDeliveryAddress(String deliveryAddress) {
        this.deliveryAddress = deliveryAddress;
    }

    public Date getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }

    public String getOrderStatus() {
        return orderStatus;
    }

    public void setOrderStatus(String orderStatus) {
        this.orderStatus = orderStatus;
    }
    
    public Date getOrderTime() {
        return orderTime;
    }

    public void setOrderTime(Date orderTime) {
        this.orderTime = orderTime;
    }
}

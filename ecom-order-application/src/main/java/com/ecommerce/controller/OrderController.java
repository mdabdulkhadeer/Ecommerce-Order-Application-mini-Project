package com.ecommerce.controller;

import java.util.regex.Pattern;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ecommerce.entity.OrderEntity;
import com.ecommerce.service.OrderService;

@Controller
public class OrderController 
{
	@Autowired
	OrderService orderService;
	
	//First Page for user to place Order
	@GetMapping({"/", "/place-order"})
	public String showPlaceOrder(Model model) 
	{
		System.out.println("1st  Show Place Order Is visible on server ");
		
	    model.addAttribute("order", new OrderEntity());
	    return "place-order";
	}
	
	//Processing and saving  the order
	@PostMapping("/place-order")
	public String placeOrder(@ModelAttribute("order") OrderEntity orderEntity, Model model) 
	{
		System.out.println("2nd Place Order Is visible on server ");

	    String anyWrongOccur = validate(orderEntity);

	    if (anyWrongOccur != null) 
	    {
	        model.addAttribute("error", anyWrongOccur);
	        return "place-order";
	    }

	    OrderEntity saved = orderService.placeOrder(orderEntity);

	    model.addAttribute("order", saved);

	    return "order-success";
	}
	
	//Showing the tracking page
	@GetMapping("/track-order")
	public String showTrackOrder()
	{
		System.out.println("3rd  Show track Order Is visible on server ");
		
	    return "track-order";
	}
	
	//Tracking Order based on OrderId
	@PostMapping("/track-order")
	public String trackOrder(@RequestParam("orderId") String orderId, Model model) 
	{
		System.out.println("4th  Track Order Is visible on server ");
		
	    if (orderId == null || orderId.trim().isEmpty())
	    {
	        model.addAttribute("error", "Enter an Order ID.");
	        return "track-order";
	    }

	    OrderEntity orderEntity = orderService.getOrder(orderId);

	    if (orderEntity == null)
	    {
	        model.addAttribute("error", "Order ID Not Found.");
	    } 
	    else
	    {
	        model.addAttribute("order", orderEntity);
	    }

	    return "track-order";
	}
	
	// Mobile number validation pattern
	private static final Pattern MOBILE_PATTERN = Pattern.compile("^[0-9]{10}$");
    
    //Blank check small method
    private boolean blank(String value)
    {
        return value == null || value.trim().isEmpty();
    }
    	
    //Validating Order that have placed
	private String validate(OrderEntity orderEntity) 
	{
		//mandatory details
	    if (blank(orderEntity.getCustomerName())
	          || blank(orderEntity.getMobileNumber())
	           || blank(orderEntity.getProductName())
	            || blank(orderEntity.getDeliveryAddress())) {
	
	        return "Complete The Form ";
	    }
	
	    // Validating phone number
	    if (!MOBILE_PATTERN.matcher(orderEntity.getMobileNumber().trim()).matches())
	    {
	
	        return "Mobile Number Invalid";
	    }
	
	    // Validating quantity
	    if (orderEntity.getQuantity() <= 0) {
	
	        return "Quantity Should be greater than zero";
	    }
	
	    return null;
	}
	



}

package com.ecommerce.dao;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.ecommerce.entity.OrderEntity;

@Repository
public interface OrderDao extends CrudRepository<OrderEntity, String>
{

}

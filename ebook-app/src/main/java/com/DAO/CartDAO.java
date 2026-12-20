package com.DAO;

import java.util.List;

import com.entity.Cart;

public interface CartDAO {

    boolean addCart(Cart c);

    boolean exists(int bid, int uid);

    List<Cart> getBookByUser(int userId);

    boolean deleteBook(int bid, int uid, int cid);
}

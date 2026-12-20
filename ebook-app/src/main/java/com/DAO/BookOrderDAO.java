package com.DAO;

import java.util.List;

import com.entity.BookOrder;

public interface BookOrderDAO {

    /** Saves all order rows and empties the user's cart in a single transaction. */
    boolean saveOrder(List<BookOrder> orders, int userId);

    List<BookOrder> getBook(String email);

    List<BookOrder> getAllOrder();
}

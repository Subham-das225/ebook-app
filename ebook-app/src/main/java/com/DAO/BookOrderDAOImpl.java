package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.DB.DBConnect;
import com.entity.BookOrder;

public class BookOrderDAOImpl implements BookOrderDAO {

    @Override
    public boolean saveOrder(List<BookOrder> orders, int userId) {
        String insert = "insert into book_order(order_id,user_name,email,phno,address,book_name,author,price,payment) "
                + "values(?,?,?,?,?,?,?,?,?)";
        Connection conn = DBConnect.getConn();
        try {
            conn.setAutoCommit(false);
            try (PreparedStatement ps = conn.prepareStatement(insert)) {
                for (BookOrder o : orders) {
                    ps.setString(1, o.getOrderId());
                    ps.setString(2, o.getUserName());
                    ps.setString(3, o.getEmail());
                    ps.setString(4, o.getPhno());
                    ps.setString(5, o.getFullAdd());
                    ps.setString(6, o.getBookName());
                    ps.setString(7, o.getAuthor());
                    ps.setString(8, o.getPrice());
                    ps.setString(9, o.getPaymentType());
                    ps.addBatch();
                }
                ps.executeBatch();
            }
            try (PreparedStatement clear = conn.prepareStatement("delete from cart where uid=?")) {
                clear.setInt(1, userId);
                clear.executeUpdate();
            }
            conn.commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            try {
                conn.rollback();
            } catch (Exception ignored) {
            }
            return false;
        } finally {
            try {
                conn.setAutoCommit(true);
            } catch (Exception ignored) {
            }
        }
    }

    private List<BookOrder> query(String sql, String... params) {
        List<BookOrder> list = new ArrayList<>();
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                ps.setString(i + 1, params[i]);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    BookOrder o = new BookOrder();
                    o.setId(rs.getInt("id"));
                    o.setOrderId(rs.getString("order_id"));
                    o.setUserName(rs.getString("user_name"));
                    o.setEmail(rs.getString("email"));
                    o.setPhno(rs.getString("phno"));
                    o.setFullAdd(rs.getString("address"));
                    o.setBookName(rs.getString("book_name"));
                    o.setAuthor(rs.getString("author"));
                    o.setPrice(rs.getString("price"));
                    o.setPaymentType(rs.getString("payment"));
                    list.add(o);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<BookOrder> getBook(String email) {
        return query("select * from book_order where email=? order by id desc", email);
    }

    @Override
    public List<BookOrder> getAllOrder() {
        return query("select * from book_order order by id desc");
    }
}

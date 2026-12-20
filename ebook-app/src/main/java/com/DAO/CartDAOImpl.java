package com.DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.DB.DBConnect;
import com.entity.Cart;

public class CartDAOImpl implements CartDAO {

    @Override
    public boolean addCart(Cart c) {
        String sql = "insert into cart(bid,uid,bookName,author,price,total_price) values(?,?,?,?,?,?)";
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement(sql)) {
            ps.setInt(1, c.getBid());
            ps.setInt(2, c.getUserId());
            ps.setString(3, c.getBookName());
            ps.setString(4, c.getAuthor());
            ps.setDouble(5, c.getPrice());
            ps.setDouble(6, c.getTotalPrice());
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean exists(int bid, int uid) {
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement("select 1 from cart where bid=? and uid=?")) {
            ps.setInt(1, bid);
            ps.setInt(2, uid);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Cart> getBookByUser(int userId) {
        List<Cart> list = new ArrayList<>();
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement("select * from cart where uid=? order by cid")) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Cart c = new Cart();
                    c.setCid(rs.getInt("cid"));
                    c.setBid(rs.getInt("bid"));
                    c.setUserId(rs.getInt("uid"));
                    c.setBookName(rs.getString("bookName"));
                    c.setAuthor(rs.getString("author"));
                    c.setPrice(rs.getDouble("price"));
                    c.setTotalPrice(rs.getDouble("total_price"));
                    list.add(c);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public boolean deleteBook(int bid, int uid, int cid) {
        String sql = "delete from cart where bid=? and uid=? and cid=?";
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement(sql)) {
            ps.setInt(1, bid);
            ps.setInt(2, uid);
            ps.setInt(3, cid);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}

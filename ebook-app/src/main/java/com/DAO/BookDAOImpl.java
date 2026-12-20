package com.DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.DB.DBConnect;
import com.entity.BookDtls;

public class BookDAOImpl implements BookDAO {

    private static BookDtls map(ResultSet rs) throws Exception {
        BookDtls b = new BookDtls();
        b.setBookId(rs.getInt("bookId"));
        b.setBookName(rs.getString("bookName"));
        b.setAuthor(rs.getString("author"));
        b.setPrice(rs.getDouble("price"));
        b.setBookCategory(rs.getString("bookCategory"));
        b.setStatus(rs.getString("status"));
        b.setPhotoName(rs.getString("photo"));
        b.setEmail(rs.getString("user_email"));
        return b;
    }

    /** Runs a query with optional String parameters and maps every row. */
    private List<BookDtls> query(String sql, Object... params) {
        List<BookDtls> list = new ArrayList<>();
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                ps.setObject(i + 1, params[i]);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(map(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public boolean addBooks(BookDtls b) {
        String sql = "insert into book_dtls(bookName,author,price,bookCategory,status,photo, user_email) values(?,?,?,?,?,?,?)";
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement(sql)) {
            ps.setString(1, b.getBookName());
            ps.setString(2, b.getAuthor());
            ps.setDouble(3, b.getPrice());
            ps.setString(4, b.getBookCategory());
            ps.setString(5, b.getStatus());
            ps.setString(6, b.getPhotoName());
            ps.setString(7, b.getEmail());
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<BookDtls> getAllBooks() {

        return query("select * from book_dtls order by bookId desc");
    }

    @Override
    public BookDtls getBookById(int id) {
        List<BookDtls> list = query("select * from book_dtls where bookId=?", id);
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public boolean updateEditBooks(BookDtls b) {
        String sql = "update book_dtls set bookName=?, author=?, price=?, status=? where bookId=?";
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement(sql)) {
            ps.setString(1, b.getBookName());
            ps.setString(2, b.getAuthor());
            ps.setDouble(3, b.getPrice());
            ps.setString(4, b.getStatus());
            ps.setInt(5, b.getBookId());
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteBooks(int id) {
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement("delete from book_dtls where bookId=?")) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<BookDtls> getNewBook() {
        return query("select * from book_dtls where bookCategory=? and status=? order by bookId desc limit 4",
                "New", "Active");
    }

    @Override
    public List<BookDtls> getRecentBooks() {
        return query("select * from book_dtls where status=? order by bookId desc limit 4", "Active");
    }

    @Override
    public List<BookDtls> getOldBooks() {
        return query("select * from book_dtls where bookCategory=? and status=? order by bookId desc limit 4",
                "Old", "Active");
    }

    @Override
    public List<BookDtls> getAllRecentBook() {
        return query("select * from book_dtls where status=? order by bookId desc", "Active");
    }

    @Override
    public List<BookDtls> getAllNewBook() {
        return query("select * from book_dtls where bookCategory=? and status=? order by bookId desc",
                "New", "Active");
    }

    @Override
    public List<BookDtls> getAllOldBook() {
        return query("select * from book_dtls where bookCategory=? and status=? order by bookId desc",
                "Old", "Active");
    }

    @Override
    public List<BookDtls> getBookByOld(String email, String category) {
        return query("select * from book_dtls where bookCategory=? and user_email=? order by bookId desc",
                category, email);
    }

    @Override
    public boolean oldBookDelete(String email, String category, int id) {
        String sql = "delete from book_dtls where bookCategory=? and user_email=? and bookId=?";
        try (PreparedStatement ps = DBConnect.getConn().prepareStatement(sql)) {
            ps.setString(1, category);
            ps.setString(2, email);
            ps.setInt(3, id);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<BookDtls> getBookBySearch(String keyword) {
        String like = "%" + keyword + "%";
        return query("select * from book_dtls where (bookName like ? or author like ? or bookCategory like ?) "
                + "and status=? order by bookId desc", like, like, like, "Active");
    }
}

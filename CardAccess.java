package com.mycompany.finalproject_brandonkerns.data;

import java.sql.*;
import java.util.*;
import java.io.InputStream;
import com.mycompany.finalproject_brandonkerns.model.Card;

public class CardAccess {

    private Connection getConnection() throws Exception {
        Properties props = new Properties();
        try (InputStream in = getClass().getClassLoader().getResourceAsStream("dbconfig.properties")) {
            if (in == null) {
                throw new RuntimeException("dbconfig.properties not found!");
            }
            props.load(in);
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(props.getProperty("db.url"), props.getProperty("db.user"), props.getProperty("db.password"));
        }
    }

    public boolean validateUser(String user, String pass) {
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE username = ? AND password = ?")) {
            ps.setString(1, user);
            ps.setString(2, pass);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (Exception e) {
            return false;
        }
    }

    public void registerUser(String user, String pass) {
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement("INSERT INTO users (username, password) VALUES (?, ?)")) {
            ps.setString(1, user);
            ps.setString(2, pass);
            ps.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public List<Card> getAllCards() {
        List<Card> list = new ArrayList<>();
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement("SELECT * FROM cards")) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return list;
    }

    public List<Card> searchCards(String query) {
        List<Card> list = new ArrayList<>();
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement("SELECT * FROM cards WHERE name LIKE ? OR set_name LIKE ?")) {
            ps.setString(1, "%" + query + "%");
            ps.setString(2, "%" + query + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return list;
    }

    public void addCard(Card c) {
        String sql = "INSERT INTO cards (name, card_type, set_name, artist, card_condition, market_value, image_url) VALUES (?,?,?,?,?,?,?)";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getName());
            ps.setString(2, c.getType());
            ps.setString(3, c.getSetName());
            ps.setString(4, c.getArtist());
            ps.setString(5, c.getCondition());
            ps.setDouble(6, c.getValue());
            ps.setString(7, c.getImageUrl());
            ps.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public void deleteCard(int id) {
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement("DELETE FROM cards WHERE id = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public Card getCardById(int id) {
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement("SELECT * FROM cards WHERE id = ?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapRow(rs);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return null;
    }

    private Card mapRow(ResultSet rs) throws SQLException {
        Card c = new Card();
        c.setId(rs.getInt("id"));
        c.setName(rs.getString("name"));
        c.setType(rs.getString("card_type"));
        c.setSetName(rs.getString("set_name"));
        c.setArtist(rs.getString("artist"));
        c.setCondition(rs.getString("card_condition"));
        c.setValue(rs.getDouble("market_value"));
        c.setImageUrl(rs.getString("image_url"));
        return c;
    }
}

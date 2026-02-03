package com.sms.daoimpl;

import com.sms.dao.AdminDAO;
import com.sms.models.Admin;
import com.sms.util.DBConnection;

import java.sql.*;

public class AdminDAOImpl implements AdminDAO {

	@Override
	public Admin login(String username, String password) {

	    Admin admin = null;

	    String sql = "SELECT id, username, email, role, profile_pic FROM admin WHERE username=? AND password=?";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, username);
	        ps.setString(2, password);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            admin = new Admin();
	            admin.setId(rs.getInt("id"));
	            admin.setUsername(rs.getString("username"));
	            admin.setEmail(rs.getString("email"));
	            admin.setRole(rs.getString("role"));
	            admin.setProfilePic(rs.getString("profile_pic")); //  FIX
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return admin;
	}


	

    public void updateProfile(Admin admin) {
    String sql = "UPDATE admin SET username=?, email=? WHERE id=?";
    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, admin.getUsername());
        ps.setString(2, admin.getEmail());
        ps.setInt(3, admin.getId());
        ps.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}

public void updatePassword(int id, String pass) {
    String sql = "UPDATE admin SET password=? WHERE id=?";
    try (Connection c = DBConnection.getConnection();
         PreparedStatement p = c.prepareStatement(sql)) {

        p.setString(1, pass);
        p.setInt(2, id);
        p.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}

public void updateProfilePic(int id, String pic) {
    String sql = "UPDATE admin SET profile_pic=? WHERE id=?";
    try (Connection c = DBConnection.getConnection();
         PreparedStatement p = c.prepareStatement(sql)) {

        p.setString(1, pic);
        p.setInt(2, id);
        p.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}

}


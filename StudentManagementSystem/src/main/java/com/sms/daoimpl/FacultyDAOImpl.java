package com.sms.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.sms.dao.FacultyDAO;
import com.sms.models.Faculty;
import com.sms.util.DBConnection;

public class FacultyDAOImpl implements FacultyDAO {

    private Connection con;

    public FacultyDAOImpl() {
        con = DBConnection.getConnection();
    }

    @Override
    public List<Faculty> getFacultyByDepartment(int deptId) {
        List<Faculty> list = new ArrayList<>();
        String sql = """
            SELECT f.*, d.d_name 
            FROM faculty f 
            JOIN department d ON f.dept_id = d.d_id 
            WHERE d_id = ?
        """;

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, deptId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Faculty f = new Faculty();
                f.setFacultyId(rs.getInt("faculty_id"));
                f.setName(rs.getString("name"));
                f.setEmail(rs.getString("email"));
                f.setDeptId(rs.getInt("dept_id"));
                f.setDeptName(rs.getString("d_name"));
                f.setHod(rs.getBoolean("is_hod"));
                list.add(f);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public void addFaculty(Faculty f) {
        String sql = "INSERT INTO faculty(name,email,dept_id) VALUES(?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, f.getName());
            ps.setString(2, f.getEmail());
            ps.setInt(3, f.getDeptId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Faculty getFacultyById(int id) {
        Faculty f = null;
        String sql = "SELECT * FROM faculty WHERE faculty_id=?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                f = new Faculty();
                f.setFacultyId(rs.getInt("faculty_id"));
                f.setName(rs.getString("name"));
                f.setEmail(rs.getString("email"));
                f.setDeptId(rs.getInt("dept_id"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    @Override
    public void updateFaculty(Faculty f) {
        String sql = "UPDATE faculty SET name=?, email=?, dept_id=? WHERE faculty_id=?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, f.getName());
            ps.setString(2, f.getEmail());
            ps.setInt(3, f.getDeptId());
            ps.setInt(4, f.getFacultyId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteFaculty(int id) {
        try (PreparedStatement ps =
                 con.prepareStatement("DELETE FROM faculty WHERE faculty_id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Faculty getHodByDepartment(int deptId) {

        Faculty hod = null;

        String sql = "SELECT * FROM faculty WHERE dept_id = ? AND is_hod = TRUE";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, deptId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                hod = new Faculty();
                hod.setFacultyId(rs.getInt("faculty_id"));
                hod.setName(rs.getString("name"));
                hod.setEmail(rs.getString("email"));
                hod.setDeptId(rs.getInt("dept_id"));
                hod.setRole(rs.getString("role"));
                hod.setHod(rs.getBoolean("is_hod"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return hod; // null if no HOD assigned
    }
    
    
    @Override
    public List<Faculty> getAllHods() {

        List<Faculty> list = new ArrayList<>();
        String sql = "SELECT faculty_id, name FROM faculty WHERE is_hod = 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Faculty f = new Faculty();
                f.setFacultyId(rs.getInt("faculty_id"));
                f.setName(rs.getString("name"));
                list.add(f);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

}

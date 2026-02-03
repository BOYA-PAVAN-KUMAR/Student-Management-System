package com.sms.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import com.sms.dao.StudentDAO;
import com.sms.models.Student;
import com.sms.util.DBConnection;

public class StudentDAOImpl implements StudentDAO {

    public void addStudent(Student s) throws Exception {

    	String sql = "INSERT INTO student VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, s.getId());
            ps.setString(2, s.getFirstname());
            ps.setString(3, s.getLastName());
            ps.setInt(4, s.getAge());
            ps.setString(5, s.getEmail());
            ps.setString(6, s.getBranch());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    @Override
    public List<Student> getAllStudents() throws SQLException {

        List<Student> list = new ArrayList<>();
        
        String sql = "SELECT * FROM student";
        
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            Student s = new Student();
            s.setId(rs.getInt("id"));
            s.setFirstname(rs.getString("firstname"));
            s.setLastName(rs.getString("lastname"));
            s.setAge(rs.getInt("age"));
            s.setEmail(rs.getString("email"));
            s.setBranch(rs.getString("branch"));

            list.add(s);
        }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public void deleteStudent(int id) throws SQLException {

        Connection con = DBConnection.getConnection();
        PreparedStatement ps =
            con.prepareStatement("DELETE FROM student WHERE id=?");
        ps.setInt(1, id);
        ps.executeUpdate();
        ps.close();
    }
    

	@Override
	public Student getStudentById(int id) throws SQLException {
		Student student = null;
        String sql = "SELECT * FROM student WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                student = new Student();
                student.setId(rs.getInt("id"));
                student.setFirstname(rs.getString("firstname"));
                student.setLastName(rs.getString("lastname"));
                student.setAge(rs.getInt("age"));
                student.setEmail(rs.getString("email"));
                student.setBranch(rs.getString("branch"));
            }
        }
        return student;
	}

	public void updateStudent(Student s) throws SQLException {

        String sql = "UPDATE student SET firstname=?, lastname=?, age=?, email=?, branch=? WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, s.getFirstname());
            ps.setString(2, s.getLastName());
            ps.setInt(3, s.getAge());
            ps.setString(4, s.getEmail());
            ps.setString(5, s.getBranch());
            ps.setInt(6, s.getId());

            ps.executeUpdate();
        }
    }

	@Override
	public int getTotalStudents() throws SQLException {

	    int count = 0;
	    String sql = "SELECT COUNT(*) FROM student";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        if (rs.next()) {
	            count = rs.getInt(1);
	        }
	    }
	    return count;
	}

	@Override
	public Map<String, Integer> getStudentCountByBranch() throws SQLException {

	    Map<String, Integer> map = new java.util.HashMap<>();
	    String sql = "SELECT branch, COUNT(*) FROM student GROUP BY branch";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            map.put(rs.getString("branch"), rs.getInt(2));
	        }
	    }
	    return map;
	}

	@Override
	public int getCountByBranch(String branch) throws SQLException {
	    String sql = "SELECT COUNT(*) FROM student WHERE branch=?";
	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, branch);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) return rs.getInt(1);
	    }
	    return 0;
	}

	@Override
    public List<Student> getStudentsByBranch(String branch) {

        List<Student> list = new ArrayList<>();
        String sql = "SELECT * FROM student WHERE branch=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, branch);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Student s = new Student();
                s.setId(rs.getInt("id"));
                s.setFirstname(rs.getString("firstname"));
                s.setLastName(rs.getString("lastname"));
                s.setAge(rs.getInt("age"));
                s.setEmail(rs.getString("email"));
                s.setBranch(rs.getString("branch"));
                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}

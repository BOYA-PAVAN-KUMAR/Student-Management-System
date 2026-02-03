package com.sms.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.sms.dao.DepartmentDAO;
import com.sms.models.Department;
import com.sms.util.DBConnection;

public class DepartmentDAOImpl implements DepartmentDAO {

	@Override
	public List<Department> getAllDepartments() {

		List<Department> list = new ArrayList<>();
		String sql = "SELECT * FROM department";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				Department d = new Department();
				d.setdId(rs.getInt("d_id"));
				d.setdName(rs.getString("d_name"));
				list.add(d);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public List<Department> getAllDepartmentsWithCount() {

		List<Department> list = new ArrayList<>();
		String sql =
				"SELECT d.d_id, d.d_name, COUNT(f.faculty_id) AS facultyCount, " +
						"h.name AS hodName " +
						"FROM department d " +
						"LEFT JOIN faculty f ON d.d_id = f.dept_id " +
						"LEFT JOIN faculty h ON d.hod_id = h.faculty_id " +
						"GROUP BY d.d_id";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				Department d = new Department();
				d.setdId(rs.getInt("d_id"));
				d.setdName(rs.getString("d_name"));
				d.setFacultyCount(rs.getInt("facultyCount"));
				d.setHodName(rs.getString("hodName")); 
				list.add(d);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public Department getDepartmentById(int deptId) {

		Department dept = null;

		String sql = "SELECT * FROM department WHERE d_id = ?";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, deptId);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				dept = new Department();
				dept.setdId(rs.getInt("d_id"));
				dept.setdName(rs.getString("d_name"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return dept;
	}

	@Override
    public boolean addDepartment(int deptId, String deptName, int hodId) {

        boolean status = false;
        String sql = "INSERT INTO department (d_id, d_name, hod_id) VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, deptId);
            ps.setString(2, deptName);
            ps.setInt(3, hodId);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }




}

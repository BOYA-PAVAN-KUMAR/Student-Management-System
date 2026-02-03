package com.sms.dao;

import java.util.List;
import com.sms.models.Department;

public interface DepartmentDAO {
    List<Department> getAllDepartments();
    List<Department> getAllDepartmentsWithCount();
	boolean addDepartment(int deptId, String deptName, int hodId);
}

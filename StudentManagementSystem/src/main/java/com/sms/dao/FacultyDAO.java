package com.sms.dao;

import com.sms.models.Faculty;
import java.util.List;

public interface FacultyDAO {
    List<Faculty> getFacultyByDepartment(int deptId);
    void addFaculty(Faculty faculty);
    Faculty getFacultyById(int id);
    void updateFaculty(Faculty faculty);
    void deleteFaculty(int id);
	Faculty getHodByDepartment(int deptId);
	List<Faculty> getAllHods();
}

package com.sms.dao;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import com.sms.models.Student;

public interface StudentDAO {
	
	public void addStudent(Student s) throws Exception;
	
	public List<Student> getAllStudents() throws SQLException;

	public void deleteStudent(int id) throws SQLException;
	
	Student getStudentById(int id) throws SQLException;
	
    void updateStudent(Student s) throws SQLException;
    
    int getTotalStudents() throws SQLException;
    
    int getCountByBranch(String branch) throws SQLException;

    Map<String, Integer> getStudentCountByBranch() throws SQLException;
    
    List<Student> getStudentsByBranch(String branch);
    
}

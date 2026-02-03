package com.sms.models;

public class Student {
	
	private int id;
	private String firstname;
    private String lastName;
    private int age;
    private String email;
    private String branch;
    
    public Student() {
    	
    }

	

	public Student(int id, String firstname, String lastName, int age, String email, String branch) {
		super();
		this.id = id;
		this.firstname = firstname;
		this.lastName = lastName;
		this.age = age;
		this.email = email;
		this.branch = branch;
	}



	public int getId() {
		return id;
	}



	public void setId(int id) {
		this.id = id;
	}

	public String getFirstname() {
		return firstname;
	}



	public void setFirstname(String firstname) {
		this.firstname = firstname;
	}

	public String getLastName() {
		return lastName;
	}



	public void setLastName(String lastName) {
		this.lastName = lastName;
	}



	public int getAge() {
		return age;
	}



	public void setAge(int age) {
		this.age = age;
	}



	public String getEmail() {
		return email;
	}



	public void setEmail(String email) {
		this.email = email;
	}



	public String getBranch() {
		return branch;
	}



	public void setBranch(String branch) {
		this.branch = branch;
	}

	@Override
	public String toString() {
		return "Student [id=" + id + ", firstname=" + firstname + ", lastName=" + lastName + ", age=" + age + ", email="
				+ email + ", branch=" + branch + "]";
	}
}

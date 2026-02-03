package com.sms.dao;

import com.sms.models.Admin;

public interface AdminDAO {
	Admin login(String username, String password);

}

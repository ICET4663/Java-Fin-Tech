package com.app.util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordUtil {
	public static String hashPassword(String password) {
		return BCrypt.hashpw(password, BCrypt.gensalt(12));
	}
	public static boolean checkPassword(String password, String hashedPassword) {
		return BCrypt.checkpw(password, hashedPassword) ;
	}
 public static void main(String[] args) {
	String result=PasswordUtil.hashPassword("Hardetolla@7");
	System.out.println(result);
	
}

}

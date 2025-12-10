package com.app.user.dao;

import com.app.user.model.User;
import com.app.util.dbconnect;
import org.mindrot.jbcrypt.BCrypt;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class UserDAO {
	public boolean insertUser(User user) throws SQLException, ClassNotFoundException {
		String sql = "INSERT INTO Users (user_id, first_name, last_name, email, u_password, phone_no, modification_date, entry_date) VALUES (?, ?, ?, ?, ?, ?, ?,?)";
		try (Connection conn = dbconnect.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
			stmt.setString(1, user.getUserId());
			stmt.setString(2, user.getFirstName());
			stmt.setString(3, user.getLastName());
			stmt.setString(4, user.getEmail());
			stmt.setString(5, user.getPassword());
			stmt.setString(6, user.getPhoneNo());
			stmt.setObject(7, user.getModificationDate());
			stmt.setObject(8, user.getEntryDate());
			return stmt.executeUpdate() > 0;
		}
	}

	public int updateUser(User user) throws ClassNotFoundException {
		String sql = "UPDATE users SET first_name=?, last_name=?, u_password=?,email=?,phone_no=?, modification_date=? WHERE user_id=?";
		int status = -1;

		try (Connection connect = dbconnect.getConnection(); PreparedStatement ps = connect.prepareStatement(sql)) {

			ps.setString(1, user.getFirstName());
			ps.setString(2, user.getLastName());
			ps.setString(3, user.getEmail());
			ps.setString(4, user.getPassword());
			ps.setString(5, user.getPhoneNo());
			ps.setString(6, user.getModificationDate());
			ps.setString(7, user.getUserId());

			status = ps.executeUpdate() > 0 ? 1: 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return status;
	}

	public User getUser(String UserId) throws ClassNotFoundException {
		String sql = "SELECT * FROM users WHERE user_id=?";
		User user = new User();

		
		try (
				Connection connect = dbconnect.getConnection(); 
				PreparedStatement ps = connect.prepareStatement(sql)) 
		{

			ps.setString(1, UserId);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				user.setUserId(rs.getString("user_id"));
				user.setFirstName(rs.getString("first_name"));
				user.setLastName(rs.getString("last_name"));
				user.setEmail(rs.getString("email"));
				user.setPhoneNo(rs.getString("phone_no"));
				user.setModificationDate(rs.getString("modification_date"));
				user.setEntryDate(rs.getString("entry_date"));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return user;
	}
	public int checkUser(String UserId) throws ClassNotFoundException {
		String sql = "SELECT * FROM users WHERE user_id=?";
		int status  = 0;

		
		try (
				Connection connect = dbconnect.getConnection(); 
				PreparedStatement ps = connect.prepareStatement(sql)) 
		{

			ps.setString(1, UserId);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
             				status = 1; // User exists
			} else {
				status = 0; 
					}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return status;
	}
	public boolean verifyUser(String email, String password) throws ClassNotFoundException {
		String sql = "SELECT u_password FROM users WHERE email=?";
		boolean status  = false;
		try (
			Connection connect = dbconnect.getConnection(); 
			PreparedStatement ps = connect.prepareStatement(sql)) 
		{
			ps.setString(1, email);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				String hashedPassword = rs.getString("u_password");
				status = BCrypt.checkpw(password, hashedPassword);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return status;
	}

	/**
	 * Verify a user by user_id (allow login with user id)
	 */
	public boolean verifyUserByUserId(String userId, String password) throws ClassNotFoundException {
		String sql = "SELECT u_password FROM users WHERE user_id=?";
		boolean status  = false;
		try (
			Connection connect = dbconnect.getConnection(); 
			PreparedStatement ps = connect.prepareStatement(sql)) 
		{
			ps.setString(1, userId);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				String hashedPassword = rs.getString("u_password");
				status = BCrypt.checkpw(password, hashedPassword);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return status;
	}


public ArrayList<User> getUserLimit(int dataNo) throws ClassNotFoundException {
		
		PreparedStatement ps =  null;
		ResultSet rs = null;
		ArrayList<User> users = new ArrayList<>();

		
		String sql = "SELECT * FROM users LIMIT ?";
		try {
		Connection connect = dbconnect.getConnection();
		   ps = connect.prepareStatement(sql);

		
	  
		
			ps.setInt(1, dataNo);
			 System.out.println(ps);
			rs = ps.executeQuery();
			
  
			while (rs.next()) {
				User user = new User();
				user.setUserId(rs.getString("user_id"));
				user.setFirstName(rs.getString("first_name"));
				user.setLastName(rs.getString("last_name"));
				user.setEmail(rs.getString("email"));
				user.setPhoneNo(rs.getString("phone_no"));
				user.setModificationDate(rs.getString("modification_date"));
				user.setEntryDate(rs.getString("entry_date"));
				users.add(user);
			}
           

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return users;
	}
	public ArrayList<User> getAllUsers() throws ClassNotFoundException {
		
		Statement statement = null;
		ResultSet rs = null;
		ArrayList<User> users = new ArrayList<>();

		
		String sql = "SELECT * FROM users";
		try {
		Connection connect = dbconnect.getConnection();

		
			statement = connect.createStatement();
			rs = statement.executeQuery(sql);
  
			while (rs.next()) {
				User user = new User();
				user.setUserId(rs.getString("user_id"));
				user.setFirstName(rs.getString("first_name"));
				user.setLastName(rs.getString("last_name"));
				user.setEmail(rs.getString("email"));
				user.setPhoneNo(rs.getString("phone_no"));
				user.setModificationDate(rs.getString("modification_date"));
				user.setEntryDate(rs.getString("entry_date"));
				users.add(user);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return users;
	}

	public boolean deleteUser(String userId) throws ClassNotFoundException {
		String sql = "DELETE FROM users WHERE user_id=?";
		try (Connection connect = dbconnect.getConnection(); PreparedStatement ps = connect.prepareStatement(sql)) {
			ps.setString(1, userId);
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}
	

	public static void main(String[] args) throws SQLException, ClassNotFoundException {
		UserDAO dao = new UserDAO();
		User user = new User();
		user.setUserId("UO9");
		user.setFirstName("segun");
		user.setLastName("dupe");
		user.setEmail("segundupe@gmail.com");
		user.setPassword("password13");
		user.setPhoneNo("08123453779");
		user.setModificationDate("2025-08-20");
		user.setEntryDate("2025-09-17");

		boolean stmt = dao.insertUser(user);

		System.out.println(stmt);

//	User fetched = dao.getUser("UO1");
//
//		System.out.println("Fetched: " + fetched.getFirstName());
//		System.out.println("Fetched: " + fetched.getLastName());
//		System.out.println("Fetched: " + fetched.getEmail());
//		System.out.println("Fetched: " + fetched.getPhoneNo());
//		System.out.println("Fetched: " + fetched.getModificationDate());
//		System.out.println("Fetched: " + fetched.getEntryDate());
		
		
	
		List<User> users= dao.getUserLimit(5);
		for(User us: users) {
			System.out.println("Fetched: " + us.getFirstName());
			System.out.println("Fetched: " + us.getLastName());
			System.out.println("Fetched: " + us.getEmail());
			System.out.println("Fetched: " + us.getPhoneNo());
			System.out.println("Fetched: " + us.getModificationDate());
			System.out.println("Fetched: " + us.getEntryDate());
		}
		}
	}
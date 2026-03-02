package com.gym.dao;

import java.sql.*;
import java.util.*;
import com.gym.model.Member;
import com.gym.util.DBConnection;

public class MemberDAOImpl implements MemberDAO {

    @Override
    public void addMember(Member m) {

        String sql = "INSERT INTO member(name, membershiptype, startdate, enddate) VALUES(?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, m.getName());
            ps.setString(2, m.getMembershipType());
            ps.setDate(3, m.getStartDate());
            ps.setDate(4, m.getEndDate());

            ps.executeUpdate();
            System.out.println("Member Added Successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Member> getAllMembers() {

        List<Member> list = new ArrayList<>();
        String sql = "SELECT * FROM member";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Member m = new Member();
                m.setId(rs.getInt("memberid"));   // 🔥 CHANGED
                m.setName(rs.getString("name"));
                m.setMembershipType(rs.getString("membershiptype"));  // 🔥 CHANGED
                m.setStartDate(rs.getDate("startdate"));               // 🔥 CHANGED
                m.setEndDate(rs.getDate("enddate"));                   // 🔥 CHANGED
                list.add(m);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public void deleteMember(int id) {

        String sql = "DELETE FROM member WHERE memberid=?";  // 🔥 CHANGED

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
            System.out.println("Member Deleted!");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
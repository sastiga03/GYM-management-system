package com.gym.dao;

import java.util.List;
import com.gym.model.Member;

public interface MemberDAO {

    void addMember(Member m);

    List<Member> getAllMembers();

    void deleteMember(int id);   // 🔴 ADD THIS
}
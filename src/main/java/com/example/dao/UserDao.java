package com.example.dao;

import com.example.entity.User;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;

@Repository
public interface UserDao {
    public void insert(@Param("user") User user);
    public void update(@Param("user") User user);
    public User selectByName(String name);
    public void deleteByName(String name);
    public ArrayList<User> userList();
}

package com.example.dao;

import com.example.entity.Team;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;

@Repository
public interface TeamDao {
    public void insert(@Param("team") Team team);
    public void update(@Param("team") Team team);
    public ArrayList<Team> selectByName(String name);
    public void deleteByName(String name);
    public ArrayList<Team> TeamList();
}

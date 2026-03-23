package com.example.dao;

import com.example.entity.Competition;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;

@Repository
public interface CompetitionDao {
    public void insert(@Param("competition") Competition competition);
    public void update(@Param("competition") Competition competition);
    public Competition selectByName(String name);
    public void deleteByName(String name);
    public ArrayList<Competition> competitionList();
}

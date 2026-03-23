package com.example.dao;

import com.example.entity.Award;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;

@Repository
public interface AwardDao {
//    public void insert(@Param("award") Award award);
//    public void update(@Param("award") Award award);
//    public Award selectByName(String name);
//    public void deleteByName(String name);
    public ArrayList<Award> awardList();
}

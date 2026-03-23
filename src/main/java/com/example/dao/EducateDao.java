package com.example.dao;

import com.example.entity.Competition;
import com.example.entity.Educate;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;

@Repository
public interface EducateDao {
    public void insert(@Param("educate") Educate educate);
    public void update(@Param("educate") Educate educate);
    public Educate selectByName(String name);
    public void deleteByName(String name);
    public ArrayList<Educate> educateList();
}

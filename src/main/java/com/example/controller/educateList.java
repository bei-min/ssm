package com.example.controller;

import com.example.dao.EducateDao;
import com.example.entity.Educate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;

@Controller
public class educateList {
    @Autowired
    private EducateDao educateDao;
    @RequestMapping(value = "/educateList" , method = RequestMethod.POST , produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> educate(HttpSession session) {
        ArrayList<Educate> all = educateDao.educateList();
        String ans = "[";
        for(Educate i : all) {
            ans += i.toJSON();
            ans += ',';
        }
        if(!all.isEmpty())
            ans = ans.substring(0, ans.length() - 1);
        ans += "]";
        return ResponseEntity.ok(ans);
    }
}

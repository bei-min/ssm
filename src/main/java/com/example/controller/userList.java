package com.example.controller;

import com.alibaba.fastjson.JSON;
import com.example.dao.UserDao;
import com.example.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;

@Controller
public class userList {
    @Autowired
    private UserDao userDao;
    @RequestMapping(value = "/userList" , method = RequestMethod.POST, produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> user(HttpSession session) {
        ArrayList<User> Alluser = userDao.userList();

        String ans = "[";
        for(User i : Alluser) {
            ans += i.toJSON();
            ans += ',';
        }
        if(!Alluser.isEmpty())
            ans = ans.substring(0, ans.length() - 1);
        ans += "]";
        return ResponseEntity.ok(ans);
    }
}

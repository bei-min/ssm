package com.example.controller;
import com.alibaba.fastjson.JSON;
import com.example.dao.UserDao;
import com.example.entity.User;

import org.mortbay.jetty.Response;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

@Controller
public class Login {
    @Autowired
    private UserDao userDao;
    @RequestMapping(value = "/login", method = RequestMethod.POST, produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> login(@RequestParam("name") String uname,
                                        @RequestParam("password") String password,
                                        HttpSession session) {
        User oldUser = userDao.selectByName(uname);

        if(oldUser != null && oldUser.getPassword().equals(password)){
            return ResponseEntity.ok(oldUser.toJSON());
        }
        return null;
    }
}

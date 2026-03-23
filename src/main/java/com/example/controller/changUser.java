package com.example.controller;

import com.example.dao.UserDao;
import com.example.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class changUser {
    @Autowired
    private UserDao userDao;
    @RequestMapping(value = "/changUser" , method = RequestMethod.POST)
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> insertUser(@RequestParam("name") String uname,
                                             @RequestParam("oldpass") String oldpass,
                                             @RequestParam("password") String password,
                                             HttpSession session) {
        User old = userDao.selectByName(uname);
        if(old.getPassword().equals(oldpass)){
            User newUser = User.builder().name(uname).password(password).level(0).build();
            System.out.println(newUser);
            userDao.update(newUser);
            return ResponseEntity.ok("yes");
        }
        return ResponseEntity.ok("no");
    }
}

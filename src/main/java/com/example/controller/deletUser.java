package com.example.controller;

import com.example.dao.UserDao;
import com.example.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class deletUser {
    @Autowired
    private UserDao userDao;
    @RequestMapping(value = "/deletUser" , method = RequestMethod.POST)
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> insertUser(@RequestParam("name") String uname,
                                             @RequestParam("password") String password,
                                             HttpSession session) {
        User oldUser = userDao.selectByName(uname);
        if (oldUser != null) {
            userDao.deleteByName(uname);
            return ResponseEntity.ok("yes");
        }
        return ResponseEntity.ok("no");
    }
}

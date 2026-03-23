package com.example.controller;

import com.example.dao.UserDao;
import com.example.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpSession;

@Controller
public class selectUser {
    @Autowired
    private UserDao userDao;
    @RequestMapping(value = "/selectUser" , method = RequestMethod.POST, produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> insertUser(@RequestParam("name") String uname,
                                             HttpSession session) {
        User oldUser = userDao.selectByName(uname);
        return ResponseEntity.ok(oldUser.toJSON());
    }
}

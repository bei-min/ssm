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
public class Register {
    @Autowired
    private UserDao userDao;
    @RequestMapping(value = "/insertUser" , method = RequestMethod.POST, produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> insertUser(@RequestParam("name") String uname,
                                             @RequestParam("cfname") String cfname,
                                            @RequestParam("password") String password,
                                             @RequestParam("cfpoint") Integer cfpoint,
                                            HttpSession session) {
        User oldUser = userDao.selectByName(uname);
        if (oldUser != null) {
            return ResponseEntity.ok("no");
        }
        User user = User.builder().name(uname).password(password).cfname(cfname).level(0).cfpoint(cfpoint).classpoint(0).awardpoint(0).build();
        userDao.insert(user);
        return ResponseEntity.ok("yes");
    }
}

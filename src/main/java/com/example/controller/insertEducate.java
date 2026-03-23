package com.example.controller;

import com.example.dao.EducateDao;
import com.example.entity.Educate;
import com.example.util.CharChange;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class insertEducate {
    @Autowired
    private EducateDao educateDao;
    @RequestMapping(value = "/insertEducate" , method = RequestMethod.POST, produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> Educate(@RequestParam("time") String time,
                                            @RequestParam("name") String name,
                                             @RequestParam("theme") String theme,
                                            @RequestParam("type") String type,
                                            @RequestParam("level") String level,
                                             @RequestParam("place") String place,
                                              @RequestParam("teacher") String teacher,
                                             HttpSession session) {
        Educate oldEducate = educateDao.selectByName(name);
        if (oldEducate != null) {
            return ResponseEntity.ok("no");
        }
        Educate educate = Educate.builder().time(time).name(name).theme(theme).type(type).level(level).place(place).teacher(teacher).build();
        educateDao.insert(educate);
        return ResponseEntity.ok("yes");
    }
}

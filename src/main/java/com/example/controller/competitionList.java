package com.example.controller;

import com.example.dao.CompetitionDao;
import com.example.entity.Competition;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;

@Controller
public class competitionList {
    @Autowired
    private CompetitionDao competitionDao;
    @RequestMapping(value = "/competitionList" , method = RequestMethod.POST , produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> competition(HttpSession session) {
        ArrayList<Competition> all = competitionDao.competitionList();

        String ans = "[";
        for(Competition i : all) {
            ans += i.toJSON();
            ans += ',';
        }
        if(!all.isEmpty())
            ans = ans.substring(0, ans.length() - 1);
        ans += "]";
        return ResponseEntity.ok(ans);
    }
}

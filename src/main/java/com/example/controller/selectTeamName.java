package com.example.controller;

import com.example.dao.CompetitionDao;
import com.example.dao.TeamDao;
import com.example.entity.Team;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;

@Controller
public class selectTeamName {
    @Autowired
    private TeamDao teamDao;
    @RequestMapping(value = "/selectTeamName", method = RequestMethod.POST, produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> Team(@RequestParam("compname") String compname,
                                        HttpSession session) {
        ArrayList<Team> oldTeam = teamDao.selectByName(compname);
        String ans = "[";
        boolean flag = false;
        for(Team i : oldTeam){
            ans += i.toJSON();
            ans += ',';
            flag = true;
        }
        if(flag)
            ans = ans.substring(0, ans.length() - 1);
        ans += "]";
        return ResponseEntity.ok(ans);
    }
}

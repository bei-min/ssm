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
public class insertTeam {
    @Autowired
    private TeamDao teamDao;
    @Autowired
    private CompetitionDao competitionDao;
    @RequestMapping(value = "/insertTeam", method = RequestMethod.POST, produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> Team(@RequestParam("username") String username,
                                        @RequestParam("compname") String compname,
                                       @RequestParam("teamcnt") Integer teamcnt,
                                       HttpSession session) {
        if(teamcnt == 0){
            return ResponseEntity.ok("请选择队伍");
        }
        ArrayList<Team> oldteam = teamDao.selectByName(compname);
        for(Team i : oldteam){
            if(i.getUsername().equals(username)){
                return ResponseEntity.ok("已报名");
            }
        }
        Team team = Team.builder().username(username).compname(compname).teamcnt(teamcnt).build();
        teamDao.insert(team);
        return ResponseEntity.ok("yes");
    }
}

package com.example.controller;
import com.alibaba.fastjson.JSON;
import com.example.dao.CompetitionDao;
import com.example.dao.TeamDao;
import com.example.entity.Team;

import org.mortbay.jetty.Response;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;

@Controller
public class selectTeam {
    @Autowired
    private TeamDao teamDao;
    @Autowired
    private CompetitionDao competitionDao;
    @RequestMapping(value = "/selectTeam", method = RequestMethod.POST, produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> Team(@RequestParam("compname") String compname,
                                        HttpSession session) {
        ArrayList<Team> oldTeam = teamDao.selectByName(compname);
        Integer number = competitionDao.selectByName(compname).getNumber();
        Integer maxteam = competitionDao.selectByName(compname).getMaxteam();

        int[] st = new int[10010];
        for(int i = 1 ; i <= maxteam ; i ++)
            st[i] = 0;
        for(Team i : oldTeam)
            st[i.getTeamcnt()] ++;

        String ans = "[";
        boolean flag = false;
        for(int i = 1 ; i <= maxteam ; i ++){
            if(st[i] < number){
                ans += "" + i;
                ans += ',';
                flag = true;
            }
        }
        if(flag)
            ans = ans.substring(0, ans.length() - 1);
        ans += "]";
        return ResponseEntity.ok(ans);
    }
}

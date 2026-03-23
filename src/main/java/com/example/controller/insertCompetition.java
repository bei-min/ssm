package com.example.controller;

import com.example.dao.CompetitionDao;
import com.example.entity.Competition;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpSession;

@Controller
public class insertCompetition {
    @Autowired
    private CompetitionDao competitionDao;
    @RequestMapping(value = "/insertCompetition" , method = RequestMethod.POST , produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> competition(@RequestParam("name") String uname,
                                             @RequestParam("brief") String brief,
                                            @RequestParam("type") String type,
                                            @RequestParam("range") String range,
                                             @RequestParam("number") Integer number,
                                              @RequestParam("maxteam") Integer maxteam,
                                            @RequestParam("url") String url,
                                             HttpSession session) {
        Competition oldcompetition = competitionDao.selectByName(uname);
        if (oldcompetition != null) {
            return ResponseEntity.ok("no");
        }
        Competition competition = Competition.builder().name(uname).brief(brief).type(type).range(range).number(number).maxteam(maxteam).url(url).build();
        competitionDao.insert(competition);
        return ResponseEntity.ok("yes");
    }
}

package com.example.controller;

import com.example.dao.AwardDao;
import com.example.entity.Award;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;

@Controller
public class awardList {
    @Autowired
    private AwardDao awardDao;
    @RequestMapping(value = "/awardList" , method = RequestMethod.POST , produces = "text/html; charset=UTF-8")
    @ResponseBody
    @CrossOrigin(origins = "*")
    public ResponseEntity<String> award(HttpSession session) {
        ArrayList<Award> all = awardDao.awardList();
        String ans = "[";
        for(Award i : all) {
            ans += i.toJSON();
            ans += ',';
        }
        if(!all.isEmpty())
            ans = ans.substring(0, ans.length() - 1);
        ans += "]";
        return ResponseEntity.ok(ans);
    }
}

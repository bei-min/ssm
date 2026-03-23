package com.example.entity;

import lombok.*;

import java.io.Serializable;

/**
 * 用户实体类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@ToString
@EqualsAndHashCode
@Builder
public class Team implements Serializable {
    private String username;
    private String compname;
    private Integer teamcnt;
    public String toJSON(){
        return '{' + "\"username\" :" + '"' + username + '"' + " , "
                +  "\"compname\" :" + '"' + compname + '"' +  " , "
                +  "\"teamcnt\" :" + '"' + teamcnt + '"' +  "}";
    }
}

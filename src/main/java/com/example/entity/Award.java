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
public class Award implements Serializable {
    private String compname;
    private String username;
    private String type;
    private String range;
    private String level;

    public String toJSON(){
        return '{'
                + "\"compname\" :" + '"' + compname + '"' + " , "
                +  "\"username\" :" + '"' + username + '"' +  " , "
                +  "\"type\" :" + '"' + type + '"' + " , "
                +  "\"range\" :" + '"' + range + '"' + " , "
                +  "\"level\" :" + '"' + level + '"' +
                "}";
    }
}

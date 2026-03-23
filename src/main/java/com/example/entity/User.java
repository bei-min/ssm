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
public class User implements Serializable {
    private String name;
    private String password;
    private String cfname;
    private Integer level;
    private Integer cfpoint;
    private Integer classpoint;
    private Integer awardpoint;

    public String toJSON(){
        return '{' + "\"name\" :" + '"' + name + '"' + " , "
                +  "\"password\" :" + '"' + password + '"' +  " , "
                +  "\"cfname\" :" + '"' + cfname + '"' +  " , "
                +  "\"level\" :" + '"' + level + '"' +  " , "
                +  "\"cfpoint\" :" + '"' + cfpoint + '"' +  " , "
                +  "\"classpoint\" :" + '"' + classpoint + '"' +  " , "
                +  "\"awardpoint\" :" + '"' + awardpoint + '"'
                +  "}";
    }
}

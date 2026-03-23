package com.example.entity;

import com.example.utils.Time;
import lombok.*;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
@ToString
@EqualsAndHashCode
@Builder
public class Educate implements Serializable {
    private String time;
    private String name ;
    private String theme;
    private String type;
    private String level;
    private String place;
    private String teacher;

    public String toJSON(){
        return '{'
                + "\"time\" :" + '"' + time + '"' + " , "
                +  "\"name\" :" + '"' + name + '"' +  " , "
                +  "\"theme\" :" + '"' + theme + '"' + " , "
                +  "\"type\" :" + '"' + type+ '"' + " , "
                +  "\"level\" :" + '"' + level + '"' + " , "
                +  "\"place\" :" + '"' + place + '"' + " , "
                +  "\"teacher\" :" + '"' + teacher + '"' +
                "}";
    }
}

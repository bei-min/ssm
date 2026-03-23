package com.example.entity;

import com.example.util.CharChange;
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
public class Competition implements Serializable {
    private String name;
    private String brief;
    private String type;
    private String range;
    private Integer number;
    private Integer maxteam;
    private String url;

    public String toJSON(){
        return '{'
                + "\"name\" :" + '"' + name + '"' + " , "
                +  "\"brief\" :" + '"' + brief + '"' +  " , "
                +  "\"type\" :" + '"' + type + '"' + " , "
                +  "\"range\" :" + '"' + range + '"' + " , "
                +  "\"number\" :" + '"' + number + '"' + " , "
                +  "\"maxteam\" :" + '"' + maxteam + '"' + " , "
                +  "\"url\" :" + '"' + url + '"' +
                "}";
    }
}

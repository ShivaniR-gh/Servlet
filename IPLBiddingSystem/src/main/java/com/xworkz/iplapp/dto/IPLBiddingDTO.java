package com.xworkz.iplapp.dto;

import lombok.*;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@ToString
@Data
public class IPLBiddingDTO {
    private String name;
    private int age;
    private String playerType;
    private String state;
    private Double battingAvg;
    private Double bowlingAvg;
    private Integer numberOfStumps;
}

package com.xworkz.iplapp.dto;

import lombok.*;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@ToString
@Data
public class TeamDTO {
    private String name;
    private String email;

    public TeamDTO(int id, String name, String email) {
        this.name = name;
        this.email =email;
    }
}

package com.xworkz.iplapp.service;

import com.xworkz.iplapp.dto.TeamDTO;

public interface TeamService {
    TeamDTO validateTeamEmail(String email);
}

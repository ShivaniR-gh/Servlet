package com.xworkz.iplapp.dao;

import com.xworkz.iplapp.dto.TeamDTO;

public interface TeamDAO {
    TeamDTO findByEmail(String email);
}

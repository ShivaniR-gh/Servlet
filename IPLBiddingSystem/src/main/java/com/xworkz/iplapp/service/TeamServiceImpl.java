package com.xworkz.iplapp.service;

import com.xworkz.iplapp.dao.TeamDAO;
import com.xworkz.iplapp.dao.TeamDAOImpl;
import com.xworkz.iplapp.dto.TeamDTO;

public class TeamServiceImpl implements TeamService {

    private TeamDAO teamDAO = new TeamDAOImpl();

        @Override
        public TeamDTO validateTeamEmail(String email) {

            if (email == null || email.trim().isEmpty()) {
                throw new RuntimeException("Email is required");
            }

            TeamDTO team = teamDAO.findByEmail(email);

            if (team == null) {
                throw new RuntimeException("Email does not exist");
            }

            return team; // VALID EMAIL
        }
    }


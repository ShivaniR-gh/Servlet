package com.xworkz.iplapp.servlets;

import com.xworkz.iplapp.dao.IPLDAO;
import com.xworkz.iplapp.dao.IPLDAOImpl;
import com.xworkz.iplapp.dto.IPLBiddingDTO;
import com.xworkz.iplapp.dto.TeamDTO;
import com.xworkz.iplapp.service.TeamService;
import com.xworkz.iplapp.service.TeamServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/teamLogin")
public class TeamLoginServlet extends HttpServlet {

    private TeamService teamService = new TeamServiceImpl();
    private IPLDAO iplDAO = new IPLDAOImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");

        try {

            TeamDTO teamDTO = teamService.validateTeamEmail(email);


            List<IPLBiddingDTO> players = iplDAO.getAllPlayers();


            req.setAttribute("team", teamDTO);
            req.setAttribute("players", players);


            req.getRequestDispatcher("/teamPage.jsp").forward(req, resp);

        } catch (RuntimeException | IOException e) {
            req.setAttribute("errorMessage", e.getMessage());
            req.getRequestDispatcher("/bidLogin.jsp").forward(req, resp);
        }
    }
}

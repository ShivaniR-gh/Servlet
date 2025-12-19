package com.xworkz.iplapp.servlets;

import com.xworkz.iplapp.dto.IPLBiddingDTO;
import com.xworkz.iplapp.exception.DataDuplicateException;
import com.xworkz.iplapp.exception.DataInvalidException;
import com.xworkz.iplapp.service.IPLBiddingService;
import com.xworkz.iplapp.service.IPLBiddingServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(urlPatterns = "/register" , loadOnStartup = 1)
public class IPLBiddingServlets extends HttpServlet {

    IPLBiddingService  iplBiddingService = new IPLBiddingServiceImpl();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/html");

        String name = req.getParameter("name");
        String ageStr = req.getParameter("age");
        String playerType = req.getParameter("playerType");
        String state = req.getParameter("state");

        String battingAvgStr = req.getParameter("battingAvg");
        String bowlingAvgStr = req.getParameter("bowlingAvg");
        String stumpsStr = req.getParameter("numberOfStumps");

        int age = Integer.parseInt(ageStr); // age always required

        Double battingAvg = null;
        Double bowlingAvg = null;
        Integer numberOfStumps = null;

        if (battingAvgStr != null && !battingAvgStr.trim().isEmpty()) {
            battingAvg = Double.parseDouble(battingAvgStr);
        }

        if (bowlingAvgStr != null && !bowlingAvgStr.trim().isEmpty()) {
            bowlingAvg = Double.parseDouble(bowlingAvgStr);
        }

        if (stumpsStr != null && !stumpsStr.trim().isEmpty()) {
            numberOfStumps = Integer.parseInt(stumpsStr);
        }

        IPLBiddingDTO iplBiddingDTO = new IPLBiddingDTO(
                name,
                age,
                playerType,
                state,
                battingAvg,
                bowlingAvg,
                numberOfStumps
        );

        req.setAttribute("ipl", iplBiddingDTO);

        try {
            iplBiddingService.validateAndSave(iplBiddingDTO);
            req.setAttribute("successMessage", "The entered data is valid");

        } catch (DataDuplicateException e) {
            req.setAttribute("errorMessage", "The name already exists");

        } catch (DataInvalidException e) {
            req.setAttribute("errorMessage2", "The data is invalid");
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        req.getRequestDispatcher("Response.jsp").forward(req, resp);
    }

}

package com.xworkz.iplapp.dao;

import com.xworkz.iplapp.dto.TeamDTO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import static com.xworkz.iplapp.DBConstant.DBConstant.*;

public class TeamDAOImpl implements TeamDAO {

    @Override
    public TeamDTO findByEmail(String email) {

        String sql = "SELECT * FROM team WHERE email = ?";

        try (Connection con = DriverManager.getConnection(
                URL.getValue(), USER.getValue(), PASSWORD.getValue());
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new TeamDTO(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // email NOT found
    }
}

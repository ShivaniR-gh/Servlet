package com.xworkz.iplapp.dao;

import com.xworkz.iplapp.dto.IPLBiddingDTO;
import lombok.SneakyThrows;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import static com.xworkz.iplapp.DBConstant.DBConstant.*;

public class IPLDAOImpl implements IPLDAO{

    @Override
    public boolean save(IPLBiddingDTO iplBiddingDTO) throws SQLException {

        String sql = "insert into ipl (name , age ,  playerType , state , battingAvg , bowlingAvg , numberOfStumps ) values (?,?,?,?,?,?,?)";
        try (Connection connection = DriverManager.getConnection(URL.getValue(), USER.getValue(), PASSWORD.getValue())) {

            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, iplBiddingDTO.getName());
            ps.setInt(2, iplBiddingDTO.getAge());
            ps.setString(3, iplBiddingDTO.getPlayerType());
            ps.setString(4, iplBiddingDTO.getState());
            if (iplBiddingDTO.getBattingAvg() != null) {
                ps.setDouble(5, iplBiddingDTO.getBattingAvg());
            } else {
                ps.setNull(5, Types.DOUBLE);
            }

            // Bowling Avg
            if (iplBiddingDTO.getBowlingAvg() != null) {
                ps.setDouble(6, iplBiddingDTO.getBowlingAvg());
            } else {
                ps.setNull(6, Types.DOUBLE);
            }

            // Number of Stumps
            if (iplBiddingDTO.getNumberOfStumps() != null) {
                ps.setInt(7, iplBiddingDTO.getNumberOfStumps());
            } else {
                ps.setNull(7, Types.INTEGER);
            }
            int rows = ps.executeUpdate();
            System.out.println(rows);
            return rows > 0;
        }
    }

    @SneakyThrows
    @Override
    public boolean isDuplicate(IPLBiddingDTO iplBiddingDTO) {

        String sql = "Select count(*) from ipl where name = ?";
        try (Connection connection =DriverManager.getConnection(URL.getValue(), USER.getValue(), PASSWORD.getValue())){
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1,iplBiddingDTO.getName());
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                int count = rs.getInt(1);
                System.out.println("The count of duplications is " + count);
                return count > 0;
            }
        }
        return false;
    }

    @Override
    public List<IPLBiddingDTO> getAllPlayers() {

        List<IPLBiddingDTO> list = new ArrayList<>();
        String sql = "SELECT * FROM ipl";

        try (Connection con = DriverManager.getConnection(
                URL.getValue(), USER.getValue(), PASSWORD.getValue());
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Double battingAvg = rs.getDouble("battingAvg");
                if (rs.wasNull()) battingAvg = null;

                Double bowlingAvg = rs.getDouble("bowlingAvg");
                if (rs.wasNull()) bowlingAvg = null;

                Integer stumps = rs.getInt("numberOfStumps");
                if (rs.wasNull()) stumps = null;

                IPLBiddingDTO dto = new IPLBiddingDTO(
                        rs.getString("name"),
                        rs.getInt("age"),
                        rs.getString("playerType"),
                        rs.getString("state"),
                        battingAvg,
                        bowlingAvg,
                        stumps
                );

                list.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }


    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // Load driver
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }
    }
}

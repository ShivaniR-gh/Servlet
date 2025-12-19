package com.xworkz.iplapp.dao;

import com.xworkz.iplapp.dto.IPLBiddingDTO;

import java.sql.SQLException;
import java.util.List;

public interface IPLDAO {
    boolean save(IPLBiddingDTO iplBiddingDTO) throws SQLException;

    boolean isDuplicate(IPLBiddingDTO iplBiddingDTO);
    List<IPLBiddingDTO> getAllPlayers();
}

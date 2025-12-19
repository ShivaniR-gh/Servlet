package com.xworkz.iplapp.service;

import com.xworkz.iplapp.dto.IPLBiddingDTO;

import java.sql.SQLException;

public interface IPLBiddingService {
    boolean validateAndSave(IPLBiddingDTO iplBiddingDTO) throws SQLException;

}

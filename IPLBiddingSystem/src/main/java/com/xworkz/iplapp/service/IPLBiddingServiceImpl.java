package com.xworkz.iplapp.service;

import com.xworkz.iplapp.dao.IPLDAO;
import com.xworkz.iplapp.dao.IPLDAOImpl;
import com.xworkz.iplapp.dto.IPLBiddingDTO;
import com.xworkz.iplapp.exception.DataDuplicateException;
import com.xworkz.iplapp.exception.DataInvalidException;

import java.sql.SQLException;

public class IPLBiddingServiceImpl implements IPLBiddingService{

    public IPLBiddingServiceImpl(){
        System.out.println("The IPLBiddingServiceImpl object is created ");
    }

    @Override
    public boolean validateAndSave(IPLBiddingDTO iplBiddingDTO) throws SQLException {

        IPLDAO ipldao = new IPLDAOImpl();
        final boolean isInvalid = isInvalid(iplBiddingDTO);

        if(isInvalid){
            throw new DataInvalidException("The given data invalid ");
        }else {
            if(ipldao.isDuplicate(iplBiddingDTO)){
                throw new DataDuplicateException("The name already exists");
            }
            return ipldao.save(iplBiddingDTO);

        }
    }



    private static boolean isInvalid(IPLBiddingDTO dto) {

        if (dto == null) return true;

        if (dto.getName() == null || dto.getName().trim().isEmpty()) {
            return true;
        }

        if (dto.getAge() <= 0 || dto.getAge() > 60) {
            return true;
        }

        if (dto.getPlayerType() == null || dto.getPlayerType().trim().isEmpty()) {
            return true;
        }

        if (dto.getState() == null || dto.getState().trim().length() < 3) {
            return true;
        }

        String type = dto.getPlayerType();


        if ("BATSMAN".equalsIgnoreCase(type)) {
            if (dto.getBattingAvg() == null || dto.getBattingAvg() <= 0) {
                return true;
            }
        }

        if ("BOWLER".equalsIgnoreCase(type)) {
            if (dto.getBowlingAvg() == null || dto.getBowlingAvg() <= 0) {
                return true;
            }
        }

        if ("WICKET_KEEPER".equalsIgnoreCase(type)) {
            if (dto.getNumberOfStumps() == null || dto.getNumberOfStumps() <= 0) {
                return true;
            }
        }

        if ("ALL_ROUNDER".equalsIgnoreCase(type)) {
            if (dto.getBattingAvg() == null || dto.getBattingAvg() <= 0 ||
                    dto.getBowlingAvg() == null || dto.getBowlingAvg() <= 0 ||
                    dto.getNumberOfStumps() == null || dto.getNumberOfStumps() < 0) {
                return true;
            }
        }

        return false;
    }

}

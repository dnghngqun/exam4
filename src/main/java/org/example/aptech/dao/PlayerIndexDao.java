package org.example.aptech.dao;

import org.example.aptech.model.PlayerIndex;
import org.example.aptech.util.DbUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlayerIndexDao {
    private Connection connection;

    public PlayerIndexDao() {
        connection = DbUtil.getConnection();
    }

    public List<PlayerIndex> getAllPlayerIndexes() {
        List<PlayerIndex> playerIndexes = new ArrayList<>();
        try {
            Statement statement = connection.createStatement();
            ResultSet rs = statement.executeQuery("SELECT * FROM player_index");
            while (rs.next()) {
                PlayerIndex playerIndex = new PlayerIndex();
                playerIndex.setId(rs.getInt("id"));
                playerIndex.setPlayerId(rs.getInt("player_id"));
                playerIndex.setIndexerId(rs.getInt("index_id")); // Note: using index_id from database
                playerIndex.setValue(rs.getFloat("value"));
                playerIndexes.add(playerIndex);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return playerIndexes;
    }

    public List<PlayerIndex> getPlayerIndexesByPlayerId(int playerId) {
        List<PlayerIndex> playerIndexes = new ArrayList<>();
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("SELECT * FROM player_index WHERE player_id=?");
            preparedStatement.setInt(1, playerId);
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                PlayerIndex playerIndex = new PlayerIndex();
                playerIndex.setId(rs.getInt("id"));
                playerIndex.setPlayerId(rs.getInt("player_id"));
                playerIndex.setIndexerId(rs.getInt("index_id")); // Note: using index_id from database
                playerIndex.setValue(rs.getFloat("value"));
                playerIndexes.add(playerIndex);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return playerIndexes;
    }

    public void addPlayerIndex(PlayerIndex playerIndex) {
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("INSERT INTO player_index(player_id, index_id, value) VALUES (?, ?, ?)");
            preparedStatement.setInt(1, playerIndex.getPlayerId());
            preparedStatement.setInt(2, playerIndex.getIndexerId()); // Will be mapped to index_id in database
            preparedStatement.setFloat(3, playerIndex.getValue());
            preparedStatement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updatePlayerIndex(PlayerIndex playerIndex) {
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("UPDATE player_index SET player_id=?, index_id=?, value=? WHERE id=?");
            preparedStatement.setInt(1, playerIndex.getPlayerId());
            preparedStatement.setInt(2, playerIndex.getIndexerId()); // Will be mapped to index_id in database
            preparedStatement.setFloat(3, playerIndex.getValue());
            preparedStatement.setInt(4, playerIndex.getId());
            preparedStatement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deletePlayerIndex(int id) {
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("DELETE FROM player_index WHERE id=?");
            preparedStatement.setInt(1, id);
            preparedStatement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

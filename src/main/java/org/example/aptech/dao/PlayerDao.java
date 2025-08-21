package org.example.aptech.dao;

import org.example.aptech.model.Player;
import org.example.aptech.util.DbUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlayerDao {
    private Connection connection;

    public PlayerDao() {
        connection = DbUtil.getConnection();
    }

    public List<Player> getAllPlayers() {
        List<Player> players = new ArrayList<>();
        try {
            Statement statement = connection.createStatement();
            ResultSet rs = statement.executeQuery("SELECT * FROM player");
            while (rs.next()) {
                Player player = new Player();
                player.setId(rs.getInt("player_id"));
                player.setName(rs.getString("name"));
                player.setFullName(rs.getString("full_name"));
                player.setAge(rs.getString("age"));
                players.add(player);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return players;
    }

    public Player getPlayerById(int playerId) {
        Player player = new Player();
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("SELECT * FROM player WHERE player_id=?");
            preparedStatement.setInt(1, playerId);
            ResultSet rs = preparedStatement.executeQuery();

            if (rs.next()) {
                player.setId(rs.getInt("player_id"));
                player.setName(rs.getString("name"));
                player.setFullName(rs.getString("full_name"));
                player.setAge(rs.getString("age"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return player;
    }

    public void addPlayer(Player player) {
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("INSERT INTO player(name, full_name, age) VALUES (?, ?, ?)");
            preparedStatement.setString(1, player.getName());
            preparedStatement.setString(2, player.getFullName());
            preparedStatement.setString(3, player.getAge());
            preparedStatement.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deletePlayer(int playerId) {
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("DELETE FROM player WHERE player_id=?");
            preparedStatement.setInt(1, playerId);
            preparedStatement.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updatePlayer(Player player) {
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("UPDATE player SET name=?, full_name=?, age=? WHERE player_id=?");
            preparedStatement.setString(1, player.getName());
            preparedStatement.setString(2, player.getFullName());
            preparedStatement.setString(3, player.getAge());
            preparedStatement.setInt(4, player.getId());
            preparedStatement.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public Player getPlayerByFullName(String fullName) {
        Player player = null;
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("SELECT * FROM player WHERE full_name=?");
            preparedStatement.setString(1, fullName);
            ResultSet rs = preparedStatement.executeQuery();

            if (rs.next()) {
                player = new Player();
                player.setId(rs.getInt("player_id"));
                player.setName(rs.getString("name"));
                player.setFullName(rs.getString("full_name"));
                player.setAge(rs.getString("age"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return player;
    }
}
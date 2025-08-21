package org.example.aptech.dao;

import org.example.aptech.model.Indexer;
import org.example.aptech.util.DbUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class IndexerDao {
    private Connection connection;

    public IndexerDao() {
        connection = DbUtil.getConnection();
    }

    public List<Indexer> getAllIndexers() {
        List<Indexer> indexers = new ArrayList<>();
        try {
            PreparedStatement preparedStatement = connection.prepareStatement("SELECT * FROM indexer");
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                Indexer indexer = new Indexer();
                indexer.setId(rs.getInt("index_id"));
                indexer.setName(rs.getString("name"));
                indexer.setValueMin(rs.getFloat("valueMin"));
                indexer.setValueMax(rs.getFloat("valueMax"));
                indexers.add(indexer);
            }
            System.out.println("Retrieved " + indexers.size() + " indexers from the database.");
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return indexers;
    }
}
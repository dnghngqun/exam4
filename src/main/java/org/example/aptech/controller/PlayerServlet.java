package org.example.aptech.controller;

import org.example.aptech.dao.IndexerDao;
import org.example.aptech.dao.PlayerDao;
import org.example.aptech.dao.PlayerIndexDao;
import org.example.aptech.model.Indexer;
import org.example.aptech.model.Player;
import org.example.aptech.model.PlayerIndex;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/players")
public class PlayerServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private PlayerDao playerDao;
    private IndexerDao indexerDao;
    private PlayerIndexDao playerIndexDao;

    public void init() {
        playerDao = new PlayerDao();
        indexerDao = new IndexerDao();
        playerIndexDao = new PlayerIndexDao();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    showNewForm(request, response);
                    break;
                case "create":
                    createPlayer(request, response);
                    break;
                case "delete":
                    deletePlayer(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "update":
                    updatePlayer(request, response);
                    break;
                default:
                    listPlayers(request, response);
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    private void listPlayers(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        List<Player> listPlayer = playerDao.getAllPlayers();
        List<Indexer> listIndexer = indexerDao.getAllIndexers();
        List<PlayerIndex> listPlayerIndex = playerIndexDao.getAllPlayerIndexes();
        request.setAttribute("listPlayer", listPlayer);
        request.setAttribute("listIndexer", listIndexer);
        request.setAttribute("listPlayerIndex", listPlayerIndex);
        RequestDispatcher dispatcher = request.getRequestDispatcher("player.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Indexer> listIndexer = indexerDao.getAllIndexers();
        request.setAttribute("listIndexer", listIndexer);
        RequestDispatcher dispatcher = request.getRequestDispatcher("player-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Player existingPlayer = playerDao.getPlayerById(id);
        List<Indexer> listIndexer = indexerDao.getAllIndexers();
        List<PlayerIndex> playerIndexes = playerIndexDao.getPlayerIndexesByPlayerId(id);
        RequestDispatcher dispatcher = request.getRequestDispatcher("player-form.jsp");
        request.setAttribute("player", existingPlayer);
        request.setAttribute("listIndexer", listIndexer);
        request.setAttribute("playerIndexes", playerIndexes);
        dispatcher.forward(request, response);
    }

    private void createPlayer(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String name = request.getParameter("name");
        String fullName = request.getParameter("fullName");
        String age = request.getParameter("age");
        Player newPlayer = new Player(0, name, fullName, age);
        playerDao.addPlayer(newPlayer);

        String[] indexerIds = request.getParameterValues("indexerId");
        String[] values = request.getParameterValues("value");

        if (indexerIds != null && values != null) {
            List<Player> players = playerDao.getAllPlayers();
            int lastPlayerId = players.get(players.size() - 1).getId();

            for (int i = 0; i < indexerIds.length; i++) {
                PlayerIndex playerIndex = new PlayerIndex();
                playerIndex.setPlayerId(lastPlayerId);
                playerIndex.setIndexerId(Integer.parseInt(indexerIds[i]));
                playerIndex.setValue(Float.parseFloat(values[i]));
                playerIndexDao.addPlayerIndex(playerIndex);
            }
        }

        response.sendRedirect("players");
    }

    private void updatePlayer(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String fullName = request.getParameter("fullName");
        String age = request.getParameter("age");

        Player player = new Player(id, name, fullName, age);
        playerDao.updatePlayer(player);

        String[] playerIndexIds = request.getParameterValues("playerIndexId");
        String[] indexerIds = request.getParameterValues("indexerId");
        String[] values = request.getParameterValues("value");

        if (playerIndexIds != null && indexerIds != null && values != null) {
            for (int i = 0; i < playerIndexIds.length; i++) {
                PlayerIndex playerIndex = new PlayerIndex();
                playerIndex.setId(Integer.parseInt(playerIndexIds[i]));
                playerIndex.setPlayerId(id);
                playerIndex.setIndexerId(Integer.parseInt(indexerIds[i]));
                playerIndex.setValue(Float.parseFloat(values[i]));
                playerIndexDao.updatePlayerIndex(playerIndex);
            }
        }

        response.sendRedirect("players");
    }

    private void deletePlayer(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        playerDao.deletePlayer(id);
        response.sendRedirect("players");
    }
}
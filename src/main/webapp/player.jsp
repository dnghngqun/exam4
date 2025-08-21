<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.aptech.model.Player" %>
<%@ page import="org.example.aptech.model.Indexer" %>
<%@ page import="org.example.aptech.model.PlayerIndex" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Player Management System</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Source+Sans+Pro:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #34495e;
            --accent-color: #e74c3c;
            --gold-color: #f39c12;
            --success-color: #27ae60;
            --background-light: #ecf0f1;
            --text-dark: #2c3e50;
            --text-muted: #7f8c8d;
            --border-light: #bdc3c7;
            --white: #ffffff;
            --shadow-light: rgba(44, 62, 80, 0.1);
            --shadow-medium: rgba(44, 62, 80, 0.15);
        }

        body {
            background: linear-gradient(135deg, #ecf0f1 0%, #d5dbdb 100%);
            min-height: 100vh;
            font-family: 'Source Sans Pro', sans-serif;
            color: var(--text-dark);
            line-height: 1.6;
        }

        .page-header {
            background: var(--white);
            border-bottom: 3px solid var(--accent-color);
            box-shadow: 0 2px 10px var(--shadow-light);
            margin-bottom: 30px;
        }

        .page-header .container {
            padding: 25px 15px;
        }

        .page-title {
            font-family: 'Playfair Display', serif;
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-color);
            margin: 0;
            text-align: center;
        }

        .page-subtitle {
            text-align: center;
            color: var(--text-muted);
            font-size: 1.1rem;
            margin-top: 8px;
            font-weight: 300;
        }

        .main-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
        }

        .stats-section {
            margin-bottom: 40px;
        }

        .stat-card {
            background: var(--white);
            border: 1px solid var(--border-light);
            border-radius: 8px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 4px 15px var(--shadow-light);
            transition: all 0.3s ease;
            height: 100%;
        }

        .stat-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px var(--shadow-medium);
        }

        .stat-card.primary { border-top: 4px solid var(--primary-color); }
        .stat-card.accent { border-top: 4px solid var(--accent-color); }
        .stat-card.gold { border-top: 4px solid var(--gold-color); }

        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }

        .stat-card.primary .stat-icon { color: var(--primary-color); }
        .stat-card.accent .stat-icon { color: var(--accent-color); }
        .stat-card.gold .stat-icon { color: var(--gold-color); }

        .stat-number {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--text-dark);
            margin: 0;
            font-family: 'Playfair Display', serif;
        }

        .stat-label {
            color: var(--text-muted);
            font-size: 0.95rem;
            margin-top: 5px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .section {
            background: var(--white);
            border-radius: 10px;
            box-shadow: 0 4px 20px var(--shadow-light);
            margin-bottom: 30px;
            overflow: hidden;
        }

        .section-header {
            background: var(--primary-color);
            color: var(--white);
            padding: 20px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 1.4rem;
            font-weight: 600;
            margin: 0;
            display: flex;
            align-items: center;
        }

        .section-title i {
            margin-right: 10px;
            font-size: 1.2rem;
        }

        .btn-classic {
            background: var(--accent-color);
            color: var(--white);
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 0.9rem;
            display: inline-flex;
            align-items: center;
        }

        .btn-classic:hover {
            background: #c0392b;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(231, 76, 60, 0.3);
            color: var(--white);
        }

        .btn-classic i {
            margin-right: 6px;
        }

        .table-classic {
            margin: 0;
            background: var(--white);
        }

        .table-classic thead th {
            background: var(--background-light);
            color: var(--text-dark);
            border: none;
            padding: 18px 15px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-size: 0.85rem;
            border-bottom: 2px solid var(--border-light);
        }

        .table-classic tbody td {
            padding: 18px 15px;
            vertical-align: middle;
            border-bottom: 1px solid #f8f9fa;
        }

        .table-classic tbody tr {
            transition: background-color 0.2s ease;
        }

        .table-classic tbody tr:hover {
            background: #f8f9fa;
        }

        .player-avatar {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            background: var(--primary-color);
            color: var(--white);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 1.1rem;
            margin-right: 12px;
            border: 3px solid var(--background-light);
        }

        .player-info {
            display: flex;
            align-items: center;
        }

        .player-name {
            font-weight: 600;
            color: var(--text-dark);
            margin: 0;
        }

        .badge-classic {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }

        .badge-age {
            background: #e8f4fd;
            color: #2980b9;
        }

        .badge-excellent {
            background: #d5f4e6;
            color: var(--success-color);
        }

        .badge-good {
            background: #fef9e7;
            color: var(--gold-color);
        }

        .badge-needs-improvement {
            background: #fadbd8;
            color: var(--accent-color);
        }

        .badge-index {
            background: #f4f6f7;
            color: var(--secondary-color);
        }

        .btn-action {
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 0.8rem;
            font-weight: 500;
            margin: 0 2px;
            border: none;
            text-decoration: none;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
        }

        .btn-edit {
            background: var(--gold-color);
            color: var(--white);
        }

        .btn-edit:hover {
            background: #e67e22;
            color: var(--white);
        }

        .btn-delete {
            background: var(--accent-color);
            color: var(--white);
        }

        .btn-delete:hover {
            background: #c0392b;
            color: var(--white);
        }

        .btn-action i {
            margin-right: 4px;
            font-size: 0.75rem;
        }

        .performance-value {
            font-weight: 700;
            font-size: 1.1rem;
            color: var(--primary-color);
        }

        .range-text {
            color: var(--text-muted);
            font-size: 0.85rem;
        }

        .progress-classic {
            height: 6px;
            background: #ecf0f1;
            border-radius: 3px;
            overflow: hidden;
            margin-top: 5px;
        }

        .progress-bar-classic {
            height: 100%;
            background: linear-gradient(90deg, var(--accent-color), var(--success-color));
            border-radius: 3px;
            transition: width 0.3s ease;
        }

        .no-data {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-muted);
        }

        .no-data-icon {
            font-size: 3rem;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .no-data h5 {
            color: var(--text-dark);
            margin-bottom: 10px;
        }

        @media (max-width: 768px) {
            .page-title {
                font-size: 2rem;
            }

            .section-header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }

            .table-responsive {
                font-size: 0.9rem;
            }

            .player-avatar {
                width: 35px;
                height: 35px;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <!-- Page Header -->
    <header class="page-header">
        <div class="container">
            <h1 class="page-title">Player Management System</h1>
            <p class="page-subtitle">Manage football players and track their performance metrics</p>
        </div>
    </header>

    <div class="main-container">
        <%
            List<Player> listPlayer = (List<Player>) request.getAttribute("listPlayer");
            List<Indexer> listIndexer = (List<Indexer>) request.getAttribute("listIndexer");
            List<PlayerIndex> listPlayerIndex = (List<PlayerIndex>) request.getAttribute("listPlayerIndex");

            int playerCount = listPlayer != null ? listPlayer.size() : 0;
            int indexerCount = listIndexer != null ? listIndexer.size() : 0;
            int playerIndexCount = listPlayerIndex != null ? listPlayerIndex.size() : 0;
        %>

        <!-- Statistics Section -->
        <div class="stats-section">
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="stat-card primary">
                        <div class="stat-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <h3 class="stat-number"><%= playerCount %></h3>
                        <p class="stat-label">Total Players</p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="stat-card accent">
                        <div class="stat-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h3 class="stat-number"><%= indexerCount %></h3>
                        <p class="stat-label">Performance Metrics</p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="stat-card gold">
                        <div class="stat-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <h3 class="stat-number"><%= playerIndexCount %></h3>
                        <p class="stat-label">Total Evaluations</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Players Section -->
        <div class="section">
            <div class="section-header">
                <h2 class="section-title">
                    <i class="fas fa-users"></i>Players Registry
                </h2>
                <a href="players?action=new" class="btn-classic">
                    <i class="fas fa-plus"></i>Add New Player
                </a>
            </div>

            <div class="table-responsive">
                <table class="table table-classic">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Player</th>
                            <th>Full Name</th>
                            <th>Age</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (listPlayer != null && !listPlayer.isEmpty()) {
                                for (Player player : listPlayer) {
                        %>
                            <tr>
                                <td><strong>#<%= player.getId() %></strong></td>
                                <td>
                                    <div class="player-info">
                                        <div class="player-avatar">
                                            <%= player.getName() != null && player.getName().length() > 0 ? player.getName().substring(0, 1).toUpperCase() : "?" %>
                                        </div>
                                        <div>
                                            <div class="player-name"><%= player.getName() != null ? player.getName() : "" %></div>
                                        </div>
                                    </div>
                                </td>
                                <td><%= player.getFullName() != null ? player.getFullName() : "" %></td>
                                <td>
                                    <span class="badge-classic badge-age">
                                        <%= player.getAge() != null ? player.getAge() + " years" : "" %>
                                    </span>
                                </td>
                                <td>
                                    <a href="players?action=edit&id=<%= player.getId() %>" class="btn-action btn-edit">
                                        <i class="fas fa-edit"></i>Edit
                                    </a>
                                    <a href="players?action=delete&id=<%= player.getId() %>" class="btn-action btn-delete"
                                       onclick="return confirm('Are you sure you want to delete <%= player.getName() %>?')">
                                        <i class="fas fa-trash"></i>Delete
                                    </a>
                                </td>
                            </tr>
                        <%
                                }
                            } else {
                        %>
                            <tr>
                                <td colspan="5" class="no-data">
                                    <div class="no-data-icon">
                                        <i class="fas fa-users"></i>
                                    </div>
                                    <h5>No Players Found</h5>
                                    <p>Start by adding your first player to the system</p>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Performance Section -->
        <div class="section">
            <div class="section-header">
                <h2 class="section-title">
                    <i class="fas fa-chart-bar"></i>Performance Analytics
                </h2>
            </div>

            <div class="table-responsive">
                <table class="table table-classic">
                    <thead>
                        <tr>
                            <th>Player</th>
                            <th>Metric</th>
                            <th>Score</th>
                            <th>Range</th>
                            <th>Performance</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (listPlayerIndex != null && !listPlayerIndex.isEmpty()) {
                                for (PlayerIndex playerIndex : listPlayerIndex) {
                                    String playerName = "Unknown Player";
                                    String indexerName = "Unknown Metric";
                                    float valueMin = 0;
                                    float valueMax = 100;

                                    // Find player name
                                    if (listPlayer != null) {
                                        for (Player player : listPlayer) {
                                            if (player.getId() == playerIndex.getPlayerId()) {
                                                playerName = player.getName() != null ? player.getName() : player.getFullName();
                                                break;
                                            }
                                        }
                                    }

                                    // Find indexer details
                                    if (listIndexer != null) {
                                        for (Indexer indexer : listIndexer) {
                                            if (indexer.getId() == playerIndex.getIndexerId()) {
                                                indexerName = indexer.getName();
                                                valueMin = indexer.getValueMin();
                                                valueMax = indexer.getValueMax();
                                                break;
                                            }
                                        }
                                    }

                                    // Calculate performance
                                    float percentage = ((playerIndex.getValue() - valueMin) / (valueMax - valueMin)) * 100;
                                    String performanceClass = percentage >= 75 ? "badge-excellent" : percentage >= 50 ? "badge-good" : "badge-needs-improvement";
                                    String performanceText = percentage >= 75 ? "Excellent" : percentage >= 50 ? "Good" : "Needs Work";
                        %>
                            <tr>
                                <td>
                                    <div class="player-info">
                                        <div class="player-avatar" style="width: 35px; height: 35px; font-size: 0.9rem;">
                                            <%= playerName.length() > 0 ? playerName.substring(0, 1).toUpperCase() : "?" %>
                                        </div>
                                        <strong><%= playerName %></strong>
                                    </div>
                                </td>
                                <td>
                                    <span class="badge-classic badge-index">
                                        <%= indexerName %>
                                    </span>
                                </td>
                                <td>
                                    <span class="performance-value"><%= playerIndex.getValue() %></span>
                                </td>
                                <td>
                                    <span class="range-text"><%= valueMin %> - <%= valueMax %></span>
                                    <div class="progress-classic">
                                        <div class="progress-bar-classic" style="width: <%= Math.min(100, Math.max(0, percentage)) %>%"></div>
                                    </div>
                                </td>
                                <td>
                                    <span class="badge-classic <%= performanceClass %>">
                                        <%= performanceText %>
                                    </span>
                                </td>
                            </tr>
                        <%
                                }
                            } else {
                        %>
                            <tr>
                                <td colspan="5" class="no-data">
                                    <div class="no-data-icon">
                                        <i class="fas fa-chart-bar"></i>
                                    </div>
                                    <h5>No Performance Data</h5>
                                    <p>Player performance metrics will appear here once evaluated</p>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Available Metrics Section -->
        <div class="section">
            <div class="section-header">
                <h2 class="section-title">
                    <i class="fas fa-cogs"></i>Available Metrics
                </h2>
            </div>

            <div class="table-responsive">
                <table class="table table-classic">
                    <thead>
                        <tr>
                            <th>Metric ID</th>
                            <th>Metric Name</th>
                            <th>Minimum</th>
                            <th>Maximum</th>
                            <th>Range Visualization</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (listIndexer != null && !listIndexer.isEmpty()) {
                                for (Indexer indexer : listIndexer) {
                        %>
                            <tr>
                                <td><strong>#<%= indexer.getId() %></strong></td>
                                <td>
                                    <span class="badge-classic badge-index">
                                        <%= indexer.getName() %>
                                    </span>
                                </td>
                                <td><span style="color: var(--accent-color); font-weight: 600;"><%= indexer.getValueMin() %></span></td>
                                <td><span style="color: var(--success-color); font-weight: 600;"><%= indexer.getValueMax() %></span></td>
                                <td>
                                    <div class="progress-classic">
                                        <div class="progress-bar-classic" style="width: 100%;"></div>
                                    </div>
                                    <small class="range-text">Range: <%= indexer.getValueMax() - indexer.getValueMin() %> points</small>
                                </td>
                            </tr>
                        <%
                                }
                            } else {
                        %>
                            <tr>
                                <td colspan="5" class="no-data">
                                    <div class="no-data-icon">
                                        <i class="fas fa-cogs"></i>
                                    </div>
                                    <h5>No Metrics Available</h5>
                                    <p>Performance metrics configuration needed</p>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
</body>
</html>

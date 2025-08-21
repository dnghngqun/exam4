<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.aptech.model.Player" %>
<%@ page import="org.example.aptech.model.Indexer" %>
<%@ page import="org.example.aptech.model.PlayerIndex" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Player Form - Player Management System</title>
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
            padding: 20px 0;
        }

        .page-header {
            background: var(--white);
            border-bottom: 3px solid var(--accent-color);
            box-shadow: 0 2px 10px var(--shadow-light);
            margin-bottom: 30px;
        }

        .page-header .container {
            padding: 20px 15px;
        }

        .breadcrumb-classic {
            background: transparent;
            padding: 0;
            margin: 0;
            font-size: 0.9rem;
        }

        .breadcrumb-classic .breadcrumb-item {
            color: var(--text-muted);
        }

        .breadcrumb-classic .breadcrumb-item.active {
            color: var(--primary-color);
            font-weight: 600;
        }

        .breadcrumb-classic .breadcrumb-item a {
            color: var(--accent-color);
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .breadcrumb-classic .breadcrumb-item a:hover {
            color: var(--primary-color);
        }

        .form-container {
            background: var(--white);
            border-radius: 12px;
            box-shadow: 0 8px 30px var(--shadow-light);
            max-width: 800px;
            margin: 0 auto;
            overflow: hidden;
        }

        .form-header {
            background: var(--primary-color);
            color: var(--white);
            padding: 30px;
            text-align: center;
            position: relative;
        }

        .form-header::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 0;
            height: 0;
            border-left: 15px solid transparent;
            border-right: 15px solid transparent;
            border-top: 10px solid var(--primary-color);
        }

        .form-title {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .form-title i {
            margin-right: 12px;
            font-size: 1.8rem;
        }

        .form-subtitle {
            margin: 10px 0 0 0;
            opacity: 0.9;
            font-weight: 300;
        }

        .form-body {
            padding: 40px;
        }

        .alert-classic {
            background: #e8f4fd;
            border: 1px solid #bee5eb;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 25px;
            color: var(--text-dark);
            display: flex;
            align-items: center;
        }

        .alert-classic i {
            margin-right: 10px;
            color: #17a2b8;
        }

        .form-section {
            margin-bottom: 35px;
        }

        .section-title {
            color: var(--primary-color);
            font-family: 'Playfair Display', serif;
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--background-light);
            display: flex;
            align-items: center;
        }

        .section-title i {
            margin-right: 10px;
            color: var(--accent-color);
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            color: var(--text-dark);
            font-weight: 600;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
        }

        .form-label i {
            margin-right: 8px;
            color: var(--text-muted);
            width: 16px;
        }

        .form-control-classic {
            border: 2px solid var(--border-light);
            border-radius: 8px;
            padding: 12px 16px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #fafbfc;
            width: 100%;
        }

        .form-control-classic:focus {
            border-color: var(--accent-color);
            box-shadow: 0 0 0 3px rgba(231, 76, 60, 0.1);
            background: var(--white);
            outline: none;
        }

        .metric-card {
            background: #f8f9fa;
            border: 1px solid var(--border-light);
            border-radius: 10px;
            padding: 25px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            position: relative;
        }

        .metric-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            background: var(--accent-color);
            border-radius: 2px 0 0 2px;
        }

        .metric-card:hover {
            background: var(--white);
            box-shadow: 0 5px 20px var(--shadow-light);
            transform: translateY(-2px);
        }

        .metric-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .metric-name {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--text-dark);
            display: flex;
            align-items: center;
            font-family: 'Playfair Display', serif;
        }

        .metric-name i {
            margin-right: 8px;
            color: var(--accent-color);
        }

        .metric-range {
            background: var(--success-color);
            color: var(--white);
            padding: 4px 12px;
            border-radius: 15px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }

        .metric-input {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid var(--border-light);
            border-radius: 8px;
            font-size: 1rem;
            background: var(--white);
            transition: all 0.3s ease;
        }

        .metric-input:focus {
            border-color: var(--success-color);
            box-shadow: 0 0 0 3px rgba(39, 174, 96, 0.1);
            outline: none;
        }

        .metric-hint {
            font-size: 0.85rem;
            color: var(--text-muted);
            margin-top: 8px;
            display: flex;
            align-items: center;
        }

        .metric-hint i {
            margin-right: 6px;
        }

        .btn-group-classic {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px solid var(--background-light);
        }

        .btn-classic-primary {
            background: var(--accent-color);
            color: var(--white);
            border: none;
            padding: 14px 30px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            box-shadow: 0 4px 15px rgba(231, 76, 60, 0.2);
        }

        .btn-classic-primary:hover {
            background: #c0392b;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(231, 76, 60, 0.3);
            color: var(--white);
        }

        .btn-classic-secondary {
            background: var(--text-muted);
            color: var(--white);
            border: none;
            padding: 14px 30px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            box-shadow: 0 4px 15px rgba(127, 140, 141, 0.2);
        }

        .btn-classic-secondary:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(127, 140, 141, 0.3);
            color: var(--white);
        }

        .btn-classic-primary i,
        .btn-classic-secondary i {
            margin-right: 8px;
        }

        .warning-alert {
            background: #fef9e7;
            border: 1px solid #f39c12;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 25px;
            color: var(--text-dark);
        }

        .warning-alert i {
            color: var(--gold-color);
            margin-right: 10px;
        }

        @media (max-width: 768px) {
            .form-container {
                margin: 10px;
                border-radius: 10px;
            }

            .form-body {
                padding: 25px;
            }

            .form-title {
                font-size: 1.6rem;
            }

            .btn-group-classic {
                flex-direction: column;
                align-items: stretch;
            }

            .metric-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 8px;
            }
        }
    </style>
</head>
<body>
    <%
        Player player = (Player) request.getAttribute("player");
        List<Indexer> listIndexer = (List<Indexer>) request.getAttribute("listIndexer");
        List<PlayerIndex> playerIndexes = (List<PlayerIndex>) request.getAttribute("playerIndexes");
        boolean isEdit = player != null;
    %>

    <!-- Page Header -->
    <header class="page-header">
        <div class="container">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb breadcrumb-classic">
                    <li class="breadcrumb-item">
                        <a href="players"><i class="fas fa-home me-1"></i>Dashboard</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">
                        <% if (isEdit) { %>
                            <i class="fas fa-edit me-1"></i>Edit Player
                        <% } else { %>
                            <i class="fas fa-plus me-1"></i>Add Player
                        <% } %>
                    </li>
                </ol>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="form-container">
            <!-- Form Header -->
            <div class="form-header">
                <h1 class="form-title">
                    <% if (isEdit) { %>
                        <i class="fas fa-edit"></i>Edit Player
                    <% } else { %>
                        <i class="fas fa-user-plus"></i>Add New Player
                    <% } %>
                </h1>
                <p class="form-subtitle">
                    <% if (isEdit) { %>
                        Update player information and performance metrics
                    <% } else { %>
                        Enter player details and set performance metrics
                    <% } %>
                </p>
            </div>

            <!-- Form Body -->
            <div class="form-body">
                <% if (isEdit && player != null) { %>
                    <div class="alert-classic">
                        <i class="fas fa-info-circle"></i>
                        <strong>Currently editing:</strong> <%= player.getName() %> (<%= player.getFullName() %>)
                    </div>
                <% } %>

                <form action="players" method="post">
                    <% if (isEdit) { %>
                        <input type="hidden" name="action" value="update"/>
                        <input type="hidden" name="id" value="<%= player.getId() %>"/>
                    <% } else { %>
                        <input type="hidden" name="action" value="create"/>
                    <% } %>

                    <!-- Basic Information Section -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="fas fa-user"></i>Basic Information
                        </h3>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="name" class="form-label">
                                        <i class="fas fa-tag"></i>Short Name
                                    </label>
                                    <input type="text"
                                           id="name"
                                           name="name"
                                           class="form-control-classic"
                                           value="<%= isEdit && player.getName() != null ? player.getName() : "" %>"
                                           placeholder="e.g., C.Ronaldo, Messi"
                                           required>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="age" class="form-label">
                                        <i class="fas fa-calendar"></i>Age
                                    </label>
                                    <input type="text"
                                           id="age"
                                           name="age"
                                           class="form-control-classic"
                                           value="<%= isEdit && player.getAge() != null ? player.getAge() : "" %>"
                                           placeholder="e.g., 25, 30"
                                           required>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="fullName" class="form-label">
                                <i class="fas fa-id-card"></i>Full Name
                            </label>
                            <input type="text"
                                   id="fullName"
                                   name="fullName"
                                   class="form-control-classic"
                                   value="<%= isEdit && player.getFullName() != null ? player.getFullName() : "" %>"
                                   placeholder="e.g., Cristiano Ronaldo dos Santos Aveiro"
                                   required>
                        </div>
                    </div>

                    <!-- Performance Metrics Section -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="fas fa-chart-line"></i>Performance Metrics
                        </h3>

                        <%
                            if (listIndexer != null && !listIndexer.isEmpty()) {
                                for (Indexer indexer : listIndexer) {
                                    float playerIndexValue = 0;
                                    int playerIndexId = 0;

                                    // Find existing value for this indexer if editing
                                    if (isEdit && playerIndexes != null) {
                                        for (PlayerIndex playerIndex : playerIndexes) {
                                            if (playerIndex.getIndexerId() == indexer.getId()) {
                                                playerIndexValue = playerIndex.getValue();
                                                playerIndexId = playerIndex.getId();
                                                break;
                                            }
                                        }
                                    }
                        %>
                            <div class="metric-card">
                                <div class="metric-header">
                                    <div class="metric-name">
                                        <i class="fas fa-tachometer-alt"></i>
                                        <%= indexer.getName() %>
                                    </div>
                                    <div class="metric-range">
                                        <%= indexer.getValueMin() %> - <%= indexer.getValueMax() %>
                                    </div>
                                </div>

                                <input type="hidden" name="indexerId" value="<%= indexer.getId() %>"/>

                                <% if (isEdit) { %>
                                    <input type="hidden" name="playerIndexId" value="<%= playerIndexId %>"/>
                                <% } %>

                                <input type="number"
                                       name="value"
                                       class="metric-input"
                                       value="<%= isEdit ? playerIndexValue : "" %>"
                                       step="0.01"
                                       min="<%= indexer.getValueMin() %>"
                                       max="<%= indexer.getValueMax() %>"
                                       placeholder="Enter value between <%= indexer.getValueMin() %> and <%= indexer.getValueMax() %>"
                                       required>

                                <div class="metric-hint">
                                    <i class="fas fa-info-circle"></i>
                                    Please enter a value between <%= indexer.getValueMin() %> and <%= indexer.getValueMax() %>
                                </div>
                            </div>
                        <%
                                }
                            } else {
                        %>
                            <div class="warning-alert">
                                <i class="fas fa-exclamation-triangle"></i>
                                <strong>Warning:</strong> No performance metrics found in the database.
                                Please check your database connection or contact your administrator.
                            </div>
                        <%
                            }
                        %>
                    </div>

                    <!-- Action Buttons -->
                    <div class="btn-group-classic">
                        <button type="submit" class="btn-classic-primary">
                            <% if (isEdit) { %>
                                <i class="fas fa-save"></i>Update Player
                            <% } else { %>
                                <i class="fas fa-plus"></i>Add Player
                            <% } %>
                        </button>
                        <a href="players" class="btn-classic-secondary">
                            <i class="fas fa-times"></i>Cancel
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script>
        // Enhanced form validation with visual feedback
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            const inputs = form.querySelectorAll('input[required]');

            // Real-time validation with visual feedback
            inputs.forEach(input => {
                input.addEventListener('blur', function() {
                    validateField(this);
                });

                input.addEventListener('input', function() {
                    if (this.classList.contains('error')) {
                        validateField(this);
                    }
                });
            });

            function validateField(field) {
                // Remove previous validation classes
                field.classList.remove('error', 'success');

                if (field.type === 'number') {
                    const min = parseFloat(field.min);
                    const max = parseFloat(field.max);
                    const value = parseFloat(field.value);

                    if (field.value === '' || isNaN(value) || value < min || value > max) {
                        field.classList.add('error');
                        field.style.borderColor = 'var(--accent-color)';
                        field.style.backgroundColor = '#fadbd8';
                    } else {
                        field.classList.add('success');
                        field.style.borderColor = 'var(--success-color)';
                        field.style.backgroundColor = '#d5f4e6';
                    }
                } else {
                    if (field.value.trim() === '') {
                        field.classList.add('error');
                        field.style.borderColor = 'var(--accent-color)';
                        field.style.backgroundColor = '#fadbd8';
                    } else {
                        field.classList.add('success');
                        field.style.borderColor = 'var(--success-color)';
                        field.style.backgroundColor = '#d5f4e6';
                    }
                }
            }

            // Form submission validation
            form.addEventListener('submit', function(e) {
                let isValid = true;

                inputs.forEach(input => {
                    validateField(input);
                    if (input.classList.contains('error')) {
                        isValid = false;
                    }
                });

                if (!isValid) {
                    e.preventDefault();
                    alert('Please correct all errors before submitting the form.');

                    // Focus on first error field
                    const firstError = form.querySelector('.error');
                    if (firstError) {
                        firstError.focus();
                        firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                }
            });
        });
    </script>
</body>
</html>
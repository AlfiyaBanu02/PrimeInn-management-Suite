<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%@page import="database.dbconfig"%>
<%@include file="adminhed.jsp" %>
<html>
<head>
    <title>Deposit Trend Graph</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .chart-container {
            position: relative;
            width: 100%;
            max-width: 1000px;
            margin: auto;
        }
    </style>
</head>
<body>
<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">
            <h2 class="mt-4 mb-3">Deposit Trend Over Time</h2>

            <%
                Map<String, Double> dateDepositMap = new LinkedHashMap<String, Double>();

                try {
                    Connection con = new dbconfig().getConnection();
                    Statement stat = con.createStatement();
                    ResultSet rs = stat.executeQuery("SELECT DATE(ctime) AS cdate, SUM(dpst) AS total_deposit FROM cin GROUP BY DATE(ctime) ORDER BY DATE(ctime)");

                    while (rs.next()) {
                        String date = rs.getString("cdate");
                        double deposit = rs.getDouble("total_deposit");
                        dateDepositMap.put(date, deposit);
                    }

                    con.close();
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                }

                StringBuilder labels = new StringBuilder();
                StringBuilder values = new StringBuilder();

                for (Map.Entry<String, Double> entry : dateDepositMap.entrySet()) {
                    labels.append("'").append(entry.getKey()).append("',");
                    values.append(entry.getValue()).append(",");
                }
            %>

            <div class="chart-container">
                <canvas id="trendChart"></canvas>
            </div>

            <script>
                const ctx = document.getElementById('trendChart').getContext('2d');
                const trendChart = new Chart(ctx, {
                    type: 'line',
                    data: {
                        labels: [<%= labels.toString() %>],
                        datasets: [{
                            label: 'Total Deposit',
                            data: [<%= values.toString() %>],
                            fill: false,
                            borderColor: 'blue',
                            backgroundColor: 'lightblue',
                            tension: 0.3,
                            pointBackgroundColor: 'red',
                            pointBorderWidth: 2
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: {
                                display: true
                            },
                            tooltip: {
                                mode: 'index',
                                intersect: false
                            }
                        },
                        interaction: {
                            mode: 'nearest',
                            axis: 'x',
                            intersect: false
                        },
                        scales: {
                            x: {
                                title: {
                                    display: true,
                                    text: 'Date'
                                }
                            },
                            y: {
                                title: {
                                    display: true,
                                    text: 'Deposit Amount'
                                },
                                beginAtZero: true
                            }
                        }
                    }
                });
            </script>

            <style>
                canvas {
                    min-height: 400px;
                }
            </style>
        </div>
    </main>


<%@include file="footer.jsp" %>

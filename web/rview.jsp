<%@page import="java.sql.*"%>
<%@page import="database.dbconfig"%>
<%@include file="adminhed.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">
            <h1 class="mt-4">Receptionist Dashboard</h1>
            <ol class="breadcrumb mb-4">
                <li class="breadcrumb-item active">Overview / Receptionist Information</li>
            </ol>

            <!-- Summary Cards -->
            <div class="row mb-4">
                <%
                    int totalDrivers = 0;
                    double totalSalary = 0;
                    double avgSalary = 0;

                    try {
                        Connection con = new dbconfig().getConnection();
                        Statement stat = con.createStatement();

                        ResultSet stats = stat.executeQuery("SELECT COUNT(*) AS total, SUM(slry) AS salary, AVG(slry) AS avg FROM reception");
                        if (stats.next()) {
                            totalDrivers = stats.getInt("total");
                            totalSalary = stats.getDouble("salary");
                            avgSalary = stats.getDouble("avg");
                        }
                    } catch (Exception e) {
                        out.print("<div class='alert alert-danger'>"+e+"</div>");
                    }
                %>

                <div class="col-xl-4 col-md-6">
                    <div class="card bg-primary text-white mb-4">
                        <div class="card-body">Total Drivers</div>
                        <div class="card-footer d-flex align-items-center justify-content-between">
                            <span><%= totalDrivers %></span>
                        </div>
                    </div>
                </div>

                <div class="col-xl-4 col-md-6">
                    <div class="card bg-success text-white mb-4">
                        <div class="card-body">Total Salary</div>
                        <div class="card-footer d-flex align-items-center justify-content-between">
                             <%= String.format("%.2f", totalSalary) %>
                        </div>
                    </div>
                </div>

                <div class="col-xl-4 col-md-6">
                    <div class="card bg-warning text-white mb-4">
                        <div class="card-body">Average Salary</div>
                        <div class="card-footer d-flex align-items-center justify-content-between">
                             <%= String.format("%.2f", avgSalary) %>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Driver Information Table -->
            <div class="card mb-4">
                <div class="card-header">
                    <i class="fas fa-table mr-1"></i> Receptionist
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                            <thead>
                                <tr>
                                    <th>Name</th>
                                    <th>Phone Number</th>
                                    <th>Email</th>
                                    <th>Salary</th>
                                    <th>Password</th>
                                    
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    try {
                                        Connection con = new dbconfig().getConnection();
                                        Statement stat = con.createStatement();

                                        ResultSet res = stat.executeQuery("SELECT * FROM reception");

                                        while (res.next()) {
                                            String name = res.getString("name");
                                            String phno = res.getString("phno");
                                            String email = res.getString("email");
                                            String slry = res.getString("slry");
                                            String pass = res.getString("pass");

                                            out.print("<tr>");
                                            out.print("<td>" + name + "</td>");
                                            out.print("<td>" + phno + "</td>");
                                            out.print("<td>" + email + "</td>");
                                            out.print("<td>?" + slry + "</td>");
                                            out.print("<td>" + pass + "</td>");
                                            
                                            out.print("</tr>");
                                        }
                                    } catch (Exception e) {
                                        out.print("<tr><td colspan='7'>" + e + "</td></tr>");
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </div>
    </main>


<%@include file="footer.jsp" %>

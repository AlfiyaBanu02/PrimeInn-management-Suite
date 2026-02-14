<%@page import="java.sql.*"%>
<%@page import="database.dbconfig"%>
<%@include file="adminhed.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">
            <h1 class="mt-4">Manager Dashboard</h1>
            <ol class="breadcrumb mb-4">
                <li class="breadcrumb-item active">Overview / Managers</li>
            </ol>

            <!-- Summary Cards -->
            <div class="row mb-4">
                <%
                    int totalManagers = 0;
                    int uniqueEmails = 0;
                    double totalSalary = 0;
                    double avgSalary = 0;

                    try {
                        Connection con = new dbconfig().getConnection();
                        Statement stat = con.createStatement();

                        ResultSet res1 = stat.executeQuery("SELECT COUNT(*) AS count, SUM(slry) AS totalSal, AVG(slry) AS avgSal FROM mngr");
                        if (res1.next()) {
                            totalManagers = res1.getInt("count");
                            totalSalary = res1.getDouble("totalSal");
                            avgSalary = res1.getDouble("avgSal");
                        }

                        ResultSet res2 = stat.executeQuery("SELECT COUNT(DISTINCT email) AS uniqueEmail FROM mngr");
                        if (res2.next()) {
                            uniqueEmails = res2.getInt("uniqueEmail");
                        }
                    } catch (Exception e) {
                        out.print("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                    }
                %>

                <!-- Total Managers -->
                <div class="col-xl-3 col-md-6">
                    <div class="card bg-primary text-white mb-4">
                        <div class="card-body">Total Managers</div>
                        <div class="card-footer d-flex justify-content-between align-items-center">
                            <span><%= totalManagers %></span>
                        </div>
                    </div>
                </div>


                <!-- Total Salary -->
                <div class="col-xl-3 col-md-6">
                    <div class="card bg-warning text-white mb-4">
                        <div class="card-body">Total Salary</div>
                        <div class="card-footer d-flex justify-content-between align-items-center">
                             <%= String.format("%.2f", totalSalary) %>
                        </div>
                    </div>
                </div>

                <!-- Average Salary -->
                <div class="col-xl-3 col-md-6">
                    <div class="card bg-info text-white mb-4">
                        <div class="card-body">Average Salary</div>
                        <div class="card-footer d-flex justify-content-between align-items-center">
                             <%= String.format("%.2f", avgSalary) %>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Manager Table -->
            <div class="card mb-4">
                <div class="card-header">
                    <i class="fas fa-table mr-1"></i>
                    Manager Details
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
                                   
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    try {
                                        Connection con = new dbconfig().getConnection();
                                        Statement stat = con.createStatement();
                                        ResultSet res = stat.executeQuery("SELECT * FROM mngr");

                                        while (res.next()) {
                                            String name = res.getString("name");
                                            String phno = res.getString("phno");
                                            String email = res.getString("email");
                                            String slry = res.getString("slry");

                                            out.print("<tr>");
                                            out.print("<td>" + name + "</td>");
                                            out.print("<td>" + phno + "</td>");
                                            out.print("<td>" + email + "</td>");
                                            out.print("<td>?" + slry + "</td>");
                                           
                                            out.print("</tr>");
                                        }
                                    } catch (Exception e) {
                                        out.print("<tr><td colspan='6'>" + e + "</td></tr>");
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

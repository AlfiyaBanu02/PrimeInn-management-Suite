<%@page import="java.sql.*"%>
<%@page import="database.dbconfig"%>
<%@include file="adminhed.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">
            <h1 class="mt-4">Employee Dashboard</h1>
            <ol class="breadcrumb mb-4">
                <li class="breadcrumb-item active">Overview / Employees</li>
            </ol>

            <!-- Summary Cards -->
            <div class="row">
                <%
                    int totalEmployees = 0;
                    double totalSalary = 0;
                    double averageSalary = 0;

                    try {
                        Connection con = new dbconfig().getConnection();
                        Statement stat = con.createStatement();
                        ResultSet res = stat.executeQuery("SELECT COUNT(*) AS count, SUM(slry) AS sum, AVG(slry) AS avg FROM emp");
                        if (res.next()) {
                            totalEmployees = res.getInt("count");
                            totalSalary = res.getDouble("sum");
                            averageSalary = res.getDouble("avg");
                        }
                    } catch (Exception e) {
                        out.print("<div class='alert alert-danger'>"+e+"</div>");
                    }
                %>

                <div class="col-xl-4 col-md-6">
                    <div class="card bg-primary text-white mb-4">
                        <div class="card-body">Total Employees</div>
                        <div class="card-footer d-flex align-items-center justify-content-between">
                            <span><%= totalEmployees %></span>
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
                             <%= String.format("%.2f", averageSalary) %>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Employee Table -->
            <div class="card mb-4">
                <div class="card-header">
                    <i class="fas fa-table mr-1"></i> Employees Details
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                            <thead>
                                <tr>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Phone Number</th>
                                    <th>Job</th>
                                    <th>Age</th>
                                    <th>Salary</th>
                                    
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    try {
                                        Connection con = new dbconfig().getConnection();
                                        Statement stat = con.createStatement();
                                        ResultSet res = stat.executeQuery("SELECT * FROM emp");

                                        while (res.next()) {
                                            String name = res.getString("name");
                                            String email = res.getString("email");
                                            String phno = res.getString("phno");
                                            String job = res.getString("job");
                                            String age = res.getString("age");
                                            String slry = res.getString("slry");

                                            // Fetch job title from addj table
                                            Statement stat1 = con.createStatement();
                                            ResultSet res1 = stat1.executeQuery("SELECT ejob FROM addj WHERE id='" + job + "'");
                                            String ejob = "-";
                                            if (res1.next()) {
                                                ejob = res1.getString("ejob");
                                            }

                                            out.print("<tr>");
                                            out.print("<td>" + name + "</td>");
                                            out.print("<td>" + email + "</td>");
                                            out.print("<td>" + phno + "</td>");
                                            out.print("<td>" + ejob + "</td>");
                                            out.print("<td>" + age + "</td>");
                                            out.print("<td>?" + slry + "</td>");
                                           
                                            out.print("</tr>");
                                        }
                                    } catch (Exception e) {
                                        out.print("<tr><td colspan='8'>" + e + "</td></tr>");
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

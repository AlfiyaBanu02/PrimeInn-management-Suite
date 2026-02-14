<%@page import="java.sql.*"%>
<%@page import="database.dbconfig"%>
<%@include file="adminhed.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">
            <h1 class="mt-4">Driver Dashboard</h1>
            <ol class="breadcrumb mb-4">
                <li class="breadcrumb-item active">Overview / Driver Information</li>
            </ol>

           <!-- Summary Cards -->
<div class="row mb-4">
    <%
        int totalDrivers = 0;
        double avgSalary = 0;
        double totalSalary = 0;
        int maleCount = 0;
        int femaleCount = 0;

        try {
            Connection con = new dbconfig().getConnection();
            Statement stat = con.createStatement();

            // Get total drivers, total salary, average salary
            ResultSet rs1 = stat.executeQuery("SELECT COUNT(*) AS total, SUM(slry) AS totalSal, AVG(slry) AS avgSal FROM drvr");
            if (rs1.next()) {
                totalDrivers = rs1.getInt("total");
                totalSalary = rs1.getDouble("totalSal");
                avgSalary = rs1.getDouble("avgSal");
            }

            // Get male driver count
            ResultSet rs2 = stat.executeQuery("SELECT COUNT(*) AS male FROM drvr WHERE gender='Male'");
            if (rs2.next()) {
                maleCount = rs2.getInt("male");
            }

            // Get female driver count
            ResultSet rs3 = stat.executeQuery("SELECT COUNT(*) AS female FROM drvr WHERE gender='Female'");
            if (rs3.next()) {
                femaleCount = rs3.getInt("female");
            }
        } catch (Exception e) {
            out.print("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
        }
    %>

    <!-- Total Drivers -->
    <div class="col-xl-3 col-md-6">
        <div class="card bg-primary text-white mb-4">
            <div class="card-body">Total Drivers</div>
            <div class="card-footer d-flex justify-content-between align-items-center">
                <span><%= totalDrivers %></span>
            </div>
        </div>
    </div>

    <!-- Total Salary -->
    <div class="col-xl-3 col-md-6">
        <div class="card bg-success text-white mb-4">
            <div class="card-body">Total Salary</div>
            <div class="card-footer d-flex justify-content-between align-items-center">
                 <%= String.format("%.2f", totalSalary) %>
            </div>
        </div>
    </div>

    <!-- Average Salary -->
    <div class="col-xl-3 col-md-6">
        <div class="card bg-warning text-white mb-4">
            <div class="card-body">Average Salary</div>
            <div class="card-footer d-flex justify-content-between align-items-center">
                 <%= String.format("%.2f", avgSalary) %>
            </div>
        </div>
    </div>

    <!-- Gender Distribution -->
    <div class="col-xl-3 col-md-6">
        <div class="card bg-info text-white mb-4">
            <div class="card-body">Drivers (M/F)</div>
            <div class="card-footer d-flex justify-content-between align-items-center">
                <span>? <%= maleCount %> /  <%= femaleCount %></span>
            </div>
        </div>
    </div>
</div>

            <!-- Driver Table -->
            <div class="card mb-4">
                <div class="card-header">
                    <i class="fas fa-table mr-1"></i> Driver Information
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                            <thead>
                                <tr>
                                    <th>Name</th>
                                    <th>Phone Number</th>
                                    <th>Age</th>
                                    <th>Gender</th>
                                    <th>Salary</th>
                                    <th>Car Model</th>
                                    
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    try {
                                        Connection con = new dbconfig().getConnection();
                                        Statement stat = con.createStatement();
                                        ResultSet res = stat.executeQuery("SELECT * FROM drvr");

                                        while (res.next()) {
                                            String name = res.getString("name");
                                            String phno = res.getString("phno");
                                            String age = res.getString("age");
                                            String gender = res.getString("gender");
                                            String slry = res.getString("slry");
                                            String cmodel = res.getString("cmodel");

                                            out.print("<tr>");
                                            out.print("<td>" + name + "</td>");
                                            out.print("<td>" + phno + "</td>");
                                            out.print("<td>" + age + "</td>");
                                            out.print("<td>" + gender + "</td>");
                                            out.print("<td>?" + slry + "</td>");
                                            out.print("<td>" + cmodel + "</td>");
                                            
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

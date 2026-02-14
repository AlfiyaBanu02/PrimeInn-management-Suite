

  
  <%@page import="java.sql.*"%>
<%@page import="database.dbconfig"%>
<%@include file="adminhed.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">

            <h1 class="mt-4">Customer Dashboard</h1>
            <ol class="breadcrumb mb-4">
                <li class="breadcrumb-item active">Overview</li>
            </ol>

            <!-- Summary Cards -->
            <div class="row">
                <%
                    int totalCustomers = 0;
                    double totalBalance = 0;
                    double totalDeposit = 0;

                    try {
                        Connection con = new dbconfig().getConnection();
                        Statement stat = con.createStatement();
                        ResultSet res = stat.executeQuery("SELECT COUNT(*) AS count, SUM(tblnc) AS balance, SUM(dpst) AS deposit FROM cin");
                        if (res.next()) {
                            totalCustomers = res.getInt("count");
                            totalBalance = res.getDouble("balance");
                            totalDeposit = res.getDouble("deposit");
                        }
                    } catch (Exception e) {
                        out.print("<div class='alert alert-danger'>"+e+"</div>");
                    }
                %>

                <div class="col-xl-3 col-md-6">
                    <div class="card bg-primary text-white mb-4">
                        <div class="card-body">Total Customers</div>
                        <div class="card-footer d-flex align-items-center justify-content-between">
                            <span><%= totalCustomers %></span>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6">
                    <div class="card bg-success text-white mb-4">
                        <div class="card-body">Total Balance</div>
                        <div class="card-footer d-flex align-items-center justify-content-between">
                             <%= String.format("%.2f", totalBalance) %>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6">
                    <div class="card bg-warning text-white mb-4">
                        <div class="card-body">Total Deposit</div>
                        <div class="card-footer d-flex align-items-center justify-content-between">
                             <%= String.format("%.2f", totalDeposit) %>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Customer Table -->
            <div class="card mb-4">
                <div class="card-header">
                    <i class="fas fa-table mr-1"></i>
                    Customer Information
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Type</th>
                                    <th>Name</th>
                                    <th>Room Number</th>
                                    <th>Check-in Time</th>
                                    <th>Check-out Time</th>
                                    <th>Total Price</th>
                                    <th>Deposit</th>
                                    <th>Extra Hour</th>
                                    <th>Total Balance</th>
                                    <th>Amount Status</th>
                                   
                                </tr>
                            </thead>
                            <tbody>
                            <%
                                try {
                                    Connection con = new dbconfig().getConnection();
                                    Statement stat = con.createStatement();
                                    ResultSet res = stat.executeQuery("SELECT * FROM cin");

                                    while (res.next()) {
                                        String id = res.getString("id");
                                        String name = res.getString("name");
                                        String cid = res.getString("cid");
                                        String ronum = res.getString("ronum");
                                        String ctime = res.getString("ctime");
                                        String cotime = res.getString("cotime");
                                        String tprice = res.getString("tprice");
                                        String dpst = res.getString("dpst");
                                        String tblnc = res.getString("tblnc");
                                        String ehour = res.getString("ehour");
                                        String amnt = res.getString("amnt");

                                        out.print("<tr>");
                                        out.print("<td>" + id + "</td>");
                                        out.print("<td>" + cid + "</td>");
                                        out.print("<td>" + name + "</td>");
                                        out.print("<td>" + ronum + "</td>");
                                        out.print("<td>" + ctime + "</td>");
                                        out.print("<td>" + cotime + "</td>");
                                        out.print("<td>" + tprice + "</td>");
                                        out.print("<td>" + dpst + "</td>");
                                        out.print("<td>" + ehour + "</td>");
                                        out.print("<td>" + tblnc + "</td>");
                                        out.print("<td>" + amnt + "</td>");
                                        
                                        out.print("</tr>");
                                    }
                                } catch (Exception e) {
                                    out.print("<tr><td colspan='12'>" + e + "</td></tr>");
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


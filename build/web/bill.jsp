<%@page import="java.sql.*"%>
<%@page import="database.dbconfig"%>
<%@include file="rheader.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">
            <h1 class="mt-4">Customer Bill</h1>
            <ol class="breadcrumb mb-4">
                <li class="breadcrumb-item active">Generated Bill Summary</li>
            </ol>

            <div class="card mb-4">
                <div class="card-body">
                    <%
                        String id = request.getParameter("id");
                        String ronum = request.getParameter("ronum");
                        String query = "";

                        if (id != null && !id.trim().isEmpty()) {
                            query = "SELECT * FROM cin WHERE id='" + id + "'";
                        } else if (ronum != null && !ronum.trim().isEmpty()) {
                            query = "SELECT * FROM cin WHERE ronum='" + ronum + "'";
                        } else {
                            out.print("<div class='alert alert-danger'>No customer ID or room number provided!</div>");
                            return;
                        }

                        try {
                            Class.forName("com.mysql.jdbc.Driver");
                            Connection con = new dbconfig().getConnection();
                            Statement stat = con.createStatement();
                            ResultSet res = stat.executeQuery(query);

                            if (res.next()) {
                                String cid = res.getString("cid");
                                String name = res.getString("name");
                                String room = res.getString("ronum");
                                String ctime = res.getString("ctime");
                                String cotime = res.getString("cotime");
                                String tprice = res.getString("tprice");
                                String dpst = res.getString("dpst");
                                String ehour = res.getString("ehour");
                                String tblnc = res.getString("tblnc");
                                String amnt = res.getString("amnt");
                    %>

                    <div class="row">
                        <div class="col-md-6">
                            <table class="table table-bordered">
                                <tr><th>ID Type</th><td><%= cid %></td></tr>
                                <tr><th>Name</th><td><%= name %></td></tr>
                                <tr><th>Room Number</th><td><%= room %></td></tr>
                                <tr><th>Check-in Time</th><td><%= ctime %></td></tr>
                                <tr><th>Check-out Time</th><td><%= cotime %></td></tr>
                            </table>
                        </div>
                        <div class="col-md-6">
                            <table class="table table-bordered">
                                <tr><th>Total Price</th><td><%= tprice %></td></tr>
                                <tr><th>Deposit</th><td><%= dpst %></td></tr>
                                <tr><th>Extra Hours</th><td><%= ehour %></td></tr>
                                <tr><th>Total Balance</th><td><%= tblnc %></td></tr>
                                <tr><th>Amount Status</th><td><%= amnt %></td></tr>
                            </table>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <button class="btn btn-success" onclick="window.print();"><i class="fas fa-print"></i> Print Bill</button>
                    </div>

                    <%
                            } else {
                                out.print("<div class='alert alert-warning'>No customer data found.</div>");
                            }
                            res.close();
                            stat.close();
                            con.close();
                        } catch (Exception e) {
                            out.print("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                        }
                    %>
                </div>
            </div>
        </div>
    </main>


<%@include file="footer.jsp" %>

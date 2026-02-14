<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="rheader.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">
            <h1 class="mt-4">Checked-Out Customers</h1>
            <ol class="breadcrumb mb-4">
                <li class="breadcrumb-item active">List of customers who have completed checkout</li>
            </ol>

            <div class="card mb-4">
                <div class="card-header">
                    <i class="fas fa-table mr-1"></i> Checked Out Customer List
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>ID Type</th>
                                    <th>Room No</th>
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
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = new dbconfig().getConnection();
            Statement stat = con.createStatement();

            ResultSet res = stat.executeQuery("SELECT * FROM `cin` WHERE `cotime` != '0'");
            boolean hasData = false;

            while (res.next()) {
                hasData = true;
    %>
    <tr>
        <td><%= res.getString("id") %></td>
        <td><%= res.getString("name") %></td>
        <td><%= res.getString("cid") %></td>
        <td><%= res.getString("ronum") %></td>
        <td><%= res.getString("ctime") %></td>
        <td><%= res.getString("cotime") %></td>
        <td><%= res.getString("tprice") %></td>
        <td><%= res.getString("dpst") %></td>
        <td><%= res.getString("ehour") %></td>
        <td><%= res.getString("tblnc") %></td>
        <td><%= res.getString("amnt") %></td>
        <td>
            <a href='bill.jsp?ronum=<%= res.getString("ronum") %>' class='btn btn-primary btn-sm'>
                <i class="fas fa-file-invoice"></i> Generate Bill
            </a>
        </td>
    </tr>
    <%
            }
            if (!hasData) {
                out.print("<tr><td colspan='12' class='text-center'>No checked-out customers found.</td></tr>");
            }
            res.close();
            stat.close();
            con.close();
        } catch (Exception e) {
            out.print("<tr><td colspan='12'>Error: " + e.getMessage() + "</td></tr>");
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

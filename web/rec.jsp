<%@page import="java.sql.*"%>
<%@page import="database.dbconfig"%>
<%@include file="aheader.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">

            <h1 class="mt-4">Add Receptionist And View</h1>
            <ol class="breadcrumb mb-4">
                <li class="breadcrumb-item active">To add a new Receptionist, please fill in the details below.</li>
            </ol>

            <!-- Form Section -->
            <form method="POST" action="recdb">
                <div class="form-row">
                    <div class="col-md-3">
                        <label>Username</label>
                        <input class="form-control" name="name" required />
                    </div>
                    <div class="col-md-3">
                        <label>Phone Number</label>
                        <input class="form-control" name="phno" type="number" required />
                    </div>
                    <div class="col-md-3">
                        <label>Email</label>
                        <input class="form-control" name="email" type="email" required />
                    </div>
                    <div class="col-md-3">
                        <label>Salary</label>
                        <input class="form-control" name="slry" required />
                    </div>
                    <div class="col-md-3">
                        <label>Password</label>
                        <input class="form-control" name="pass" type="password" required />
                    </div>
                    <div class="col-md-3">
                        <label>Confirm Password</label>
                        <input class="form-control" name="cpass" type="password" required />
                    </div>
                    <div class="col-md-3 mt-4">
                        <input type="submit" value="ADD" class="btn btn-primary btn-block" />
                    </div>
                </div>
            </form>

            <!-- Display Messages (if any) -->
            <%
                String msg = request.getParameter("msg");
                if (msg != null) {
                    if (msg.equals("success")) {
                        out.print("<div class='alert alert-success mt-3'>Circular added successfully!</div>");
                    } else if (msg.equals("fail")) {
                        out.print("<div class='alert alert-danger mt-3'>Failed to add circular!</div>");
                    } else if (msg.equals("nomatch")) {
                        out.print("<div class='alert alert-warning mt-3'>Passwords do not match!</div>");
                    }
                }
            %>

            
            
            
            <br>
            <!-- View Circular Table -->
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
                                    <th>Delete</th>
                                    <th>Edit</th>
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
                                            out.print("<td><a href='dltr?rname=" + name + "' class='btn btn-danger btn-sm' onclick=\"return confirm('Are you sure you want to delete this ?');\"><i class='fas fa-trash'></i> Delete</a></td>");
                                            out.print("<td><a class='btn btn-warning btn-sm' href='editr.jsp?rname=" + name + "'>Edit</a></td>");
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

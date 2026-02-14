<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>

    <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
    
   <h1 class="mt-4">Add Drivers</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To add a Driver Details, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="drdb" >
                                
                                
                                 <div class="form-row">
                                     
                                       <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Enter Name</label>
                                                        <input class="form-control" id="name" type="text" name="name" placeholder="Enter Name" required/>
                                                    </div>
                                                </div>
                                       <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="phno">Phone Number</label>
                                                        <input class="form-control" id="phno" type="number" name="phno" placeholder="Enter Number" required/>
                                                    </div>
                                                </div>
                                     
                                       <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="age">Enter Age</label>
                                                        <input class="form-control" id="age" type="number" name="age" placeholder="Enter Age" required/>
                                                    </div>
                                                </div>
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="gender">Gender</label>
                                                         <select class="form-control" name="gender" required>
                                                            <option disabled="true" selected="true" value="">Select Type</option>
                                                            <option>Male</option>
                                                            <option>Female</option>
                                                         </select>
                                                    </div>
                                                </div>
                                     
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="slry">Salary</label>
                                                        <input class="form-control" id="slry" type="text" name="slry" placeholder="Enter Salary" required/>
                                                    </div>
                                                </div>
                                 
                                       
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="cmodel">Car Model</label>
                                                        <input class="form-control" id="cmodel" type="text" name="cmodel" placeholder="Enter Car Model" required/>
                                                    </div>
                                                </div>
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                            <div class="form-group mt-4 mb-0"><input type="submit" value="ADD" name="add" class="btn btn-primary btn-block"></div>
                                                    </div>
                                     </div>
                                 </div>
                            </form>
                        </div>
   
   
   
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
                                    <th>Delete</th>
                                    <th>Edit</th>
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
                                            out.print("<td><a href='dltd?dname=" + name + "' class='btn btn-danger btn-sm' onclick=\"return confirm('Are you sure you want to delete this Driver?');\"><i class='fas fa-trash'></i> Delete</a></td>");
                                            out.print("<td><a class='btn btn-warning btn-sm' href='editd.jsp?dname=" + name + "'>Edit</a></td>");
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
 

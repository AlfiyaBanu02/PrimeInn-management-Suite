<%@page import="java.sql.*" %>
<%@page import="database.dbconfig" %>
<%@include file="aheader.jsp" %>

<div id="layoutSidenav_content">
    <main>
        <div class="container-fluid">
            <h1 class="mt-4">Add Employees & View</h1>

            <div class="card mb-4">
                <div class="card-header"><i class="fas fa-user-plus mr-1"></i> Add New Employee</div>
                <div class="card-body">
                    <form action="empdb" method="post">
                        <div class="form-row">
                            <!-- Name -->
                            <div class="col-md-3">
                                <label>Name</label>
                                <input class="form-control" name="name" type="text" required />
                            </div>
                            <!-- Email -->
                            <div class="col-md-3">
                                <label>Email</label>
                                <input class="form-control" name="email" type="email" required />
                            </div>
                            <!-- Phone -->
                            <div class="col-md-3">
                                <label>Phone Number</label>
                                <input class="form-control" name="phno" type="text" required />
                            </div>
                            <!-- Job Dropdown -->
                            <div class="col-md-3">
                                <label>Job</label>
                                <select class="form-control" name="job" required>
                                    <option disabled selected value="">Select Job</option>
                                    <%
                                        try {
                                            Connection con = new dbconfig().getConnection();
                                            Statement st = con.createStatement();
                                            ResultSet res = st.executeQuery("SELECT * FROM addj");
                                            while (res.next()) {
                                                String jid = res.getString("id");
                                                String ejob = res.getString("ejob");
                                                out.print("<option value='" + jid + "'>" + ejob + "</option>");
                                            }
                                        } catch (Exception e) {
                                            out.print("<option>Error loading jobs</option>");
                                        }
                                    %>
                                </select>
                            </div>
                            <!-- Age -->
                            <div class="col-md-3">
                                <label>Age</label>
                                <input class="form-control" name="age" type="number" required />
                            </div>
                            <!-- Salary -->
                            <div class="col-md-3">
                                <label>Salary</label>
                                <input class="form-control" name="slry" type="number" required />
                            </div>
                            <!-- Submit -->
                            <div class="col-md-3 mt-4">
                                <input type="submit" value="ADD" class="btn btn-primary btn-block" />
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Employee Table -->
            <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                                Employees Details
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
                                                 <th>Delete</th>
                                    <th>Edit</th>
                                                
                                            </tr>
                                        </thead>
    
             <%
               
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `emp`");
               while(res.next())
              {
                String name=res.getString("name");
                String email=res.getString("email");
                String phno=res.getString("phno");
                String job=res.getString("job");
                String age=res.getString("age");
                 String slry=res.getString("slry");
                
                 Statement stat1=con.createStatement();
                ResultSet res1=stat1.executeQuery("SELECT * FROM `addj` where `id`='"+job+"'");
                while(res1.next())
                 {
                    String ejob=res1.getString("ejob");
                
                out.print("<tr><td>"+name+"</td><td>"+email+"</td><td>"+phno+"</td><td>"+ejob+"</td><td>"+age+"</td><td>"+slry+"</td>");
    out.print("<td><a href='dlte1?ename=" + name + "' class='btn btn-danger btn-sm' onclick=\"return confirm('Are you sure you want to delete this employee?');\"><i class='fas fa-trash'></i> Delete</a></td>");
     out.print("<td><a href='edite1.jsp?ename=" + name + "' class='btn btn-warning btn-sm'><i class='fas fa-edit'></i> Edit</a></td>");
 out.print("</tr>");
                 }
              }
                 }
                catch(Exception e){
                    out.print(e);
                    
                }
                 
                %>
 </table>
                                </div>
              </div>
        </div>
 
 
    </main>


<%@include file="footer.jsp" %>

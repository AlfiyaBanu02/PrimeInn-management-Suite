
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>
 <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
  
    <center>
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
                
                out.print("<tr><td>"+name+"</td><td>"+email+"</td><td>"+phno+"</td><td>"+ejob+"</td><td>"+age+"</td><td>"+slry+"</td><td><a href='dlte1?ename="+name+"'>Delete</a></td><td><a href='edite1.jsp?ename="+name+"'>Edit</a></td></tr>");
    
      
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
    </center>  
                    </div>
                </main>
 
</body>
</html>
<%@include file="footer.jsp" %>
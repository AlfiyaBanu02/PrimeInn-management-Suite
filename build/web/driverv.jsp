


<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="rheader.jsp" %>

<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">


         <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                                Driver Information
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
                                                     <th>Car Model</th>
                                                
                                            </tr>
                                        </thead>
    
            <%
     
            String dname=request.getParameter("dname");
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `drvr` where `name`='"+dname+"'");
               while(res.next())
              {
                String name=res.getString("name");
                String phno=res.getString("phno");
                String age=res.getString("age");
                String gender=res.getString("gender");
                String cmodel=res.getString("cmodel");
              
                
                
                out.print("<tr><td>"+name+"</td><td>"+phno+"</td><td>"+age+"</td><td>"+gender+"</td><td>"+cmodel+"</td></tr>");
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
     
    
  </div>
                </main>
                                    
                <%@include file="footer.jsp" %>
                 
</body>
 
</html>
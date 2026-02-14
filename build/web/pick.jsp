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
                                Pickup Service
                            </div>
              <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                        <thead>
                                            <tr>
                                                <th>Car Model</th>
                                                
                                            </tr>
                                        </thead>
    
            <%
                
                
                 
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `drvr`");
               while(res.next())
              {
                String cmodel=res.getString("cmodel");
                 String name=res.getString("name");
                
                
              
                
                
                out.print("<tr><td>"+cmodel+"</td><td><a href='driverv.jsp?dname=" + name + "' class='btn btn-info btn-sm'><i class='fas fa-eye'></i> View</a></tr>");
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
                 
    
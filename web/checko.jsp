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
                                Checkout
                            </div>
              <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                        <thead>
                                            <tr>
                                                <th>Name</th>
                                                <th>Room Number</th>
                                                
                                                
                                            </tr>
                                        </thead>
            
    
    
            <%
            
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `cin` where `cotime`='0'");
              
               while(res.next())
              {
                String name=res.getString("name");
                String ronum=res.getString("ronum");
               
               
                      
                
                out.print("<tr><td>"+name+"</td><td>"+ronum+"</td></td><td><a href='checkout.jsp?num=" + ronum + "' class='btn btn-success btn-sm'> <i class='fas fa-sign-out-alt'></i> CheckOut</a></tr>");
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
                
                

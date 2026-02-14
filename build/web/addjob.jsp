
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>
<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
  
  
  <h1 class="mt-4">Add Job And View</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To add a new Job, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="addjobdb" >
                                
                                
                                 <div class="form-row">
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="ejob">Enter Job</label>
                                                        <input class="form-control" id="ejob" type="text" name="ejob" placeholder="Enter Job Type" required/>
                                                         <input class="form-control" id="ejob" type="hidden" name="job" />
                                                    
                                                    </div>
                                                </div>
                                 </div>
                            
                                            <div class="col-md-3">
                                                    <div class="form-group">
                                            <div class="form-group mt-4 mb-0"><input type="submit" value="ADD" name="add" class="btn btn-primary btn-block"></div>
                                                    </div>
                                     </div>
                                </form>
                        </div>
                                
    
  
  <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                               Rooms Details
                            </div>
              <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                        <thead>
                                            <tr>
                                                
                                                <th>Job</th>
                                                 <th>Delete</th>
                                               
                                                
                                            </tr>
                                        </thead>
    
             <%
               
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `addj`");
               while(res.next())
              {
               
                String ejob=res.getString("ejob");
                
                
                
                
                
                out.print("<tr><td>"+ejob+"</td>");
    out.print("<td><a href='dltj?job=" + ejob + "' class='btn btn-danger btn-sm' onclick=\"return confirm('Are you sure you want to delete this Room?');\"><i class='fas fa-trash'></i> Delete</a></td>");
   out.print("</tr>");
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
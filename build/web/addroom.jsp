<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>
<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">

<h1 class="mt-4">Add Rooms And View</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To add a new Rooms, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="roomdb" >
                                
                                
                                 <div class="form-row">
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="rno">Enter Room Number</label>
                                                        <input class="form-control" id="rno" type="number" name="rno" placeholder="Enter Room Number" required/>
                                                    </div>
                                                </div>
                                     
                                 <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="avl">Available</label>
                                                         <select class="form-control" name="avl" required>
                                                            <option disabled="true" selected="true" value="">Select Type</option>
                                                            <option>Available</option>
                                                            <option>Occupied</option>
                                                         </select>
                                                    </div>
                                                </div>
                                     
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="clnsts">Cleaning Status</label>
                                                         <select class="form-control" name="clnsts" required>
                                                            <option disabled="true" selected="true" value="">Select Type</option>
                                                            <option>Cleaned</option>
                                                            <option>Dirty</option>
                                                         </select>
                                                    </div>
                                                </div>
                                     
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="price">Enter Price</label>
                                                        <input class="form-control" id="price" type="number" name="price" placeholder="Enter Price" required/>
                                                    </div>
                                                </div>
                                     
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="btype">Bed Type</label>
                                                         <select class="form-control" name="btype" required>
                                                            <option disabled="true" selected="true" value="">Select Type</option>
                                                            <option>Single Bed</option>
                                                            <option>Double Bed</option>
                                                         </select>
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
                                                <th>Room Number</th>
                                                <th>Availability</th>
                                                <th>Cleaning Status</th>
                                                <th>Room Price</th>
                                                <th>Bed Type</th>
                                                 <th>Delete</th>
                                               
                                                
                                            </tr>
                                        </thead>
    
             <%
               
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `room`");
               while(res.next())
              {
                String rno=res.getString("rno");
                String avl=res.getString("avl");
                String clnsts=res.getString("clnsts");
                String price=res.getString("price");
                String btype=res.getString("btype");
                
                
                
                
                out.print("<tr><td>"+rno+"</td><td>"+avl+"</td><td>"+clnsts+"</td><td>"+price+"</td><td>"+btype+"</td>");
    out.print("<td><a href='dltroom?rno=" + rno + "' class='btn btn-danger btn-sm' onclick=\"return confirm('Are you sure you want to delete this Room?');\"><i class='fas fa-trash'></i> Delete</a></td>");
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
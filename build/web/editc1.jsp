<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>
 <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
                        
                        
                        <%
                String mname=request.getParameter("mname");
                String cid=null;
                String no=null;
                String name=null;
                String gender=null;
                String ronum=null;
                String price=null;
                String btype=null;
                String ctime=null;
                String dpst=null;
               
                
               try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
               
  
               ResultSet res=stat.executeQuery("SELECT * FROM `cust` WHERE `no`='"+no+"'");
               while(res.next())
              {
                 cid=res.getString("cid");
                  name=res.getString("name");
                 gender=res.getString("gender");
                 ronum=res.getString("ronum");
                 price=res.getString("price");
                 btype=res.getString("btype");
                 ctime=res.getString("ctime");
                 dpst=res.getString("dpst");
              }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                
                
                %>


<h1 class="mt-4">Update Customer Form</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To Update Customer Detials, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="editc1db?no=<% out.print(no); %>" >
                                
                                
                                 <div class="form-row">
                                 <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="cid">Enter ID</label>
                                                         <select class="form-control" name="cid" value="<% out.print(cid); %>" required>
                                                            <option disabled="true" selected="true" value="">AdharCard</option>
                                                            <option>AdharCard</option>
                                                            <option>Driving License</option>
                                                            <option>Passport</option>
                                                             <option>Voter ID</option>
                                                         </select>
                                                    </div>
                                                </div>
                                
                                       
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="no">ID NUmber</label>
                                                        <input class="form-control" id="no" type="number" name="no" value="<% out.print(no); %>" required/>
                                                    </div>
                                                </div>
                                     
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Name</label>
                                                        <input class="form-control" id="name" type="text" name="name" value="<% out.print(name); %>" required/>
                                                    </div>
                                                </div>
                                     
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="gender">Gender</label>
                                                         <select class="form-control" name="gender" value="<% out.print(gender); %>" required>
                                                            <option disabled="true" selected="true" value="">Select Gender</option>
                                                            <option>Male</option>
                                                            <option>Female</option>
                                                            <option>Others/option>
                                                         </select>
                                                    </div>
                                                </div>
                                    
                                     
                                   
                                <div class="card mb-4">
                                <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                                Available Rooms
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                      
                                   
                                        <thead>
                                            <tr>
                                                <th>Room Number</th>
                                                <th>Price</th>
                                                <th>Bed Type</th>
                                            </tr>
                                        </thead>
                                         <input type="checkbox" id="myCheckbox">
    
            <%
                
                 String rno=request.getParameter("rno");
                 
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `room` where `avl`='Available'");
               while(res.next())
              {
               rno=res.getString("rno");
                String avl=res.getString("avl");
                String clnsts=res.getString("clnsts");
                price=res.getString("price");
                btype=res.getString("btype");
              
                 
              
                
                
                out.print("<tr><td>"+rno+"</td><td>"+price+"</td><td>"+btype+"</td></tr>");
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
                 <div class="form-row">
                                     <div class="col-md-3">
                                    <div class="form-group">
                                    <label class="small mb-1" for="price">Price</label>
                                    <input class="form-control" id="price" type="number" name="price" value="<% out.print(price); %>" required/>
                                    </div>
                                    </div>
                
                                                    <div class="col-md-3">
                                    <div class="form-group">
                                    <label class="small mb-1" for="dpst">deposit</label>
                                    <input class="form-control" id="dpst" type="number" name="dpst" value="<% out.print(dpst); %>" required/>
                                    </div>
                                    </div>
                
                                               <div class="col-md-3">
                                                    <div class="form-group">
                                            <div class="form-group mt-4 mb-0"><input type="submit" value="Update" name="add" class="btn btn-primary btn-block"></div>
                                                    </div>
                                     </div>
                 </div>
                                            
                                
                       
                                        </form>
                        </div>  
                        
                        
                        
                        </div>
                </main>
 

<%@include file="footer.jsp" %>
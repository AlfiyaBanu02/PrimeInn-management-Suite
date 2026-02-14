<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="rheader.jsp" %>

<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">

           
          
               
            

              <%
                String num=request.getParameter("num");
               
                String ronum=null;
               
                  
                   
                    
                    
               try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
               
  
               ResultSet res=stat.executeQuery("SELECT * FROM `cust` WHERE `ronum`='"+num+"'");
               while(res.next())
              {
                
                 ronum=res.getString("ronum");
                 
                  
                      
                    
                    
              }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                
                
                %>
                
                
                 <h1 class="mt-4">Change Room</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">Change Your Room Here</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="updatedb?num=<% out.print(num); %>" enctype="multipart/form-data">
                                
                                        <div class="form-row">
                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="ronum">Available Room Number</label>
                                                         <select class="form-control" name="ronum" required>
                                                            <option disabled="true" selected="true" value="">Select Room</option>
                                                            
                                                            <% 
                           
             
                 try{
                
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `room` where `avl`='Available'");
               while(res.next())
                   
              {
                 
                String rnum=res.getString("rno");
                String rno=res.getString("rno");
                
               
               
                out.print("<option value="+rnum+">"+rno+"</option>");
               }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                %>
                </select>
            </div>
                </div>
            

           

                                           <div class="col-md-3">
                                           <div class="form-group">
                                           <div class="form-group mt-4 mb-0"><input type="submit" value="SUBMIT" name="submit" class="btn btn-primary btn-block"></div>
                                           </div>
                                     </div>
                
      
         </form>
    </div>
                           
    
                        </div>  
                    </div>
                
                </main>
                
                                                           
                
                


 <%@include file="footer.jsp" %>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>
 <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
                        
                     <%
               
                String ename=request.getParameter("ename");
                String name=null;
                String email=null;
                String phno=null;
                String job=null;
                String age=null;
                String slry=null;
               
                
               try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
               
  
               ResultSet res=stat.executeQuery("SELECT * FROM `emp` WHERE `name`='"+ename+"'");
               while(res.next())
              {
                 name=res.getString("name");
                 email=res.getString("email");
                 phno=res.getString("phno");
                 job=res.getString("job");
                 age=res.getString("age");
                 slry=res.getString("slry");
              }
      
               
               }
                catch(Exception e){
                    out.print(e);
                    
                }
                
                
                
                %>

<h1 class="mt-4">Update Employees Details</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To Update Employees Details, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="edite1db?ename=<% out.print(ename); %>" >
                                
                                 <div class="form-row">
                                 <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Enter Name</label>
                                                        <input class="form-control" id="name" type="text" name="name" value="<% out.print(name); %>" required/>
                                                    </div>
                                                </div>
                                
                                 <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="email">Email</label>
                                                        <input class="form-control" id="email" type="email" name="email" value="<% out.print(email); %>" required/>
                                                    </div>
                                                </div>
                                
                                 <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="phno">Phone Number</label>
                                                        <input class="form-control" id="phno" type="number" name="phno" value="<% out.print(phno); %>" required/>
                                                    </div>
                                                </div>
                                
                                
                               <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="job">Enter Job</label>
                                                         <select class="form-control" name="job" value="<% out.print(job); %>" required>
                                                            <option disabled="true" selected="true" value="">Select Type</option>
                                                             <% 
              
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat1=con.createStatement();
  
               ResultSet res=stat1.executeQuery("SELECT * FROM `addj`");
               while(res.next())
              {
                String jid=res.getString("id");
                String ejob=res.getString("ejob");
                
                
                
                out.print("<option value="+jid+">"+ejob+"</option>");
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
                                                        <label class="small mb-1" for="age">Enter Age</label>
                                                        <input class="form-control" id="age" type="age" name="age" value="<% out.print(age); %>" required/>
                                                    </div>
                                                </div>
                                     
                                                  <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="slry">Enter Salary</label>
                                                        <input class="form-control" id="slry" type="slry" name="slry" value="<% out.print(slry); %>" required/>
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
                </main>
 

<%@include file="footer.jsp" %>
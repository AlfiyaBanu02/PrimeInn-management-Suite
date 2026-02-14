<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="adminhed.jsp" %>

<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
<%
                String rname=request.getParameter("rname");
                String name=null;
                String phno=null;
                String email=null;
                String pass=null;
               
                
               try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
               
  
               ResultSet res=stat.executeQuery("SELECT * FROM `reception` WHERE `name`='"+rname+"'");
               while(res.next())
              {
                 name=res.getString("name");
                 phno=res.getString("phno");
                 email=res.getString("email");
                 pass=res.getString("pass");
              }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                
                
                %>


 <h1 class="mt-4">Update</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To Update Receptionist Details, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="editrdb?rname=<% out.print(rname); %>" >
                                
                                
                                 <div class="form-row">
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Enter Name</label>
                                                        <input class="form-control" id="name" type="text" name="name" value="<% out.print(name); %>" required />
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
                                                        <label class="small mb-1" for="email">Email</label>
                                                        <input class="form-control" id="email" type="email" name="email" value="<% out.print(email); %>" required/>
                                                    </div>
                                                </div>
                                     
                                     
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="pass">Enter Password</label>
                                                        <input class="form-control" id="pass" type="password" name="pass" value="<% out.print(pass); %>" required/>
                                                    </div>
                                                </div>
                                     
                                 </div>
                            
                                            <div class="col-md-3">
                                                    <div class="form-group">
                                            <div class="form-group mt-4 mb-0"><input type="submit" value="Update" name="add" class="btn btn-primary btn-block"></div>
                                                    </div>
                                     </div> 
                                      
                             
                            </form>
                        </div>
                            
                    </div>
                </main>
                            
                                     


 <%@include file="footer.jsp" %> 
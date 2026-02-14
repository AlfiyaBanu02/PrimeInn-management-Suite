<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="adminhed.jsp" %>



<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
                        
                        
                        <%
                String dname=request.getParameter("dname");
                String name=null;
                String phno=null;
                String age=null;
                String gender=null;
                String cmodel=null;
               
                
               try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
               
  
               ResultSet res=stat.executeQuery("SELECT * FROM `drvr` WHERE `name`='"+dname+"'");
               while(res.next())
              {
                 name=res.getString("name");
                 phno=res.getString("phno");
                 age=res.getString("age");
                 gender=res.getString("gender");
                 cmodel=res.getString("cmodel");
              }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                
                
                %>

                     <h1 class="mt-4">Update Driver Details</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To Update Driver Details, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="editddb?dname=<% out.print(dname); %>" >
                                
                                
                                 <div class="form-row">
                                     
                                       <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Enter Name</label>
                                                        <input class="form-control" id="name" type="text" name="name" value="<% out.print(name); %>" required/>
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
                                                        <label class="small mb-1" for="age">Enter Age</label>
                                                        <input class="form-control" id="age" type="number" name="age" value="<% out.print(age); %>" required/>
                                                    </div>
                                                </div>
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="gender">Gender</label>
                                                         <input class="form-control" id="gender" type="text" name="gender" value="<% out.print(gender); %>" required/>
                                                    </div>
                                                </div>
                                     
                                 
                                       
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="cmodel">Car Model</label>
                                                        <input class="form-control" id="cmodel" type="text" name="cmodel" value="<% out.print(cmodel); %>" required/>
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
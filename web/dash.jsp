<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="adminhed.jsp" %>

  <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
    
          <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                             Customer Information
                            </div>
              <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Type</th>
                                                <th>Name</th>
                                                <th>Room Number/th>
                                                <th>Check in Time</th>
                                                <th>Check out Time</th>
                                                <th>Total Price</th>
                                                 <th>Deposit</th>
                                                <th>Extra Hour</th>
                                                <th>Total Balance</th>
                                                <th>Amount Status</th>
                                                
                                            </tr>
                                        </thead>
    
             <%
               String num=request.getParameter("num");
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `cin`");
               while(res.next())
              {
                String id=res.getString("id");
                String name=res.getString("name");
                String cid=res.getString("cid");
                String ronum=res.getString("ronum");
                String ctime=res.getString("ctime");
                String cotime=res.getString("cotime");
                String tprice=res.getString("tprice");
                String dpst=res.getString("dpst");
                String tblnc=res.getString("tblnc");
                String ehour=res.getString("ehour");
                String amnt=res.getString("amnt");
                
                
                out.print("<tr><td>"+id+"</td><td>"+cid+"</td><td>"+name+"</td><td>"+ronum+"</td><td>"+ctime+"</td><td>"+cotime+"</td><td>"+tprice+"</td><td>"+dpst+"</td><td>"+ehour+"</td><td>"+tblnc+"</td><td>"+amnt+"</td><td><a href='dltc?ronum="+ronum+"'>Delete</a></td></tr>");
    
      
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
  
  
  
  empv1
  
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="adminhed.jsp" %>
<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                                Employees Details
                            </div>
              <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                        <thead>
                                            <tr>
                                                <th>Name</th>
                                                <th>Email</th>
                                                <th>Phone Number</th>
                                                <th>Job</th>
                                                <th>Age</th>
                                                <th>Salary</th>
                                                
                                            </tr>
                                        </thead>
    
             <%
               
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `emp`");
               while(res.next())
              {
                String name=res.getString("name");
                String email=res.getString("email");
                String phno=res.getString("phno");
                String job=res.getString("job");
                String age=res.getString("age");
                 String slry=res.getString("slry");
                
                 Statement stat1=con.createStatement();
                ResultSet res1=stat1.executeQuery("SELECT * FROM `addj` where `id`='"+job+"'");
                while(res1.next())
                 {
                    String ejob=res1.getString("ejob");
                
                out.print("<tr><td>"+name+"</td><td>"+email+"</td><td>"+phno+"</td><td>"+ejob+"</td><td>"+age+"</td><td>"+slry+"</td><td><a href='dlte?ename="+name+"'>Delete</a></td><td><a href='edite.jsp?ename="+name+"'>Edit</a></td></tr>");
    
      
                 }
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

mview


<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="adminhed.jsp" %>
<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
  
   
         <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                                Manager
                            </div>
              <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                        <thead>
                                            <tr>
                                               
                                                 <th>Name</th>
                                                  <th>Phone Number</th>
                                                   <th>Email</th>
                                                    <th>Pass</th>
                                                    
                                                
                                            </tr>
                                        </thead>
    
            <%
     
           
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `mngr`");
               while(res.next())
              {
                String name=res.getString("name");
                String phno=res.getString("phno");
                String email=res.getString("email");
                String pass=res.getString("pass");
               
              
                
                
                out.print("<tr><td>"+name+"</td><td>"+phno+"</td><td>"+email+"</td><td>"+pass+"</td><td><a href='dltm?mname="+name+"'>Delete</a></td><td><a href='editm.jsp?mname="+name+"'>Edit</a></td></tr>");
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
                 
rview

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>
<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
  
    <h1 class="mt-4">Circular</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To add a new circular, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="recdb" >
                                
                                
                                 <div class="form-row">
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Username</label>
                                                        <input class="form-control" id="name" type="text" name="name" placeholder="Enter Name" required/>
                                                    </div>
                                                </div>
                                
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="phno">Enter Phone Number</label>
                                                        <input class="form-control" id="phno" type="number" name="phno" placeholder="Enter Number" required/>
                                                    </div>
                                                </div>
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="email">Enter Email</label>
                                                        <input class="form-control" id="email" type="email" name="email" placeholder="Enter Email" required/>
                                                    </div>
                                                </div>
                                     
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="slry">Enter Salary</label>
                                                        <input class="form-control" id="slry" type="text" name="slry" placeholder="Enter Salry" required/>
                                                    </div>
                                                </div>
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="pass">Enter Password</label>
                                                        <input class="form-control" id="pass" type="Password" name="pass" placeholder="Enter Password" required/>
                                                    </div>
                                                </div>
                                     
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="cpass">Confirm Password</label>
                                                        <input class="form-control" id="cpass" type="Password" name="cpass" placeholder="Enter Password" required/>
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
                                     
    
  </div>
                </main>
     <%@include file="footer.jsp" %>
 dview
 
 


<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="adminhed.jsp" %>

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
                                                     <th>Salary</th>
                                                     <th>Car Model</th>
                                                     
                                                
                                            </tr>
                                        </thead>
    
            <%
     
            String dname=request.getParameter("dname");
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `drvr`");
               while(res.next())
              {
                String name=res.getString("name");
                String phno=res.getString("phno");
                String age=res.getString("age");
                String gender=res.getString("gender");
                String slry=res.getString("slry");
                String cmodel=res.getString("cmodel");
              
                
                
                out.print("<tr><td>"+name+"</td><td>"+phno+"</td><td>"+age+"</td><td>"+gender+"</td><td>"+slry+"</td><td>"+cmodel+"</td><td><a href='dltd?dname="+name+"'>Delete</a></td><td><a href='editd.jsp?dname="+name+"'>Edit</a></td></tr>");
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
                 

  
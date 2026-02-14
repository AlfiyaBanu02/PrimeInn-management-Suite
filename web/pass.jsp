<%
     HttpSession hs=request.getSession();
     String mname=null;
     String pass=null;
     try
     {
         mname=hs.getAttribute("mname").toString();
         pass=hs.getAttribute("mpass").toString();
         if(mname==null || pass==null ||mname=="" || pass=="")
         {
             out.println("<meta http-equiv = \"refresh\" content = \"0;mlogout\" />");
         }
     }
     catch(Exception e)
     {
         out.println("<meta http-equiv = \"refresh\" content = \"0;mlogout\" />");
     }
    %>


<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>
<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">

                     <h1 class="mt-4">Change Password</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To Change Your Password, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="passdb">
                                
                                
                                 <div class="form-row">
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="opass">Enter Old Password</label>
                                                        <input class="form-control" id="opass" type="paswword" name="opass" placeholder="Enter Old Password" required/>
                                                    </div>
                                                </div> 
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="pass">Enter New Password</label>
                                                        <input class="form-control" id="pass" type="password" name="pass" placeholder="Enter New Password" required/>
                                                    </div>
                                                </div> 
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="cpass">Confirm Password</label>
                                                        <input class="form-control" id="cpass" type="password" name="cpass" placeholder="confirm Password" required/>
                                                    </div>
                                                </div> 
                                     
                                     
                                     
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                            <div class="form-group mt-4 mb-0"><input type="submit" value="Submit" name="add" class="btn btn-primary btn-block"></div>
                                                    </div>
                                     </div>
                                     
                        
                         </div>
                            </form>
                </main>
<%@include file="footer.jsp" %>
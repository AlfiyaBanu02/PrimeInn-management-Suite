<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="adminhed.jsp" %>

<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
  
    
   <h1 class="mt-4">Add Manager</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To add a new Manager, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="addmdb" >
                                
                                
                                 <div class="form-row">
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Enter Name</label>
                                                        <input class="form-control" id="name" type="text" name="name" placeholder="Enter Name" required/>
                                                    </div>
                                                </div>
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="phno">Phone Number</label>
                                                        <input class="form-control" id="phno" type="number" name="phno" placeholder="Enter Phone number" required/>
                                                    </div>
                                                </div>
                                     
                                     
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="email">Email</label>
                                                        <input class="form-control" id="email" type="email" name="email" placeholder="Enter Email" required/>
                                                    </div>
                                                </div>
                                     
                                     
                                      
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="slry">Salary</label>
                                                        <input class="form-control" id="slry" type="text" name="slry" placeholder="Enter Salary" required/>
                                                    </div>
                                                </div>
                                     
                                    
                                 </div>
                            
                                            <div class="col-md-3">
                                                    <div class="form-group">
                                            <div class="form-group mt-4 mb-0"><button type="submit" name="add" class="btn btn-success btn-lg btn-block">
    <i class="fas fa-user-plus"></i> Add Manager
</button>
</div>
                                                    </div>
                                     </div>
                                </form>
                        </div>
                                
  </div>
                </main>
     <%@include file="footer.jsp" %>

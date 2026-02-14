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
                String rno=null;
                String clnsts=null;
                
                    
               try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
               
  
               ResultSet res=stat.executeQuery("SELECT * FROM `room` WHERE `rno`='"+num+"'");
               while(res.next())
              {
                 rno=res.getString("rno");
                 clnsts=res.getString("clnsts");
                 
                    
                    
              }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                
                
                %>
                
                <h1 class="mt-4">Update</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">Update The Cleaning Status Below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                            <form method="POST" action="clndb?num=<% out.print(num); %>" >
                                
                                
                                 <div class="form-row">
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="rno">ID Number</label>
                                                        <input class="form-control" id="rno" type="number" name="rno"  value="<% out.print(rno); %>" readonly/>
                                                    </div>
                                                </div>
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="clnsts">Cleaning Status</label>
                                                        <input class="form-control" id="clnsts" type="text" name="clnsts" placeholder="Enter Cleaning status" required/>
                                                    </div>
                                                </div>
                                 </div>
                                
                                 <div class="col-md-3">
                                                    <div class="form-group mt-4 mb-0">
    <button type="submit" class="btn btn-success btn-lg btn-block">
        <i class="fas fa-check-circle"></i> Submit
    </button>
</div>

                                     </div>
                            </form>
    
                    </div>
                </main>
  <%@include file="footer.jsp" %>    

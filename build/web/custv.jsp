
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>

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
                                                <th>Room Number</th>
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
                
                
                out.print("<tr><td>"+id+"</td><td>"+cid+"</td><td>"+name+"</td><td>"+ronum+"</td><td>"+ctime+"</td><td>"+cotime+"</td><td>"+tprice+"</td><td>"+dpst+"</td><td>"+ehour+"</td><td>"+tblnc+"</td><td>"+amnt+"</td><td><a href='dltc?ronum="+ronum+"' class='btn btn-danger btn-sm' onclick=\"return confirm('Are you sure you want to delete this entry?');\"><i class='fas fa-trash'></i> Delete</a></td></tr>");

      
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

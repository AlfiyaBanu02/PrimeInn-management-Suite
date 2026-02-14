<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.*"%>
<%@include file="rheader.jsp" %>

<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">

         <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                                Rooms
                            </div>
              <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                       
                                        <thead>
                                            <tr>
                                                <th>Room Number</th>
                                                <th>Room Availibility</th>
                                                <th>Cleaning Status</th>
                                                <th>Price</th>
                                                <th>Bed Type</th>
                                                
                                            </tr>
                                        </thead>
    
            <%
               
                 String rno=request.getParameter("rno");
                 
                 try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
  
               ResultSet res=stat.executeQuery("SELECT * FROM `room`");
               while(res.next())
              {
               rno=res.getString("rno");
                String avl=res.getString("avl");
                String clnsts=res.getString("clnsts");
                String price=res.getString("price");
                String btype=res.getString("btype");
                
           out.print("<tr>");
    out.print("<td>" + rno + "</td>");

    // Color for Availability column
    String avlColor = "black";
    if ("Available".equalsIgnoreCase(avl)) {
        avlColor = "green";
    } else if ("Occupied".equalsIgnoreCase(avl)) {
        avlColor = "red";
    }
    out.print("<td style='color:" + avlColor + ";'>" + avl + "</td>");

    // Color for Cleaning Status column
    String clnColor = "black";
    if ("Cleaned".equalsIgnoreCase(clnsts)) {
        clnColor = "blue";
    } else if ("Dirty".equalsIgnoreCase(clnsts)) {
        clnColor = "orange";
    }

    out.print("<td style='color:" + clnColor + ";'>" + clnsts + "</td>");
    
    
    


    out.print("<td>" + price + "</td>");
    
     // Color for Cleaning Status column
    String bedColor = "black";
    if ("Single Bed".equalsIgnoreCase(btype)) {
        bedColor = "brown";
    } else if ("Double Bed".equalsIgnoreCase(btype)) {
        bedColor = "purple";
    }

    out.print("<td style='color:" + bedColor + ";'>" + btype + "</td>");
   
    out.print("</tr>");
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
                 

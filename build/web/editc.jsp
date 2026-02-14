<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="adminhed.jsp" %>


<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
                        
                        
                        
                        <style>
    label { display: block; margin-top: 10px; }
  </style>
  <script>
let selectedRoomPrice = 0;

function setRoomDetails(radio) {
  selectedRoomPrice = parseFloat(radio.getAttribute('data-price')) || 0;
  const bedType = radio.getAttribute('data-btype') || '';

  document.getElementById("roomPrice").value = selectedRoomPrice;
  document.getElementById("btype").value = bedType;
  
  calculateTotal();
}

function calculateTotal() {
  const days = parseInt(document.getElementById("nod").value) || 0;
  const total = selectedRoomPrice * days;
  document.getElementById("tprice").value = total.toFixed(2);
}
</script>


<%
                String cname=request.getParameter("cname");
                String cid=null;
                String no=null;
                String name=null;
                String gender=null;
                String ronum=null;
                String price=null;
                String btype=null;
                String ctime=null;
                String dpst=null;
                String tprice=null;
                String phno=null;
                String email=null;
                 String nod=null;
               
                
               try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
               
  
               ResultSet res=stat.executeQuery("SELECT * FROM `cust` WHERE `name`='"+cname+"'");
               while(res.next())
              {
                 cid=res.getString("cid");
                 no=res.getString("no");
                 name=res.getString("name");
                 phno=res.getString("phno");
                 email=res.getString("email");
                 gender=res.getString("gender");
                 ronum=res.getString("ronum");
                 price=res.getString("price");
                 btype=res.getString("btype");
                 ctime=res.getString("ctime");
                 tprice=res.getString("tprice");
                 dpst=res.getString("dpst");
                 nod=res.getString("nod");
                 
              }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                
                
                %>


<h1 class="mt-4">Update Customer Form</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">To Update Customer Detials, please fill in the details below.</li>
                        </ol>
                        <div class="align-items-center">
                            

                          <form method="POST" action="editcdb?cname=<%= cname %>">

                                
                                
                                 <div class="form-row">
                                     
                                    <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Enter Name</label>
                                                        <input class="form-control" id="name" type="text" name="name" value="<% out.print(name); %>" required />
                                                    </div>
                                                </div>
    
                                          
                                     
                                       <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="cid">ID Type</label>
                                                         <select class="form-control" name="cid" required>
                                                            <option disabled="true" selected="true" >Select Type</option>
                                                            <option>AdharCard</option>
                                                            <option>Driving License</option>
                                                            <option>Passport</option>
                                                             <option>Voter ID</option>
                                                         </select>
                                                    </div>
                                                </div>
                                     
                                     
                                       <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="no">ID NUmber</label>
                                                        <input class="form-control" id="no" type="number" name="no" value="<% out.print(no);%>" required/>
                                                    </div>
                                                </div>
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="phno">Phone Number</label>
                                                        <input class="form-control" id="phno" type="number" name="phno" value="<% out.print(phno);%>" required/>
                                                    </div>
                                                </div>
                                     
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="email">Email</label>
                                                        <input class="form-control" id="email" type="email" name="email" value="<% out.print(email);%>" required/>
                                                    </div>
                                                </div>
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="gender">Gender</label>
                                                         <select class="form-control" name="gender" required>
                                                            <option disabled="true" selected="true" value="<% out.print(gender);%>" Select Gender</option>
                                                            <option>Male</option>
                                                            <option>Female</option>
                                                            <option>Others</option>
                                                         </select>
                                                    </div>
                                                </div>
                                     
                                                        
                                         <div class="card mb-4">
                                <div class="card-header">
                                <i class="fas fa-table mr-1"></i>
                                Available Rooms
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-bordered" id="room" width="100%" cellspacing="0">
                                      
                                   
                                        <thead>
                                            <tr>
                                                <th>Room Number</th>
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
  
              ResultSet res=stat.executeQuery("SELECT * FROM `room` WHERE `avl`='Available' OR `rno`='"+ronum+"'");
while(res.next()) {
    rno = res.getString("rno");
    price = res.getString("price");
    btype = res.getString("btype");

    boolean checked = rno.equals(ronum); // compare with current customer's room

    out.print("<tr><td>" + rno + "</td><td>" + price + "</td><td>" + btype + 
        "<td><input type='radio' name='ronum' value='" + rno + "' data-price='" + price + "' data-btype='" + btype + "'" +
        (checked ? " checked" : "") +
        " onclick='setRoomDetails(this)'></td></tr>");
        
             }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                %>
                
                                    </table>
                <!-- Fallback in case user does not re-select -->
<input type="hidden" name="ronum" value="<%= ronum %>" />

                                </div>
              </div>
         </div>               
                   <input type="hidden" id="roomPrice" name="price" value="0" />

                     <input type="hidden" id="btype" name="btype" value="">
                                    
                                                       

                                      <div class="col-md-3">
                                      <div class="form-group">
                                     <label class="small mb-1" for="nod">Number Of Days</label>   
                                    
                                   
                                  <input type="number" id="nod" name="nod" required oninput="calculateTotal()">
                                  <input type="hidden" id="nod" name="nod" value="<% out.print(nod);%>">


                                     
                                      </div>
                                      </div>
                
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="tprice">Total Price</label>
                                                         <input type="text" id="tprice" name="tprice" value="<% out.print(tprice);%>" readonly>
                                                    </div>
                                     </div>
                
                
                                   <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="dpst">Deposit</label>
                                                        <input type="number" name="dpst" min="0" step="0.01" value="<% out.print(dpst);%>" required>
                                                    </div>
                                   </div>
    <br><br>
             <!-- Hidden ronum field (in case user doesn't reselect a room) -->
<input type="hidden" name="ronum" value="<%= ronum %>" />
                                    
    <div class="col-md-3">
                                                    <div class="form-group">
                                            <div class="form-group mt-4 mb-0"><input type="submit" value="ADD" name="add" class="btn btn-primary btn-block"></div>
                                                    </div>
                                     </div>
  </form>
 </div>
                </main>


  <%@include file="footer.jsp" %>
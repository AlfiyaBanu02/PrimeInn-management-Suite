<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="rheader.jsp" %>

<div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">

  <h2>New Customer Form</h2>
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



  <form method="POST" action="custdb" >
                                
                                
                                 <div class="form-row">
                                     
                                     <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="name">Name</label>
                                                        <input class="form-control" id="name" type="text" name="name" placeholder="Enter Name" required/>
                                                    </div>
                                                </div>
    
                                          
                                     
                                       <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="cid">ID Type</label>
                                                         <select class="form-control" name="cid" required>
                                                            <option disabled="true" selected="true" value="">Select Type</option>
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
                                                        <input class="form-control" id="no" type="number" name="no" placeholder="Enter Number" required/>
                                                    </div>
                                                </div>
                                     
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="phno">Phone Number</label>
                                                        <input class="form-control" id="phno" type="number" name="phno" placeholder="Enter Number" required/>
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
                                                        <label class="small mb-1" for="gender">Gender</label>
                                                         <select class="form-control" name="gender" required>
                                                            <option disabled="true" selected="true" value="">Select Gender</option>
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
  
               ResultSet res=stat.executeQuery("SELECT * FROM `room` where `avl`='Available'");
               while(res.next())
              {
                  
                rno=res.getString("rno");
                String avl=res.getString("avl");
                String clnsts=res.getString("clnsts");
                String price=res.getString("price");
                String btype=res.getString("btype");
              
                
              out.print("<tr><td>"+rno+"</td><td>"+price+"</td><td>"+btype+
    "<td> <input type='radio' name='ronum' value='"+rno+"' data-price='"+price+"' data-btype='"+btype+"' onclick='setRoomDetails(this)'></td></tr>");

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
                    <input type="hidden" id="roomPrice" name="price" value="0">
<input type="hidden" id="btype" name="btype" value="">
                                    
                                                       

                                      <div class="col-md-3">
                                      <div class="form-group">
                                     <label class="small mb-1" for="nod">Number Of Days</label>   
                                    
                                   
                                  <input type="number" id="nod" name="nod" required oninput="calculateTotal()">
                                  <input type="hidden" id="roomPrice" name="roomPrice" value="0">


                                     
                                      </div>
                                      </div>
                
                                      <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="tprice">Total Price</label>
                                                         <input type="text" id="tprice" name="tprice" readonly>
                                                    </div>
                                     </div>
                
                
                                   <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="dpst">Deposit</label>
                                                        <input type="number" name="dpst" min="0" step="0.01" required>
                                                    </div>
                                   </div>

 <div class="form-row mt-4">
    <div class="col-md-12 text-center">
        <button type="submit" name="add" class="btn btn-success btn-lg px-5">
            <i class="fas fa-user-plus"></i> Add Customer
        </button>
    </div>
</div>
</form>

 </div>
                </main>
                
    

<%@include file="footer.jsp" %>

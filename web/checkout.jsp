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
               
                String ronum=null;
              
                 String dpst=null;
                
                  String tprice=null;
                  String ctime=null;
                  int balance=0;
               
                
               try{
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=new dbconfig().getConnection();
               Statement stat=con.createStatement();
               
  
               ResultSet res=stat.executeQuery("SELECT * FROM `cin` WHERE `ronum`='"+num+"'");
               while(res.next())
              {
                
                 
                 ronum=res.getString("ronum");
                 
                  dpst=res.getString("dpst");
                  tprice=res.getString("tprice");
                   
              }
      
                    }  
                catch(Exception e){
                    out.print(e);
                    
                }
                
                
                
                %>
                
                <h1 class="mt-4">Checkout</h1>
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item active">Checkout Here</li>
                        </ol>
                        <div class="align-items-center">
                            

                           <form method="POST" action="cotimedb?num=<% out.print(num); %>">

                                
                                        <div class="form-row">
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="ronum">Room Number</label>
                                                        <input class="form-control" id="ronum" type="text" name="ronum" value="<% out.print(ronum); %>" placeholder="Enter Room Number" readonly/>
                                                    </div>
                                                </div
                                                
                                               
                                            
                                                    
                                                    <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="tprice">Total Price</label>
                                                        <input class="form-control" id="tprice" type="text" name="tprice" value="<% out.print(tprice); %>" placeholder="Enter Price" readonly/>
                                                    </div>
                                               
                                                    
                                                    
                                                    
                                                    <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="dpst">Deposit</label>
                                                        <input class="form-control" id="dpst" type="text" name="dpst" value="<% out.print(dpst); %>" placeholder="Enter Deposit" readonly/>
                                                    </div>
                                                </div>
                                                       
                                                        
                                                <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="blnc">Pending Amount</label>
                                                       <input class="form-control" id="blnc" type="text" name="blnc" readonly/>
                                                    </div>
                                                </div>
                                                    
                                                    <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="ehour">Extra</label>
                                                        <input class="form-control" id="ehour" type="text" name="ehour"  placeholder="Enter hours" required/>
                                                       
                                                    </div>
                                                </div>
                                                    
                                                    <div class="col-md-3">
                                                    <div class="form-group">
                                                        <label class="small mb-1" for="tblnc">Total Balance</label>
                                                       <input class="form-control" id="tblnc" type="text" name="tblnc" />
                                                    </div>
                                                </div>
                                                    
                                                    </div>
                                                    
                                            
                                               <div class="col-md-3">
                                                    <div class="form-group">
                                            <div class="form-group mt-4 mb-0"><button type="submit" name="add" class="btn btn-success btn-lg btn-block">
    <i class="fas fa-sign-out-alt"></i> Checkout
</button>
</div>
                                                    </div>
                                     </div>
                                            </div>
                                
                       
                                        </form>
                        </div>  
  </div>
                                                    
                                                   

                </main>
<%@include file="footer.jsp" %>

<script>
function calculateBalance() {
    const tprice = parseFloat(document.getElementById("tprice").value) || 0;
    const dpst = parseFloat(document.getElementById("dpst").value) || 0;
    const ehour = parseFloat(document.getElementById("ehour").value) || 0;

    const ratePerHour = tprice * 0.10; // Extra hour charge = 10% of total price
    const pending = tprice - dpst;
    const extra = ehour * ratePerHour;
    const total = pending + extra;

    document.getElementById("blnc").value = pending.toFixed(2);
    document.getElementById("tblnc").value = total.toFixed(2);
}

window.onload = function () {
    calculateBalance();

    const ehourInput = document.getElementById("ehour");
    if (ehourInput) {
        ehourInput.addEventListener("input", calculateBalance);
    }
};
</script>


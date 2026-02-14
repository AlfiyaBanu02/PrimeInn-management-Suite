<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.dbconfig"%>
<%@page import="java.sql.Connection"%>
<%@include file="aheader.jsp" %>

    <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid">
    
    <div class="container">
        <h1>Add Driver</h1>
        <form action="drdb" method="post">
            <div class="form-group">
                <label for="name">Enter Name</label>
                <input type="text" id="name" name="name" required>
            </div>


            <div class="form-group">
                <label for="phno">Phone Number</label>
                <input type="tel" id="phno" name="phno" pattern="[0-9]{10}" required>
            </div>

           
            <div class="form-group">
                <label for="age">Age</label>
                <input type="text" id="age" name="age" required>
            </div>
            
            
            <div class="form-group">
                <label for="gender">Gender</label>
               <select name="gender" required>
            <option value="Male">Male</option>
            <option value="Feamle">Female</option>
            <option value="Others">Others</option>
             </select>
            </div>
            
             <div class="form-group">
                <label for="cmodel">Car Model</label>
                <input type="text" id="cmodel" name="cmodel" required>
            </div>
            
            <button type="submit">Submit</button>
             </form>
        
    </div>
                        
                    </div>
                </main>
             
     <%@include file="footer.jsp" %>
 

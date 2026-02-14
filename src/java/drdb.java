/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import database.dbconfig;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author india
 */
public class drdb extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
         
          HttpSession hs=request.getSession();
     String aname=null;
     String pass=null;
     try
     {
         aname=hs.getAttribute("aname").toString();
        pass=hs.getAttribute("apass").toString();
         if(aname==null || pass==null ||aname=="" || pass=="")
         {
             out.println("<meta http-equiv = \"refresh\" content = \"0;alogout\" />");
         }
     }
     catch(Exception e)
     {
         out.println("<meta http-equiv = \"refresh\" content = \"0;alogout\" />");
     }
        
        
        String name=request.getParameter("name");
        String phno=request.getParameter("phno");
        String age=request.getParameter("age");
        String gender=request.getParameter("gender");
        String slry=request.getParameter("slry");
        String cmodel=request.getParameter("cmodel");
       
       
        try {
             Class.forName("com.mysql.jdbc.Driver");
            Connection con=new dbconfig().getConnection();
            Statement stat=con.createStatement();
            stat.executeUpdate("INSERT INTO `drvr`(`name`, `phno`, `age`, `gender`,`slry`, `cmodel`) VALUES ('"+name+"','"+phno+"','"+age+"','"+gender+"','"+slry+"','"+cmodel+"')");
            
            out.print("<script>alert('Added Successfully');</script>");
            out.print("<META http-equiv='refresh' content='0;driver.jsp'>");
        }
        catch(Exception e){
          out.print(e);
           
           // out.print("<script>alert('Something went wrong');</script>");
            out.print("<META http-equiv='refresh' content='10;driver.jsp'>");
        }
     
       
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}

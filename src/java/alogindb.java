/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import database.dbconfig;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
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
public class alogindb extends HttpServlet {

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
        
        String name=request.getParameter("name");
        String pass=request.getParameter("pass");
        
        try{
            Class.forName("com.mysql.jdbc.Driver");
       Connection con=new dbconfig().getConnection();
       Statement stat=con.createStatement();
       int flag=0;
       ResultSet res=stat.executeQuery("SELECT * FROM `mngr` WHERE `name`='"+name+"' AND `pass`='"+pass+"'");
      // out.print("SELECT * FROM `mngr` WHERE `name`='"+name+"' AND `pass`='"+pass+"'");
       while(res.next())
       {
          flag=1; 
       }
       if(flag==0)
       {
          out.print("<script>alert('login failed');</script>");
          out.print("<META http-equiv='refresh' content='0;index.html'>");
       }
       else
       {
             HttpSession hs=request.getSession();
             hs.setAttribute("mname", name);
             hs.setAttribute("mpass", pass);
           // out.print("<script>alert('login successfully');</script>");
            out.print("<META http-equiv='refresh' content='0;addemp.jsp'>");
       }
        }
        catch(Exception e)
        {
            out.print(e);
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

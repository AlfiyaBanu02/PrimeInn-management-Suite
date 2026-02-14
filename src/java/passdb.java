/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import database.dbconfig;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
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
public class passdb extends HttpServlet {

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

        HttpSession session = request.getSession(false);
        String sessionName = null;
        String sessionPass = null;

        try {
            sessionName = session.getAttribute("mname").toString();
            sessionPass = session.getAttribute("mpass").toString();

            if (sessionName == null || sessionPass == null || 
                sessionName.isEmpty() || sessionPass.isEmpty()) {
                response.sendRedirect("mlogout");
                return;
            }
        } catch (Exception e) {
            response.sendRedirect("mlogout");
            return;
        }

        // Get form inputs
        String opass = request.getParameter("opass");
        String newPass = request.getParameter("pass");
        String confirmPass = request.getParameter("cpass");

        try {
            // Validate fields
            if (opass == null || newPass == null || confirmPass == null ||
                opass.trim().isEmpty() || newPass.trim().isEmpty() || confirmPass.trim().isEmpty()) {
                out.print("<script>alert('All fields are required');</script>");
                out.print("<meta http-equiv='refresh' content='0;URL=pass.jsp'>");
                return;
            }

            if (!newPass.equals(confirmPass)) {
                out.print("<script>alert('New password and confirm password do not match');</script>");
                out.print("<meta http-equiv='refresh' content='0;URL=pass.jsp'>");
                return;
            }

            // Check old password in DB
            Connection con = new dbconfig().getConnection();
            PreparedStatement psCheck = con.prepareStatement("SELECT * FROM mngr WHERE name = ? AND pass = ?");
            psCheck.setString(1, sessionName);
            psCheck.setString(2, opass);
            ResultSet rs = psCheck.executeQuery();

            if (rs.next()) {
                // Update new password
                PreparedStatement psUpdate = con.prepareStatement("UPDATE mngr SET pass = ? WHERE name = ?");
                psUpdate.setString(1, newPass);
                psUpdate.setString(2, sessionName);
                int updateCount = psUpdate.executeUpdate();

                if (updateCount > 0) {
                    out.print("<script>alert('Password changed successfully');</script>");
                } else {
                    out.print("<script>alert('Failed to update password');</script>");
                }
            } else {
                out.print("<script>alert('Incorrect old password');</script>");
            }

            out.print("<meta http-equiv='refresh' content='0;URL=pass.jsp'>");

        } catch (Exception e) {
            out.print("<script>alert('Error: " + e.getMessage() + "');</script>");
            out.print("<meta http-equiv='refresh' content='0;URL=pass.jsp'>");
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

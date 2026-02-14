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
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.Date;
import java.text.SimpleDateFormat;

/**
 *
 * @author india
 */
public class custdb extends HttpServlet {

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
 

        HttpSession hs = request.getSession();
        String rname = null, pass = null;

        try {
            rname = hs.getAttribute("rname").toString();
            pass = hs.getAttribute("rpass").toString();
            if (rname == null || pass == null || rname.equals("") || pass.equals("")) {
                out.println("<meta http-equiv='refresh' content='0;rlogout' />");
                return;
            }
        } catch (Exception e) {
            out.println("<meta http-equiv='refresh' content='0;rlogout' />");
            return;
        }

        // Get request parameters
        String cid = request.getParameter("cid");
        String name = request.getParameter("name");
        String no = request.getParameter("no");
        String phno = request.getParameter("phno");
        String email = request.getParameter("email");
        String gender = request.getParameter("gender");
        String ronum = request.getParameter("ronum");
        String price = request.getParameter("price");
        String btype = request.getParameter("btype");
        String nod = request.getParameter("nod");
        String tprice = request.getParameter("tprice");
        String dpst = request.getParameter("dpst");

        int balance = 0;

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = new dbconfig().getConnection();

            // Current date
           
Date date = new Date();
SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
String formatted = sdf.format(date);
            // Insert into cust table
            String query = "INSERT INTO cust(name, cid, no, phno, email, gender, ronum, price, btype, nod, tprice, ctime, dpst) " +
                           "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, name);
            pst.setString(2, cid);
            pst.setString(3, no);
            pst.setString(4, phno);
            pst.setString(5, email);
            pst.setString(6, gender);
            pst.setString(7, ronum);
            pst.setString(8, price);
            pst.setString(9, btype);
            pst.setInt(10, Integer.parseInt(nod));
            pst.setString(11, tprice);
            pst.setString(12, formatted);
            pst.setString(13, dpst);

            int result = pst.executeUpdate();

            if (result > 0) {
                // Insert into cin
                Statement stat = con.createStatement();
                stat.executeUpdate("INSERT INTO cin(cid, name, ronum, ctime, cotime, tprice, dpst, ehour, tblnc, amnt) " +
                                   "VALUES ('" + cid + "', '" + name + "', '" + ronum + "', '" + formatted + "', '0', '" + 
                                   tprice + "', '" + dpst + "', '0', '0', 'PENDING')");

                // Get the latest cin entry for this room
                Statement stat1 = con.createStatement();
                ResultSet res = stat1.executeQuery("SELECT tprice, dpst FROM cin WHERE ronum = '" + ronum + "' ORDER BY id DESC LIMIT 1");

                if (res.next()) {
                    String rawTprice = res.getString("tprice");
                    String rawDpst = res.getString("dpst");

                    try {
                        rawTprice = rawTprice.replaceAll("[^\\d.]", "");
                        rawDpst = rawDpst.replaceAll("[^\\d.]", "");

                        if (rawTprice.isEmpty() || rawDpst.isEmpty()) {
                            throw new Exception("Empty total price or deposit");
                        }

                        double tpriceDouble = Double.parseDouble(rawTprice);
                        double dpstDouble = Double.parseDouble(rawDpst);

                        balance = (int) Math.round(tpriceDouble - dpstDouble);

                        // Update balance
                        Statement stat2 = con.createStatement();
                        stat2.executeUpdate("UPDATE cin SET tblnc='" + balance + "' WHERE ronum='" + ronum + "'");
                    } catch (Exception e) {
                        e.printStackTrace();
                        out.print("<script>alert('Error calculating balance');</script>");
                        out.print("<meta http-equiv='refresh' content='0;customer.jsp'>");
                        return;
                    }
                }

                // Update room status
                Statement stat3 = con.createStatement();
                stat3.executeUpdate("UPDATE room SET avl='Occupied' WHERE rno='" + ronum + "'");

                out.print("<script>alert('Customer added successfully');</script>");
            } else {
                out.print("<script>alert('Insert failed');</script>");
            }

            out.print("<meta http-equiv='refresh' content='0;customer.jsp'>");

        } catch (Exception e) {
            out.print("<script>alert('Error: " + e.getMessage() + "');</script>");
            out.print("<meta http-equiv='refresh' content='0;customer.jsp'>");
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

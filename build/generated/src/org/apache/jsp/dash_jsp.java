package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class dash_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  static {
    _jspx_dependants = new java.util.ArrayList<String>(1);
    _jspx_dependants.add("/rheader.jsp");
  }

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write(' ');
      out.write('\n');
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("    <head>\n");
      out.write("        <meta charset=\"utf-8\" />\n");
      out.write("        <meta http-equiv=\"X-UA-Compatible\" content=\"IE=edge\" />\n");
      out.write("        <meta name=\"viewport\" content=\"width=device-width, initial-scale=1, shrink-to-fit=no\" />\n");
      out.write("        <meta name=\"description\" content=\"\" />\n");
      out.write("        <meta name=\"author\" content=\"\" />\n");
      out.write("        <title>Student Admission</title>\n");
      out.write("        <link href=\"css/styles.css\" rel=\"stylesheet\" />\n");
      out.write("        <link href=\"https://cdn.datatables.net/1.10.20/css/dataTables.bootstrap4.min.css\" rel=\"stylesheet\" crossorigin=\"anonymous\" />\n");
      out.write("        <script src=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/js/all.min.js\" crossorigin=\"anonymous\"></script>\n");
      out.write("    </head>\n");
      out.write("    <body class=\"sb-nav-fixed\">\n");
      out.write("        <nav class=\"sb-topnav navbar navbar-expand navbar-dark bg-dark\">\n");
      out.write("            <a class=\"navbar-brand\" href=\"index.html\">Start Bootstrap</a>\n");
      out.write("            <button class=\"btn btn-link btn-sm order-1 order-lg-0\" id=\"sidebarToggle\" href=\"#\"><i class=\"fas fa-bars\"></i></button>\n");
      out.write("            <!-- Navbar Search-->\n");
      out.write("            <form class=\"d-none d-md-inline-block form-inline ml-auto mr-0 mr-md-3 my-2 my-md-0\">\n");
      out.write("                <div class=\"input-group\">\n");
      out.write("                    <input class=\"form-control\" type=\"text\" placeholder=\"Search for...\" aria-label=\"Search\" aria-describedby=\"basic-addon2\" />\n");
      out.write("                    <div class=\"input-group-append\">\n");
      out.write("                        <button class=\"btn btn-primary\" type=\"button\"><i class=\"fas fa-search\"></i></button>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("            </form>\n");
      out.write("            <!-- Navbar-->\n");
      out.write("            <ul class=\"navbar-nav ml-auto ml-md-0\">\n");
      out.write("                <li class=\"nav-item dropdown\">\n");
      out.write("                    <a class=\"nav-link dropdown-toggle\" id=\"userDropdown\" href=\"#\" role=\"button\" data-toggle=\"dropdown\" aria-haspopup=\"true\" aria-expanded=\"false\"><i class=\"fas fa-user fa-fw\"></i></a>\n");
      out.write("                    <div class=\"dropdown-menu dropdown-menu-right\" aria-labelledby=\"userDropdown\">\n");
      out.write("                        <a class=\"dropdown-item\" href=\"#\">Settings</a>\n");
      out.write("                        <a class=\"dropdown-item\" href=\"#\">Activity Log</a>\n");
      out.write("                        <div class=\"dropdown-divider\"></div>\n");
      out.write("                        <a class=\"dropdown-item\" href=\"login.html\">Logout</a>\n");
      out.write("                    </div>\n");
      out.write("                </li>\n");
      out.write("            </ul>\n");
      out.write("        </nav>\n");
      out.write("        <div id=\"layoutSidenav\">\n");
      out.write("            <div id=\"layoutSidenav_nav\">\n");
      out.write("                <nav class=\"sb-sidenav accordion sb-sidenav-dark\" id=\"sidenavAccordion\">\n");
      out.write("                    <div class=\"sb-sidenav-menu\">\n");
      out.write("                        <div class=\"nav\">\n");
      out.write("                            <div class=\"sb-sidenav-menu-heading\">Receotionist</div>\n");
      out.write("                            <a class=\"nav-link\" href=\"customer.jsp\">\n");
      out.write("                                <div class=\"sb-nav-link-icon\"><i class=\"fas fa-tachometer-alt\"></i></div>\n");
      out.write("                                New Customer Form\n");
      out.write("                            </a>\n");
      out.write("                           \n");
      out.write("                             <a class=\"nav-link\" href=\"roomv.jsp\">\n");
      out.write("                                <div class=\"sb-nav-link-icon\"><i class=\"fas fa-tachometer-alt\"></i></div>\n");
      out.write("                                Rooms\n");
      out.write("                            </a>\n");
      out.write("                            \n");
      out.write("                             <a class=\"nav-link\" href=\"checko.jsp\">\n");
      out.write("                                <div class=\"sb-nav-link-icon\"><i class=\"fas fa-tachometer-alt\"></i></div>\n");
      out.write("                                Checkout\n");
      out.write("                            </a>\n");
      out.write("                           \n");
      out.write("                             <a class=\"nav-link\" href=\"cln.jsp\">\n");
      out.write("                                <div class=\"sb-nav-link-icon\"><i class=\"fas fa-tachometer-alt\"></i></div>\n");
      out.write("                                Update Cleaning Status\n");
      out.write("                            </a>\n");
      out.write("                            \n");
      out.write("                            \n");
      out.write("                            <a class=\"nav-link\" href=\"update.jsp\">\n");
      out.write("                                <div class=\"sb-nav-link-icon\"><i class=\"fas fa-chart-area\"></i></div>\n");
      out.write("                               Change Room\n");
      out.write("                            </a>\n");
      out.write("                            <a class=\"nav-link\" href=\"pick.jsp\">\n");
      out.write("                                <div class=\"sb-nav-link-icon\"><i class=\"fas fa-table\"></i></div>\n");
      out.write("                               PickUp Service\n");
      out.write("                            </a>\n");
      out.write("                            <a class=\"nav-link\" href=\"index.html\">\n");
      out.write("                                <div class=\"sb-nav-link-icon\"><i class=\"fas fa-table\"></i></div>\n");
      out.write("                               Logout\n");
      out.write("                            </a>\n");
      out.write("                        </div>\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"sb-sidenav-footer\">\n");
      out.write("                        <div class=\"small\">Logged in as:</div>\n");
      out.write("                        Start Bootstrap\n");
      out.write("                    </div>\n");
      out.write("                </nav>\n");
      out.write("            </div>\n");
      out.write("            \n");
      out.write("            \n");
      out.write("             </body>\n");
      out.write("</html>");
      out.write("\n");
      out.write("<div id=\"layoutSidenav_content\">\n");
      out.write("                <main>\n");
      out.write("                    <div class=\"container-fluid\">\n");
      out.write("                        <h1 class=\"mt-4\">Circular</h1>\n");
      out.write("                        <ol class=\"breadcrumb mb-4\">\n");
      out.write("                            <li class=\"breadcrumb-item active\">To add a new circular, please fill in the details below.</li>\n");
      out.write("                        </ol>\n");
      out.write("                        <div class=\"align-items-center\">\n");
      out.write("                            \n");
      out.write("\n");
      out.write("                            <form method=\"POST\" action=\"addcircular\" enctype=\"multipart/form-data\">\n");
      out.write("                                \n");
      out.write("                                        <div class=\"form-row\">\n");
      out.write("                                                <div class=\"col-md-3\">\n");
      out.write("                                                    <div class=\"form-group\">\n");
      out.write("                                                        <label class=\"small mb-1\" for=\"inputPassword\">Description</label>\n");
      out.write("                                                        <input class=\"form-control\" id=\"inputPassword\" type=\"text\" name=\"des\" placeholder=\"Enter Description/Name\" required/>\n");
      out.write("                                                    </div>\n");
      out.write("                                                </div>\n");
      out.write("                                                <div class=\"col-md-3\">\n");
      out.write("                                                    <div class=\"form-group\">\n");
      out.write("                                                        <label class=\"small mb-1\" for=\"inputPassword\">Addressing</label>\n");
      out.write("                                                         <select class=\"form-control\" name=\"type\" required>\n");
      out.write("                                                            <option disabled=\"true\" selected=\"true\" value=\"\">Select Addressing</option>\n");
      out.write("                                                            <option>All</option>\n");
      out.write("                                                            <option>Faculties</option>\n");
      out.write("                                                            <option>Students</option>\n");
      out.write("                                                         </select>\n");
      out.write("                                                    </div>\n");
      out.write("                                                </div>\n");
      out.write("                                            <div class=\"col-md-3\">\n");
      out.write("                                                    <div class=\"form-group\">\n");
      out.write("                                                        <label class=\"small mb-1\" for=\"inputPassword\">Select File</label>\n");
      out.write("                                                        <input class=\"form-control\" id=\"inputPassword\" type=\"file\" name=\"link\" placeholder=\"Select File\"/>\n");
      out.write("                                                    </div>\n");
      out.write("                                                </div>\n");
      out.write("                                               <div class=\"col-md-3\">\n");
      out.write("                                                    <div class=\"form-group\">\n");
      out.write("                                            <div class=\"form-group mt-4 mb-0\"><input type=\"submit\" value=\"ADD\" name=\"add\" class=\"btn btn-primary btn-block\"></div>\n");
      out.write("                                                    </div>\n");
      out.write("                                     </div>\n");
      out.write("                                            </div>\n");
      out.write("                                \n");
      out.write("                       \n");
      out.write("                                        </form>\n");
      out.write("                        </div>  \n");
      out.write("                        <ol class=\"breadcrumb mb-4\">\n");
      out.write("                            <li class=\"breadcrumb-item active\">View Circulars</li>\n");
      out.write("                        </ol><div class=\"table-responsive\">\n");
      out.write("    <table class=\"table table-bordered\" id=\"dataTable\" width=\"100%\" cellspacing=\"0\">\n");
      out.write("        <thead>\n");
      out.write("            <tr>\n");
      out.write("                <th>Slno</th>\n");
      out.write("                <th>Description</th>\n");
      out.write("                <th>Addressed To</th>\n");
      out.write("                <th>Link</th>\n");
      out.write("                <th></th>\n");
      out.write("            </tr>\n");
      out.write("        </thead>\n");
      out.write("        <tfoot>\n");
      out.write("            <tr>\n");
      out.write("                <th>Slno</th>\n");
      out.write("                <th>Description</th>\n");
      out.write("                <th>Addressed To</th>\n");
      out.write("                <th>Link</th>\n");
      out.write("                <th></th>\n");
      out.write("            </tr>\n");
      out.write("        </tfoot>\n");
      out.write("        <tbody>\n");
      out.write("          \n");
      out.write("        </tbody>\n");
      out.write("    </table>\n");
      out.write("</div>\n");
      out.write("                     \n");
      out.write("                    </div>\n");
      out.write("                </main>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}

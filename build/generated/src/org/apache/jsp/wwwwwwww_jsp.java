package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class wwwwwwww_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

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
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write(" \n");
      out.write("\n");
      out.write("<!DOCTYPE html PUBLIC \"-//W3C//DTD XHTML 1.0 Strict//EN\" \"http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd\">\n");
      out.write("<html xmlns=\"http://www.w3.org/1999/xhtml\">\n");
      out.write("  <head>\n");
      out.write("    <meta http-equiv=\"content-type\" content=\"text/html; charset=utf-8\"/>\n");
      out.write("    <title>\n");
      out.write("      Google Visualization API Sample\n");
      out.write("    </title>\n");
      out.write("    <script type=\"text/javascript\" src=\"//www.google.com/jsapi\"></script>\n");
      out.write("    <script type=\"text/javascript\">\n");
      out.write("      google.load('visualization', '1', {packages: ['corechart']});\n");
      out.write("    </script>\n");
      out.write("    <script type=\"text/javascript\">\n");
      out.write("      function drawVisualization() {\n");
      out.write("        // Create and populate the data table.\n");
      out.write("        var data = google.visualization.arrayToDataTable([\n");
      out.write("          ['x', 'Cats', 'Blanket 1'],\n");
      out.write("          ['A',   6,       8],\n");
      out.write("          ['B',   2,       2],\n");
      out.write("          ['C',   4,       1],\n");
      out.write("          ['D',   8,       0.5],\n");
      out.write("          ['E',   7,       1],\n");
      out.write("          ['F',   7,       0.5],\n");
      out.write("          ['G',   8,       1],\n");
      out.write("          ['H',   4,       0.5],\n");
      out.write("          ['I',   2,       1],\n");
      out.write("          ['J',   0,     0],\n");
      out.write("          ['K',   0,       0],\n");
      out.write("          ['L',   0,     50],\n");
      out.write("          ['M',   0,       0],\n");
      out.write("          ['N',   40,       0]\n");
      out.write("        ]);\n");
      out.write("      \n");
      out.write("        // Create and draw the visualization.\n");
      out.write("        new google.visualization.LineChart(document.getElementById('visualization')).\n");
      out.write("            draw(data, {curveType: \"function\",\n");
      out.write("                        width: 500, height: 400,\n");
      out.write("                        vAxis: {maxValue: 10}}\n");
      out.write("                );\n");
      out.write("      }\n");
      out.write("      \n");
      out.write("\n");
      out.write("      google.setOnLoadCallback(drawVisualization);\n");
      out.write("    </script>\n");
      out.write("  </head>\n");
      out.write("  <body style=\"font-family: Arial;border: 0 none;\">\n");
      out.write("    <div id=\"visualization\" style=\"width: 500px; height: 400px;\"></div>\n");
      out.write("  </body>\n");
      out.write("</html>\n");
      out.write("​");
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

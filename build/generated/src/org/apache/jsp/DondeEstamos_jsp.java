package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import javax.swing.JDialog;
import javax.swing.JOptionPane;

public final class DondeEstamos_jsp extends org.apache.jasper.runtime.HttpJspBase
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

      out.write(" \n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write(" \n");
      out.write(" \n");
      out.write("\n");
      out.write("<html>\n");
      out.write("    <head>  \n");
      out.write("         <title>Encuentrenos</title>\n");
      out.write("                 <!--  Index    -->\n");
      out.write("\t\t<script src=\"js/config.js\"></script>\n");
      out.write("\t\t<script src=\"js/skel.min.js\"></script> \n");
      out.write("                 <link rel=\"stylesheet\" href=\"css/style.css\" />\n");
      out.write("\t\t <link rel=\"stylesheet\" href=\"css/style-desktop.css\" />\n");
      out.write("        \n");
      out.write("        \n");
      out.write("        <!--  Google Maps libraries    -->  \n");
      out.write("  <script type='text/javascript' src='http://ajax.googleapis.com/ajax/libs/jquery/1.4/jquery.min.js'></script> \n");
      out.write("  <script type='text/javascript' src='http://maps.google.com/maps/api/js?sensor=true'></script>\n");
      out.write(" \n");
      out.write("  <!-- google maps CSS     --> \n");
      out.write("  \t<link rel='stylesheet' type='text/css' href='css/styleGoogleMaps.css' />\n");
      out.write("  \n");
      out.write("    <script type='text/javascript'>\n");
      out.write("  \n");
      out.write("    $(function() {\n");
      out.write("    \n");
      out.write("      var bogota = new google.maps.LatLng(41.924832, -87.697456),\n");
      out.write("          pointToMoveTo, \n");
      out.write("          first = true,\n");
      out.write("          curMarker = new google.maps.Marker({}),\n");
      out.write("          $el;\n");
      out.write("      \n");
      out.write("      var myOptions = {\n");
      out.write("          zoom: 10,\n");
      out.write("          center: bogota,\n");
      out.write("          mapTypeId: google.maps.MapTypeId.ROADMAP\n");
      out.write("        };\n");
      out.write("      \n");
      out.write("      var map = new google.maps.Map($(\"#map_canvas\")[0], myOptions);\n");
      out.write("    \n");
      out.write("      $(\"#locations li\").mouseenter(function() {\n");
      out.write("      \n");
      out.write("        $el = $(this);\n");
      out.write("                \n");
      out.write("        if (!$el.hasClass(\"hover\")) {\n");
      out.write("        \n");
      out.write("          $(\"#locations li\").removeClass(\"hover\");\n");
      out.write("          $el.addClass(\"hover\");\n");
      out.write("        \n");
      out.write("          if (!first) { \n");
      out.write("            \n");
      out.write("            // Clear current marker\n");
      out.write("            curMarker.setMap(); \n");
      out.write("            \n");
      out.write("            // Set zoom back to Chicago level\n");
      out.write("            // map.setZoom(10);\n");
      out.write("          }\n");
      out.write("          \n");
      out.write("          // Move (pan) map to new location\n");
      out.write("          pointToMoveTo = new google.maps.LatLng($el.attr(\"data-geo-lat\"), $el.attr(\"data-geo-long\"));\n");
      out.write("          map.panTo(pointToMoveTo);\n");
      out.write("          \n");
      out.write("          // Add new marker\n");
      out.write("          curMarker = new google.maps.Marker({\n");
      out.write("              position: pointToMoveTo,\n");
      out.write("              map: map,\n");
      out.write("              icon: \"images/marker.png\"\n");
      out.write("          });\n");
      out.write("          \n");
      out.write("          // On click, zoom map\n");
      out.write("          google.maps.event.addListener(curMarker, 'click', function() {\n");
      out.write("             map.setZoom(14);\n");
      out.write("          });\n");
      out.write("          \n");
      out.write("          // Fill more info area\n");
      out.write("          $(\"#more-info\")\n");
      out.write("            .find(\"h2\")\n");
      out.write("              .html($el.find(\"h3\").html())\n");
      out.write("              .end()\n");
      out.write("            .find(\"p\")\n");
      out.write("              .html($el.find(\".longdesc\").html());\n");
      out.write("          \n");
      out.write("          // No longer the first time through (re: marker clearing)        \n");
      out.write("          first = false; \n");
      out.write("        }\n");
      out.write("        \n");
      out.write("      });\n");
      out.write("      \n");
      out.write("      $(\"#locations li:first\").trigger(\"mouseenter\");\n");
      out.write("      \n");
      out.write("    });\n");
      out.write("\n");
      out.write("  </script>\n");
      out.write("\n");
      out.write("        \n");
      out.write("        \n");
      out.write("        \n");
      out.write("    </head>\n");
      out.write("<body background=\"images/banner.jpg\">     \n");
      out.write("    \n");
      out.write("   \n");
      out.write("    <!-- Header Wrapper --> \n");
      out.write("                \n");
      out.write("          \n");
      out.write("          \n");
      out.write("          \n");
      out.write("            <div class=\"container\"> \n");
      out.write("                <div class=\"row\">\n");
      out.write("\t\t\t <div class=\"12u\">\n");
      out.write("                             <!-- Header -->\n");
      out.write("\t\t\t\t    <div id=\"header\">\n");
      out.write("                                        \n");
      out.write("                                        <!-- Nav -->\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<nav id=\"nav\">\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t<ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li class=\"current_page_item\"><a href=\"newjsp.jsp\">Inicio</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t<span>Productos</span>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t<ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"#\">Cortes Principales</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"#\">Carnes Frias</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"#\">Cortes Institucionanles</a></li> \n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t</li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"DondeEstamos.jsp\">Donde Estamos</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t     <span>Recetas</span>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t <ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t         <li><a href=\"#\">Faciles y Economicas</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"#\" id=\"tip\">Tipicas</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"#\">Receta Del Mes</a></li> \n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t</li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"no-sidebar.html\">Contactenos</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t</nav> <br/><br/><br/>\n");
      out.write("\t\t\t\t\t\t\t\t\t<!-- /Nav -->\n");
      out.write("                                        \n");
      out.write("                                        \n");
      out.write("        <div id=\"page-wrap\">\n");
      out.write("                                         \n");
      out.write("<div id=\"page-wrap\">\n");
      out.write("\t\n");
      out.write("\t   <h1>Seleccione El Punto De Venta</h1>\n");
      out.write("\t   \n");
      out.write("\t   <ul id=\"locations\">\n");
      out.write("\t   \n");
      out.write("        <li data-geo-lat=\"4.597726\" data-geo-long=\"-74.153\">\n");
      out.write("          <h3>Makro Villa del Rio</h3>\n");
      out.write("          <p>Carrera 63 # 57G-47</p>\n");
      out.write("          \n");
      out.write("        </li>\n");
      out.write("        \n");
      out.write("        <li data-geo-lat=\"4.700985\" data-geo-long=\"-74.044788\">\n");
      out.write("          <h3>Fama Mauricio Tellez</h3>\n");
      out.write("          <p>Calle 122 # 15A-1 a 15A-99</p>\n");
      out.write("          \n");
      out.write("        </li>\n");
      out.write("        \n");
      out.write("        <li data-geo-lat=\"4.69751\" data-geo-long=\"-74.0877\">\n");
      out.write("             <h3>Makro boyaca</h3>\n");
      out.write("          <p>Carrera 72 # 83-13</p>\n");
      out.write("           \n");
      out.write("        </li>\n");
      out.write("        \n");
      out.write("        <li data-geo-lat=\"4.721231\" data-geo-long=\"-74.034535\">\n");
      out.write("          <h3>Carulla Calle 140</h3> \n");
      out.write("         <p> </p>\n");
      out.write("           \n");
      out.write("        </li>\n");
      out.write("        \n");
      out.write("     </ul>\n");
      out.write("\n");
      out.write("     <div id=\"map_canvas\"></div>\n");
      out.write("      \n");
      out.write("\t\t\t\n");
      out.write("\t</div>\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("  \n");
      out.write("                        </div> \n");
      out.write("\t           </div>                                                                         \n");
      out.write("\t       </div> \n");
      out.write("                    \n");
      out.write("                    \n");
      out.write("                    \n");
      out.write("\t    </div>  \n");
      out.write("        </div><!-- END CONTAINER -->\n");
      out.write("    </body>\n");
      out.write("</html>\n");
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

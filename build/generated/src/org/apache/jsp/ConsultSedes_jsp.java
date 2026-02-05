package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.ResultSet;
import javax.swing.JDialog;
import javax.swing.JOptionPane;

public final class ConsultSedes_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("\n");
      out.write("\n");
 
    ResultSet rs=null;
     String usuario = "";
    //Session Validation
    
    //Saves the session value into the string variable
 
                    //Gets the current session
                    HttpSession sesionOk = request.getSession();
             
             try
            {
                    
      if (sesionOk.getAttribute("usuario") == null)
     {
                //  If the Session variable equals to null the user is redirected to the index so he can logIn 
         
         
                //Shows a message with HTML customisable properties
                 String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                         + "Debes Iniciar Sesion</div></html>";
                 JOptionPane optionpane = new JOptionPane();
                 optionpane.setMessage(msg);
                 optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                 JDialog dialog = optionpane.createDialog(null, "Error");
                 dialog.setVisible(true);
                 
                 //redirects the user to the login page
                 response.sendRedirect(response.encodeRedirectURL("newjsp.jsp"));
 
      } else 
     {
         //saves the current loged user in a string variable
        usuario = (String)sesionOk.getAttribute("usuario");
        
        
                                    try {

                                             ConsultTables.Consult objConsult = new ConsultTables.Consult();
                                           rs= objConsult.SelectALLfrom("usuario","S_I_LaFazenda");
                                           rs.next();

                                        out.println("<table border=1>");

                                        out.println("<tr><th>nombre</th><th>perfil</th><th>estado</th></tr>");

                                                        while (rs.next()) {

                                                        out.println("<tr>");

                                                        out.println("<td>");    

                                                        out.println(rs.getString("nombre_usuario"));

                                                        out.println("</td><td>");

                                                        out.println(rs.getString("password_usuario"));

                                                        out.println("</td><td>");

                                                        out.println(rs.getString("estado"));
                                                        
                                                        
                                                        

                                                        out.println("</td>");

                                                        out.println("</tr>");

                                                        }

                                                        out.println("</table>");

                                                        rs.close(); 





                                        } catch (Exception e) {

                                            String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>" + e + "</div></html>";
                                            JOptionPane optionpane = new JOptionPane();
                                            optionpane.setMessage(msg);
                                            optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                                            JDialog dialog = optionpane.createDialog(null, "Message");
                                            dialog.setVisible(true);

                                        }
        
        
         
     }
     
     
 
            
            }
            catch (Exception ss)
                    {
                    //Shows a message with HTML customisable properties
                        String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                + " "+ss+"</div></html>";
                        JOptionPane optionpane = new JOptionPane();
                        optionpane.setMessage(msg);
                        optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                        JDialog dialog = optionpane.createDialog(null, "Message");
                        dialog.setVisible(true);
                    }
            
       
    

      out.write("\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        \n");
      out.write("\t\t<title>La Fazenda</title>\n");
      out.write("\t\n");
      out.write("                <script type=\"text/javascript\" src=\"js/validanguage.js\"></script> \n");
      out.write("                \n");
      out.write("          <script src=\"js/jquery.min.js\"></script>\n");
      out.write("\t\t<script src=\"js/jquery.dropotron.js\"></script>\n");
      out.write("\t\t<script src=\"js/config.js\"></script>\n");
      out.write("\t\t<script src=\"js/skel.min.js\"></script>\n");
      out.write("\t\t<script src=\"js/skel-panels.min.js\"></script>\n");
      out.write("\t  \n");
      out.write("                 \n");
      out.write("        <noscript> \n");
      out.write("                    <style>\n");
      out.write("                        .Left\n");
      out.write("    {\n");
      out.write("    position:relative;    \n");
      out.write("    left:-330px;\n");
      out.write("    top:-80px;\n");
      out.write("    font-family: Nunito, arial, verdana;\n");
      out.write("    }\n");
      out.write("    \n");
      out.write("    \n");
      out.write("                .cn-images img{position: relative;display: block;border-bottom: 5px solid #d0ab47;} \n");
      out.write("                .cn-slideshow{height: auto;}\n");
      out.write("\t\t\t\t span.reference{\n");
      out.write("            position:fixed;\n");
      out.write("            left:5px;\n");
      out.write("            top:5px;\n");
      out.write("            font-size:10px;\n");
      out.write("            text-shadow:1px 1px 1px #fff;\n");
      out.write("        }\n");
      out.write("        span.reference a{\n");
      out.write("            color:#555;\n");
      out.write("            text-decoration:none;\n");
      out.write("\t\t\ttext-transform:uppercase;\n");
      out.write("        }\n");
      out.write("        span.reference a:hover{\n");
      out.write("            color:#000;\n");
      out.write("            \n");
      out.write("        }\n");
      out.write("        h1{\n");
      out.write("            color:#ccc;\n");
      out.write("            font-size:36px;\n");
      out.write("            text-shadow:1px 1px 1px #fff;\n");
      out.write("            padding:20px;\n");
      out.write("        }\n");
      out.write("\t\t\t\t \n");
      out.write("            </style>\n");
      out.write("\t\t\t<link rel=\"stylesheet\" href=\"css/style.css\" />\n");
      out.write("\t\t\t<link rel=\"stylesheet\" href=\"css/style-desktop.css\" />\n");
      out.write("\t\t</noscript>\n");
      out.write("    </head>\n");
      out.write("  <body class=\"homepage\">\n");
      out.write("\n");
      out.write("\t\t<!-- Header Wrapper -->\n");
      out.write("\t\t <div id=\"header-wrapper\" class=\"wrapper\">\n");
      out.write("\t\t\t\t<div class=\"container\">\n");
      out.write("\t\t\t\t\t<div class=\"row\">\n");
      out.write("\t\t\t\t\t\t<div class=\"12u\">\n");
      out.write("\t\t\t\t\t\t\n");
      out.write("\t\t\t\t\t\t\t<!-- Header -->\n");
      out.write("\t\t\t\t\t\t\t\t<div id=\"header\">\n");
      out.write("\t\t\t\t\t\t\t\t\t\n");
      out.write("\t\t\t\t\t\t\t\t\t<!-- **************************\n");
      out.write("\t\t\t\t\t\t\t\t\t \n");
      out.write("\t\t\t\t\t\t\t\t\t            Logo \n");
      out.write("\t\t\t\t\t\t\t\t\t\n");
      out.write("\t\t\t\t\t\t\t\t\t ***************************-->\n");
      out.write("                                                                        \n");
      out.write("                                                                        <!-- Nav -->\n");
      out.write("\t\t\t\t\t\t\t\t\t\t<nav id=\"nav\">\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t<ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li class=\"current_page_item\"><a href=\"indexAdmin.jsp\">Inicio</a></li>           \n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"GestionUsuario.jsp\">Gestionar Usuarios</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"GestionVentas.jsp\">Gestionar Ventas</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"Estadisticas.jsp\">Estadisticas</a></li> \n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"Contactenos.jsp\">Contactenos</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t</nav>\n");
      out.write("\t\t\t\t\t\t\t\t\t<!-- /Nav -->\n");
      out.write("                                                                           <input type=\"button\" id=\"btnsalir\" value=\"cerrar\" />\n");
      out.write("                                                                           \n");
      out.write("                                                                           <div id='myDiv'> </div>\n");
      out.write("                                                                         \n");
      out.write("                                                                 </div><!-- Header -->\n");
      out.write("                                                                    <form id=\"formElem\" name=\"formElem\" action=\"ServletConsults\" method=\"post\">\n");
      out.write("                                                                    <button id=\"BTNlogIn\" name=\"BTNlogIn\" type=\"submit\" >consultar</button>\n");
      out.write("                                                                    </form>\n");
      out.write("                                                                 \n");
      out.write("                                                              <br/><br/><br/><br/> \n");
      out.write("                                                                     \n");
      out.write("                  \n");
      out.write("                                                 </div> \n");
      out.write("                                        </div> \n");
      out.write("                                 </div> \n");
      out.write("                     </div>\n");
      out.write("                                                        \n");
      out.write("               <div style=\"float: right;\">\n");
      out.write("                <p class=\"submit\"> \n");
      out.write("                <header class=\"style1\">\n");
      out.write("\n");
      out.write("                    <!--\n");
      out.write("                    <li><a href=\"#\" id='btnsalir' class=\"button button-style3 button-big\">Cerrar Sesion</a></li> -->\n");
      out.write("\n");
      out.write("\n");
      out.write("\t\t </header>\n");
      out.write("                \n");
      out.write("                \n");
      out.write("               </p>\n");
      out.write("               </div> \n");
      out.write("                                                        \n");
      out.write("\t\t  \n");
      out.write("                  \n");
      out.write("             \n");
      out.write("              \n");
      out.write("    <body>\n");
      out.write("        \n");
      out.write("        \n");
      out.write("<script type='text/javascript'>     \n");
      out.write("$('#btnsalir').click(function()\n");
      out.write("{    \n");
      out.write(" ");

/* sesionOk.invalidate(); */ 
      out.write("\n");
      out.write(" window.location=\"newjsp.jsp\";\n");
      out.write("});\n");
      out.write("</script>  \n");
      out.write("                                \n");
      out.write("    </body>\n");
      out.write("</html>                                              \n");
      out.write("          \n");
      out.write("\n");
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

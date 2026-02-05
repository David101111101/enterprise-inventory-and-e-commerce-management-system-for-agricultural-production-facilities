package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import javax.swing.JDialog;
import javax.swing.JOptionPane;
import java.sql.ResultSet;

public final class indexClient_jsp extends org.apache.jasper.runtime.HttpJspBase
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
 
    
    String rows="";
    ResultSet rs=null;
     String usuario = "";
    //Session Validation
    
    //Saves the session value into the string variable
 GlobalVariables1.GlobalVariables objGlobal = new GlobalVariables1.GlobalVariables();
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
                 response.sendRedirect(response.encodeRedirectURL("newjsp.jsp"));
                 
                 
                 
 
      } else 
     {
         //saves the current loged user in a string variable
        usuario = (String)sesionOk.getAttribute("usuario");
         
       objGlobal.setUser(usuario);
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
      out.write("    \n");
      out.write("\n");
      out.write("<!DOCTYPE html PUBLIC \"-//W3C//DTD XHTML 1.0 Transitional//EN\" \"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd\">\n");
      out.write("<html>\n");
      out.write("\t<head>\n");
      out.write("            \n");
      out.write("            \n");
      out.write("\t\t<title>La Fazenda</title>\n");
      out.write("\t\n");
      out.write("                <script type=\"text/javascript\" src=\"js/validanguage.js\"></script> \n");
      out.write("                \n");
      out.write("               \n");
      out.write("                \n");
      out.write("                \n");
      out.write("\t\t <script src=\"js/jquery.min.js\"></script>\n");
      out.write("\t\t<script src=\"js/jquery.dropotron.js\"></script>\n");
      out.write("\t\t<script src=\"js/config.js\"></script>\n");
      out.write("\t\t<script src=\"js/skel.min.js\"></script>\n");
      out.write("\t\t<script src=\"js/skel-panels.min.js\"></script>\n");
      out.write("\t  \n");
      out.write("                 \n");
      out.write("                \n");
      out.write("                \n");
      out.write("                 \n");
      out.write("\t\t<noscript> \n");
      out.write("                    <style>\n");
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
      out.write("                 \n");
      out.write("                           \n");
      out.write("\t</head>\n");
      out.write("\t<body class=\"homepage\">\n");
      out.write(" \n");
      out.write("                \n");
      out.write("       <!-- Intro Wrapper -->\n");
      out.write("\t <div id=\"intro-wrapper\" class=\"wrapper wrapper-style1\">         \n");
      out.write("              \n");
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
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"GestionUsuario.jsp\">Consultar Sedes</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"GestionVentas.jsp\">Estado De Mi Pedido</a></li>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t<li><a href=\"Estadisticas.jsp\">Mis Pedidos</a></li> \n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t\t \n");
      out.write("\t\t\t\t\t\t\t\t\t\t\t</ul>\n");
      out.write("\t\t\t\t\t\t\t\t\t\t</nav>\n");
      out.write("\t\t\t\t\t\t\t\t\t<!-- /Nav --> \n");
      out.write("                <div class=\"container\">      <br/><br/><br/><br/>  <br/><br/><br/><br/>    \n");
      out.write("                                             \n");
      out.write("                    <center><h3> Sedes Disponibles: </h3></center>\n");
      out.write("                                             <br/><br/><br/>\n");
      out.write("                                             \n");
      out.write("                                             ");

                                                  try {

                                                         ConsultTables.Consult objConsult = new ConsultTables.Consult();
                                                       rs= objConsult.GlobalConsult(" select sede.nombre_sede, sede.direccion_sede,telefono_sede from sede where sede.cod_sede>5","S_I_LaFazenda");

                                                         rows="";
                                                        out.println("<TABLE Border=5 CELLSPACING=5><TR>"); 
                                                        out.println("<th>nombre</th><th>direccion</th><th>telefono123</th> </TR>");
                                                        while(rs.next()) 
                                                        { 
                                                                out.println("<TR>");
                                                                out.println("<TD>"+rs.getString("nombre_sede")+"</TD>"); 
                                                                out.println("<TD>"+rs.getString("direccion_sede")+"</TD>");
                                                                out.println("<TD>"+rs.getInt("telefono_sede")+"</TD>");      
                                                                out.println("<td><a href ='ShoppingCart.jsp?NombreSede1="+rs.getString("nombre_sede")+"'><img src ='images/add.png' width='30px'/></a>");																
                                                                out.println("</TR>");
                                                                
                                                        }; // fin while 
                                                        out.println("</TABLE></CENTER>"); 



                                                    }
                                                    catch(Exception sad)
                                                    {
                                                        JOptionPane.showMessageDialog(null, sad);

                                                    }



                                              
      out.write("\t\n");
      out.write("                                                  \n");
      out.write("                                                  \n");
      out.write("                                               </table> \n");
      out.write("                                                  \n");
      out.write("                                                       <br/><br/>\n");
      out.write("                                                       \n");
      out.write("                                                     <br/><br/> <br/><br/>\n");
      out.write("                                                    <div>\n");
      out.write("                                                         <p class=\"submit\"> \n");
      out.write("                                                            <header class=\"style2\">\n");
      out.write("                                                                  <li><a href=\"#\" id='btnsalir' class=\"button button-style3 button-big\">Cerrar Sesion</a></li> \n");
      out.write("                                                             </header>\n");
      out.write("                                                         </p>\n");
      out.write("                                                    </div>    \n");
      out.write("                                                       \n");
      out.write("                                                       \n");
      out.write("                                                       \n");
      out.write("                                                       <br/><br/>\n");
      out.write("                                               \n");
      out.write("                                                       \n");
      out.write("                                                       \n");
      out.write("                                                       \n");
      out.write("                                                       \n");
      out.write("                             <br/><br/><br/><br/>  <br/><br/><br/><br/>                            \n");
      out.write("                   </div>                              \n");
      out.write("             </div>                                    \n");
      out.write("                 \n");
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

 sesionOk.invalidate();  
      out.write("\n");
      out.write(" window.location=\"newjsp.jsp\";\n");
      out.write("});\n");
      out.write("\n");
      out.write(" \n");
      out.write("</script>  \n");
      out.write("                                \n");
      out.write("    </body>\n");
      out.write("</html>                                              \n");
      out.write("                         \n");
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

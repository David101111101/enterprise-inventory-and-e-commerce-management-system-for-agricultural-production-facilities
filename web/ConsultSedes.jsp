<%-- 
    Document   : ConsultSedes
    Created on : 01-dic-2013, 21:07:13
    Author     : david_000
--%>
<%@page import="java.sql.ResultSet"%>
<%@page import="javax.swing.JDialog"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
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
            
       
    
%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        
		<title>La Fazenda</title>
	
                <script type="text/javascript" src="js/validanguage.js"></script> 
                
          <script src="js/jquery.min.js"></script>
		<script src="js/jquery.dropotron.js"></script>
		<script src="js/config.js"></script>
		<script src="js/skel.min.js"></script>
		<script src="js/skel-panels.min.js"></script>
	  
                 
        <noscript> 
                    <style>
                        .Left
    {
    position:relative;    
    left:-330px;
    top:-80px;
    font-family: Nunito, arial, verdana;
    }
    
    
                .cn-images img{position: relative;display: block;border-bottom: 5px solid #d0ab47;} 
                .cn-slideshow{height: auto;}
				 span.reference{
            position:fixed;
            left:5px;
            top:5px;
            font-size:10px;
            text-shadow:1px 1px 1px #fff;
        }
        span.reference a{
            color:#555;
            text-decoration:none;
			text-transform:uppercase;
        }
        span.reference a:hover{
            color:#000;
            
        }
        h1{
            color:#ccc;
            font-size:36px;
            text-shadow:1px 1px 1px #fff;
            padding:20px;
        }
				 
            </style>
			<link rel="stylesheet" href="css/style.css" />
			<link rel="stylesheet" href="css/style-desktop.css" />
		</noscript>
    </head>
  <body class="homepage">

		<!-- Header Wrapper -->
		 <div id="header-wrapper" class="wrapper">
				<div class="container">
					<div class="row">
						<div class="12u">
						
							<!-- Header -->
								<div id="header">
									
									<!-- **************************
									 
									            Logo 
									
									 ***************************-->
                                                                        
                                                                        <!-- Nav -->
										<nav id="nav">
											<ul>
												<li class="current_page_item"><a href="indexAdmin.jsp">Inicio</a></li>           
												<li><a href="GestionUsuario.jsp">Gestionar Usuarios</a></li>
												<li><a href="GestionVentas.jsp">Gestionar Ventas</a></li>
												<li><a href="Estadisticas.jsp">Estadisticas</a></li> 
												<li><a href="Contactenos.jsp">Contactenos</a></li>
											</ul>
										</nav>
									<!-- /Nav -->
                                                                           <input type="button" id="btnsalir" value="cerrar" />
                                                                           
                                                                           <div id='myDiv'> </div>
                                                                         
                                                                 </div><!-- Header -->
                                                                    <form id="formElem" name="formElem" action="ServletConsults" method="post">
                                                                    <button id="BTNlogIn" name="BTNlogIn" type="submit" >consultar</button>
                                                                    </form>
                                                                 
                                                              <br/><br/><br/><br/> 
                                                                     
                  
                                                 </div> 
                                        </div> 
                                 </div> 
                     </div>
                                                        
               <div style="float: right;">
                <p class="submit"> 
                <header class="style1">

                    <!--
                    <li><a href="#" id='btnsalir' class="button button-style3 button-big">Cerrar Sesion</a></li> -->


		 </header>
                
                
               </p>
               </div> 
                                                        
		  
                  
             
              
    <body>
        
        
<script type='text/javascript'>     
$('#btnsalir').click(function()
{    
 <%
/* sesionOk.invalidate(); */ %>
 window.location="newjsp.jsp";
});
</script>  
                                
    </body>
</html>                                              
          


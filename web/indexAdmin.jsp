<%-- 
    Document   : indexAdmin
    Created on : 12-oct-2013, 14:17:33
    Author     : david_000
--%>
 <%@page import="java.sql.Date"%>
<%@page import="javax.swing.JDialog"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page contentType="text/html"  import="java.sql.ResultSet" pageEncoding="UTF-8" session="true" %>
     <% 
    
    //Session Validation
    
    
    //Saves the session value into the string variable
    String usuario = "";
        //Gets the current session
        HttpSession sesionOk = request.getSession();
             
     if (sesionOk.getAttribute("usuario") == null)
     {
           /*If the Session variable equals to null the user is redirected to the index so he can logIn */
         
     
         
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
        
      }
      
            
            
        
     
     

    
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
	<head>
            
            
		<title>La Fazenda</title>
	   
                  <!--  ****************-->
                
		 <script src="js/jquery.min.js"></script>
		<script src="js/jquery.dropotron.js"></script>
		<script src="js/config.js"></script>   
                    <style>
                        
                        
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
						  <div id='myDiv'></div>
                                                                          
                                                 <p> <b>Usuario activo:</b> <%=usuario%></p>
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

                                                                        
                                                                        
                                                                        
                                                                        
                                                                        <br/><br/><br/><br/><br/><br/><br/><br/>
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                        
                                                                                             
                                                                                 <br/>      <br/> 

									    
									<!-- /Logo -->
					                       </div>
                                                           
							<!-- /Header -->				 

                                                        
                                                        
                                                        
                                                        
                                                        
                                                             <div style="float: right;">
                                                                 <p class="submit">  
                                                                 <li><a href="#" id='btnsalir' class="button button-style1 ">Cerrar Sesion</a></li>  
                                                                 </p>
                                                              </div> 
                                                                        
                                                                        
                                                                        
								
                                                             
						</div>
					</div>
				</div>
			</div>
		<!-- /Header Wrapper -->
		 
        
        
        
<script type='text/javascript'>     
$('#btnsalir').click(function()
{    
 <%
 sesionOk.invalidate();  %>
 window.location="newjsp.jsp";
});
</script>  
           </body>
                                 
</html> 
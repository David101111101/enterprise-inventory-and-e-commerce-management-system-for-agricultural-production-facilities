<%-- 
    Document   : indexClient
    Created on : 17-oct-2013, 22:06:26
    Author     : david_000
--%> 

<%@page import="javax.swing.JDialog"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page contentType="text/html"  import="java.sql.ResultSet" pageEncoding="UTF-8"  session="true" %>
<% 
    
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
             
    
%>
    

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
	<head>
            
            
		<title>La Fazenda</title>
	
                <script type="text/javascript" src="js/validanguage.js"></script> 
                
               
                
                
		 <script src="js/jquery.min.js"></script>
		<script src="js/jquery.dropotron.js"></script>
		<script src="js/config.js"></script>
		<script src="js/skel.min.js"></script>
		<script src="js/skel-panels.min.js"></script>
	  
                 
                
                
                 
		<noscript> 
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
 
                
       <!-- Intro Wrapper -->
	 <div id="intro-wrapper" class="wrapper wrapper-style1">         
              
									
									<!-- **************************
									 
									            Logo 
									
									 ***************************-->
                                                                        
                                                                        <!-- Nav -->
										<nav id="nav">
											<ul>
												<li class="current_page_item"><a href="indexAdmin.jsp">Inicio</a></li>           
												<li><a href="GestionUsuario.jsp">Consultar Sedes</a></li>
												<li><a href="GestionVentas.jsp">Estado De Mi Pedido</a></li>
												<li><a href="Estadisticas.jsp">Mis Pedidos</a></li> 
												 
											</ul>
										</nav>
									<!-- /Nav --> 
                <div class="container">      <br/><br/><br/><br/>  <br/><br/><br/><br/>    
                                             
                    <center><h3> Sedes Disponibles: </h3></center>
                                             <br/><br/><br/>
                                             
                                             <%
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



                                              %>	
                                                  
                                                  
                                               </table> 
                                                  
                                                       <br/><br/>
                                                       
                                                     <br/><br/> <br/><br/>
                                                    <div>
                                                         <p class="submit"> 
                                                            <header class="style2">
                                                                  <li><a href="#" id='btnsalir' class="button button-style3 button-big">Cerrar Sesion</a></li> 
                                                             </header>
                                                         </p>
                                                    </div>    
                                                       
                                                       
                                                       
                                                       <br/><br/>
                                               
                                                       
                                                       
                                                       
                                                       
                             <br/><br/><br/><br/>  <br/><br/><br/><br/>                            
                   </div>                              
             </div>                                    
                 
                                                        
		  
                  
             
              
    <body>
        
        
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
                         

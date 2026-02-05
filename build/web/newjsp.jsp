 

<%@page import="javax.swing.JDialog"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page contentType="text/html"  import="java.sql.ResultSet" pageEncoding="UTF-8" session="true" %>
       

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
	<head>
            
            
		<title>La Fazenda</title>
	   
                   <!--  **************** -->
                
		<script src="js/jquery.min.js"></script>
		<script src="js/jquery.dropotron.js"></script>
		<script src="js/config.js"></script>
		<script src="js/skel.min.js"></script>
		<script src="js/skel-panels.min.js"></script>
                 
                <!-- IMPORTS OF slider form -->
    <script src="Scripts/jquery-1.4.1.min.js" type="text/javascript"></script> 
    <link href="css/FormSlider.css" rel="stylesheet" type="text/css" /> 
    <script src="Scripts/davidValidation.js" type="text/javascript"></script>
     
                
                
                
                <!--  Accordion JQUERY UI       -->
 <script src="jquery-ui/js/jquery-1.8.0.min.js" type="text/javascript"></script> 
 <!--// -->  
        <link rel="stylesheet" type="text/css" href="css/demo.css" />
        <link rel="stylesheet" type="text/css" href="css/styleImages.css" />
        <link href='http://fonts.googleapis.com/css?family=Rochester' rel='stylesheet' type='text/css' />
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
                <script id="barTmpl" type="text/x-jquery-tmpl">
                     
                        <div class="cn-bar">
                            <div class="cn-nav">
                                                    <a href="#" class="cn-nav-prev">
                                    <span>Previous</span>
                                                            <div style="background-image:url(${prevSource});"></div> 
                                                    </a>
                                                    <a href="#" class="cn-nav-next">
                                    <span>Next</span>
                                                            <div style="background-image:url(${nextSource});"></div>
                                                    </a>
                            </div><!-- cn-nav -->
                            <div class="cn-nav-content">
                                <div class="cn-nav-content-prev">
                                    <span>Anterior</span>
                                    <h3>${prevTitle}</h3>
                                </div> 
                                <div class="cn-nav-content-next">
                                    <span>Siguiente</span>
                                    <h3>${nextTitle}</h3>
                                </div>
                            </div><!-- cn-nav-content -->
                        </div><!-- cn-bar -->
                
                
                
		</script>
                                <script>
                                  $(function() {
                                     // Accordion
                                      $("#accordion").accordion({ header: "h3",
                                          autoHeight: true,
                                          active: 0,
                                          icons: { 'header': 'ui-icon-bullet', 'headerSelected': 'ui-icon-closethick' },
                                          collapsible: true
                                      });

                                  });
                                    </script>
                                
                                
                                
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
                                                                             
                                                                                
                                                                                  
                                                                                      
                                                                                                <div class="wrapper">
                                                                                                    <div id="cn-slideshow" class="cn-slideshow">
                                                                                                        <div class="cn-images">
                                                                                                            <img src="images/large/1.jpg" alt="image01"   data-thumb="images/thumbs/1.jpg" style="display:block;"/>
                                                                                                            <img src="images/large/2.png" alt="image02"   data-thumb="images/thumbs/2.jpg"/>
                                                                                                            <img src="images/large/3.png" alt="image03"   data-thumb="images/thumbs/3.jpg"/>
                                                                                                            <img src="images/large/4.jpg" alt="image04"   data-thumb="images/thumbs/4.jpg"/>
                                                                                                        </div><!-- cn-images -->
                                                                                                    </div><!-- cn-slideshow --> 
                                                                                                </div>
                                                                                             
                                                                                 <br/>      <br/> 

									      
									<!-- /Logo -->
									
									<!-- Nav -->
										<nav id="nav">
											<ul>
												<li class="current_page_item"><a href="index.html">Inicio</a></li>
												<li>
													<span>Productos</span>
													<ul>
														<li><a href="#">Cortes Principales</a></li>
														<li><a href="#">Carnes Frias</a></li>
														<li><a href="#">Cortes Institucionanles</a></li> 
													</ul>
												</li>
												<li><a href="DondeEstamos.jsp">Donde Estamos</a></li>
												<li>
												     <span>Recetas</span>
													 <ul>
												         <li><a href="#">Faciles y Economicas</a></li>
														<li><a href="#" id="tip">Tipicas</a></li>
														<li><a href="#">Receta Del Mes</a></li> 
													</ul>
												</li>
												<li><a href="Contactenos.jsp">Contactenos</a></li>
											</ul>
										</nav>
									<!-- /Nav -->

								</div>
							<!-- /Header -->

						</div>
					</div>
				</div>
			</div>
		<!-- /Header Wrapper -->
		
		<!-- Intro Wrapper -->
			<div id="intro-wrapper" class="wrapper wrapper-style1">
				<div class="title">Quienes Somos</div>
				<div class="container">
					<div class="row">
						<div class="12u">
							
							<!-- US -->
								 
                                                        
                                                        
                                                        
                                                        <!-- ACCORDION --> 
                                                             <div id="accordion">

                                                              <!-- OPTION1 -->
                                                                                <h3><a href="#">Quienes Somos</a></h3>
                                                                        <div> <span class="style4"><span class="style5"></span>  <!-- TITLE OPTION 1 -->

                                                                        Aliar S.A. es la unión de empresarios que comparten el impulsar y promover el desarrollo, el cambio social,<br/>
                                                                        ambiental y productivo, 
                                                                        dentro de un marco de ética, eco-eficiencia y de responsabilidad social, que contribuya a mejorar la calidad de vida de la gente.<br/>

                                                                        Esta gran familia es poseedora del programa que involucra la totalidad de la cadena alimentaria del cerdo desde la Adecuación de Suelos,<br/>
                                                                        Manejo de Cultivos de Maíz y Soya, Planta de Semillas, Planta de Almacenamiento, Secamiento y Concentrados, Producción de Cerdos, Plantas <br/>
                                                                        de Sacrificio, Desposte y Embutidos, Logística de Transporte y Comercialización.
                                                                          </div>



                                                                                <h3><a href="#">Nuestro compromiso</a></h3> <!-- OPTION2 -->
                                                                                <div>  
                                                                                    

                                                                                       Comprometidos con la nutrición de los colombianos, Aliar S.A. se ha venido adecuando a los dinámicos cambios del entorno, <br/>
                                                                                       con el objetivo de abrir una nueva frontera agrícola, ser la empresa productora de carnes integrada más grande de Colombia, <br/>
                                                                                       cuidar su seguridad alimentaria y participar de las oportunidades del nuevo escenario mundial.
                                                                                        
                                                                                 </div>


                                                                                <h3><a>Mision - Vision</a></h3>
                                                                                <div>
                                                                                                <strong >Mision</strong>
                                                                                                
                                                                                                Somos una empresa dedicada a producir, procesar y comercializar alimentos de alta calidad, <br/>
                                                                                                buscando que la mayoría de los colombianos pueda acceder a una mejor nutrición.
                                                                                                <br/>
                                                                                                
                                                                                                <strong >Vision</strong>
                                                                                                          
                                                                                                
                                                                                                En el Futuro nos vemos como una empresa en continuo crecimiento, líder en la producción, <br/>
                                                                                                proceso y comercialización de alimentación sana y con responsabilidad,<br/>
                                                                                                compitiendo rentablemente con soluciones que llenen las expectativas de los consumidores.
                                                                                        
  
                                                                                  </div>

                                                             </div> <!-- End Accordion -->  
                                                        
                                                        
                                                        
                                                        
                                                        
                                                        
                                                        
                                                        
                                                        
                                                        
							<!-- /US -->
							
						</div>
					</div>
				</div>
			</div>
		<!-- /Intro Wrapper -->
		
		<!-- Main Wrapper -->
			<div class="wrapper wrapper-style2">
				<div class="title">Inicie Sesion / Registrese</div>
				<div class="container">
					<div class="row">
						<div class="12u">
							 
                                                    
                                                                 
                                                    
                                                    
                                                    
                                                    
                                                    
                                                    <div id="content">
            
            <div id="wrapper">
                <div id="steps">
                    <form id="formElem" name="formElem" action="ServletLogin" method="post">
                        
                        
                        <!--  STEP 1 LOG IG    -->  
                        
                        <fieldset class="step">
                                    <legend>Iniciar Sesion</legend>
                                    <!-- <validanguage target="termAgreement" required="true" errorMsg="You must agree to the terms before submitting this form"> --> 
                                           <br/><br/><br/><br/><br/><br/><br/><br/><br/>
                                     <p>
                                        <label for="username">Nombre De Usuario</label>
                                        <input id="username" name="username" type="text"  AUTOCOMPLETE="OFF" />
                                     
			
                                    </p>
                                    
                                    
                                    <p>
                                        <label for="password">Clave</label>
                                        <input id="password" name="password" type="password" AUTOCOMPLETE=OFF />
                                    </p>
                                    <!-- BTN logIn     -->  
                                     <p class="submit">
                                            <button id="BTNlogIn" name="BTNlogIn" type="submit" >Ingresar</button>
                                     </p>
                                    
                        </fieldset>
                          </form>  
                        <!--  STEP 2 REGISTER    -->  
                        
                          <form  action="ServletRegister" method="post">
                        <fieldset class="step">
                                    <legend>Registrese</legend>
                                    <p>
                                        <label for="name">Nombre Completo</label>
                                        <input id="name" name="name" type="text" AUTOCOMPLETE=OFF onkeyPress='return valideLetra(event)' />
                                    </p>
                                    <p>
                                        <label for="id">Cedula</label>
                                        <input id="id" name="id" type="text" AUTOCOMPLETE=OFF onkeyPress='return valideNumero(event)'/>
                                    </p>  
                                    <p>
                                        <label >Celular</label>
                                        <input id="cellPhone" name="cellPhone"   type="tel" AUTOCOMPLETE=OFF onkeyPress='return valideNumero(event)'/>
                                    </p>
                                    <p>
                                        <label for="website">Direccion</label>
                                        <input id="address" name="address" AUTOCOMPLETE=OFF />
                                    </p>
                                    
                                    <p>
                                        <label for="password">Elija Un Usuario</label>
                                        <input id="UserName1" name="UserName1" type="tel" AUTOCOMPLETE=OFF />
                                    </p>
                                    <p>
                                        <label for="password">Elija Su Clave</label>
                                        <input id="password2" name="password2" type="password" AUTOCOMPLETE=OFF />
                                    </p>
                                    <p>
                                        <label for="password">Repita Su Clave</label>
                                        <input id="password3" name="password3" type="password" AUTOCOMPLETE=OFF />
                                    </p>
                                    <p>
                                        <label for="email">Email</label>
                                        <input id="email2" name="email2"   type="email" AUTOCOMPLETE=OFF />
                                    </p>
                                    <!--  BTNLogIn    -->  
                                    <p class="submit">
                                        <button id="registerButton"  >Registrese</button>
                                     </p>
                              </fieldset> 
                   </form> <!--End Form Register    -->
                        
                        
                </div>
                <div id="navigation" style="display:none;">
                    <ul>
                        <center>
                        <li class="selected">
                            <a href="#">Entrar</a>
                        </li>
                        <li>
                            <a href="#">Registro</a>
                        </li>
                        </center> 
                    </ul>
                </div>
            </div>
        </div>
                                                    
                                                      
						</div>
					</div>
				</div>
			</div>
		<!-- /Main Wrapper -->
		 

		<!-- Footer Wrapper --> <center>
			<div id="footer-wrapper" class="wrapper">
				<div class="title">Contactenos</div>
				<div class="container">
					<div class="row">
						<div class="12u">

							<!-- Footer -->
								<div id="footer">
									<header class="style1">
                                                                            
										<li><a href="#" class="button button-style3 button-big">Limpiar Campos</a></li>
									 </header>
									<hr />
									<div>
										<div class="row">
											<div class="6u">
                                                                                      
												<!-- Contact Form -->
													<section class="footer-one">
														<form method="post" action="#">
															<div>
																<div class="row half">
																	<div class="6u">
																		<input type="text" class="text" name="name" id="contact-name"   />
																	</div>
																	<div class="6u">
																		<input type="text" class="text" name="name" id="contact-email"   />
																	</div>
																</div>
																<div class="row half">
																	<div class="12u">
																		<textarea name="message" id="contact-message" placeholder="Message"></textarea>
																	</div>
																</div>
																<div class="row">
																	<div class="12u">
																		<ul class="actions">
																			<li><input type="submit" class="button button-style1" value="Send" /></li>
																			<li><input type="reset" class="button button-style2" value="Reset" /></li>
																		</ul>
																	</div>
																</div>
															</div>
                                                                                                                </form>
                                                                                                            
                                                                                                                   
                                                                                                            
                                                                                                            
                                                                                                            
                                                                                                            
													</section>
                                                                                               
												        	
                                                                                             
                                                                                    </div>
                                                                            </div>
                                                                            
										 </center>			
									<hr />
                                                                        <br/><br/> 
                                                                        
                                                                        <!-- Contacts -->
													<section class="footer-two">
														<div class="feature-list feature-list-small">
															<div>
                                                                                                                            <center>
																<div class="row">
																	<div class="6u">
																		<section>
																			<h3 class="icon icon-home">Sede Principal</h3>
																			 
																				Calle 29 No. 25 - 72<br />
																				Centro Comercial Cañaveral<br />
																				Floridablanca – Santander<br/>
                                                                                                                                                                 
																			 
																		</section>
																	</div>
                                                                                                                                    
                                                                                                                                    
                                                                                                                                    <div class="6u">
																		<section>
																			<h3 class="icon icon-envelope">Email</h3>
																			 
																				<a href="#">comunicaciones@aliar.com.co</a>
																			 
																		</section>
																	</div>
                                                                                                                                </div>
                                                                                                                            </center>
                                                                                                                        </div>
                                                                                                                </div>
                                                                                                            </section>
                                                                        
                                                                        <!-- Copyright -->
								<div id="copyright">
									<span>
									Copyright © 2012 La Fazenda|  Políticas de privacidad
                                                                        </span>
								</div>
							<!-- /Copyright -->
                                                                        
                                                                        
								</div>
							<!-- /Footer -->

							 </center>
						
						</div>
					</div>
				</div>
			</div>
                                 
                                    
		<!-- /Footer Wrapper -->
  <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.6.4/jquery.min.js"></script>
		<script type="text/javascript" src="js/jquery.tmpl.min.js"></script>
		<script type="text/javascript" src="js/jquery.slideshow.js"></script>
                
                <!--  Slidder imports    -->
                <script type="text/javascript" src="js/sliding.form.js"></script> 
                <link rel="stylesheet" href="css/styleSlider.css" type="text/css" media="screen"/>  
                
        <script type="text/javascript">
          
            $(function() { 
		 	//MENU images slider
                        $('#cn-slideshow').slideshow();
                     }); 
                     
                     
                     
    </script>
                     
        
        
	</body>
                                
                                
           <link type="text/css" href="jquery-ui/css/vader/jquery-ui-1.8.23.custom.css" rel="stylesheet" />  
    <script src="jquery-ui/js/jquery-ui-1.8.23.custom.min.js" type="text/javascript"></script>

</html>


 <script>
     function valideNumero(evt){
    var K=evt.keyCode;
    return((K<13)||(K>=48&&K<=57));
   /* ---------------------------------------
	Valida los ASCII que se digitan, asi:
	DIGITO	0 - 9	-> 	ASCII 48 a 57
		 ?? 	->	       0 a 13
      --------------------------------------- */
}


function valideLetra(evt){
    var K=evt.keyCode;
    return((K<13)||(K>=97&&K<=122)||(K>=65&&K<=90)||(K==32)||(K==241)||(K==209));
   /* ---------------------------------------
   	Valida los ASCII que se digitan, asi:
	DIGITO	A - Z	-> 	ASCII 65 a 90
		a - z	-> 	      97 a 122 
		? - ?	->	      209, 241 (Unicode)
		" "	->	       32
      --------------------------------------- */
}





function ValidateEmails()
{ 
email1=document.getElementById("password2").value; 

email2=document.getElementById("password3").value; 

if (email1 != email2)
{
alert("Los Correos Son Incorrectos");
return false;
}
}




 
 </script>
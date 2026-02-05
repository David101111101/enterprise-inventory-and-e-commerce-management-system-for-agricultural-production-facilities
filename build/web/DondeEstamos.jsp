 

<%@page import="javax.swing.JDialog"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
 
 

<html>
    <head>  
         <title>Encuentrenos</title>
                 <!--  Index    -->
		<script src="js/config.js"></script>
		<script src="js/skel.min.js"></script> 
                 <link rel="stylesheet" href="css/style.css" />
		 <link rel="stylesheet" href="css/style-desktop.css" />
        
        
        <!--  Google Maps libraries    -->  
  <script type='text/javascript' src='http://ajax.googleapis.com/ajax/libs/jquery/1.4/jquery.min.js'></script> 
  <script type='text/javascript' src='http://maps.google.com/maps/api/js?sensor=true'></script>
 
  <!-- google maps CSS     --> 
  	<link rel='stylesheet' type='text/css' href='css/styleGoogleMaps.css' />
  
    <script type='text/javascript'>
  
    $(function() {
    
      var bogota = new google.maps.LatLng(41.924832, -87.697456),
          pointToMoveTo, 
          first = true,
          curMarker = new google.maps.Marker({}),
          $el;
      
      var myOptions = {
          zoom: 10,
          center: bogota,
          mapTypeId: google.maps.MapTypeId.ROADMAP
        };
      
      var map = new google.maps.Map($("#map_canvas")[0], myOptions);
    
      $("#locations li").mouseenter(function() {
      
        $el = $(this);
                
        if (!$el.hasClass("hover")) {
        
          $("#locations li").removeClass("hover");
          $el.addClass("hover");
        
          if (!first) { 
            
            // Clear current marker
            curMarker.setMap(); 
            
            // Set zoom back to Chicago level
            // map.setZoom(10);
          }
          
          // Move (pan) map to new location
          pointToMoveTo = new google.maps.LatLng($el.attr("data-geo-lat"), $el.attr("data-geo-long"));
          map.panTo(pointToMoveTo);
          
          // Add new marker
          curMarker = new google.maps.Marker({
              position: pointToMoveTo,
              map: map,
              icon: "images/marker.png"
          });
          
          // On click, zoom map
          google.maps.event.addListener(curMarker, 'click', function() {
             map.setZoom(14);
          });
          
          // Fill more info area
          $("#more-info")
            .find("h2")
              .html($el.find("h3").html())
              .end()
            .find("p")
              .html($el.find(".longdesc").html());
          
          // No longer the first time through (re: marker clearing)        
          first = false; 
        }
        
      });
      
      $("#locations li:first").trigger("mouseenter");
      
    });

  </script>

        
        
        
    </head>
<body background="images/banner.jpg">     
    
   
    <!-- Header Wrapper --> 
                
          
          
          
            <div class="container"> 
                <div class="row">
			 <div class="12u">
                             <!-- Header -->
				    <div id="header">
                                        
                                        <!-- Nav -->
										<nav id="nav">
											<ul>
												<li class="current_page_item"><a href="newjsp.jsp">Inicio</a></li>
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
												<li><a href="no-sidebar.html">Contactenos</a></li>
											</ul>
										</nav> <br/><br/><br/>
									<!-- /Nav -->
                                        
                                        
        <div id="page-wrap">
                                         
<div id="page-wrap">
	
	   <h1>Seleccione El Punto De Venta</h1>
	   
	   <ul id="locations">
	   
        <li data-geo-lat="4.597726" data-geo-long="-74.153">
          <h3>Makro Villa del Rio</h3>
          <p>Carrera 63 # 57G-47</p>
          
        </li>
        
        <li data-geo-lat="4.700985" data-geo-long="-74.044788">
          <h3>Fama Mauricio Tellez</h3>
          <p>Calle 122 # 15A-1 a 15A-99</p>
          
        </li>
        
        <li data-geo-lat="4.69751" data-geo-long="-74.0877">
             <h3>Makro boyaca</h3>
          <p>Carrera 72 # 83-13</p>
           
        </li>
        
        <li data-geo-lat="4.721231" data-geo-long="-74.034535">
          <h3>Carulla Calle 140</h3> 
         <p> </p>
           
        </li>
        
     </ul>

     <div id="map_canvas"></div>
      
			
	</div>







  
                        </div> 
	           </div>                                                                         
	       </div> 
                    
                    
                    
	    </div>  
        </div><!-- END CONTAINER -->
    </body>
</html>

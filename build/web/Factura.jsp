<%-- 
    Document   : Factura
    Created on : 05-dic-2013, 3:47:25
    Author     : david_000
--%>
  
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.sql.Date"%>
<%@page import="java.text.DateFormat"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="GlobalVariables1.GlobalVariables"%>
<%
    String NombreSede =request.getParameter("NombreSede2");
     
     
    //declaring resultsets
    ResultSet rs=null;
     ResultSet rs1=null;
     ResultSet rs2=null;
     
          Email.SendEmail objSendEmail = new Email.SendEmail();
      
     //Reference of the new object
         Inserts.NewInsert objInsert = new Inserts.NewInsert();
            
          //reference to the global layer
             GlobalVariables1.GlobalVariables obj = new GlobalVariables();
             //Saves the Current loged user
             String ActiveUser=obj.getUser();
             
            //Saves the Name oF the Sede selected by the user in "indexClient.jsp"
    
   
   
   //Saves all the product Names
   String ProductName1=  obj.getSelectedProductsInArray(0);
   String ProductName2=  obj.getSelectedProductsInArray(1);
   String ProductName3=  obj.getSelectedProductsInArray(2);
   String ProductName4=  obj.getSelectedProductsInArray(3);
   String ProductName5=  obj.getSelectedProductsInArray(4);
   
   
   //Saves all the prices
   int ProductPrice1=  obj.getProductPriceInArray(0);
   int ProductPrice2=  obj.getProductPriceInArray(1);
   int ProductPrice3=  obj.getProductPriceInArray(2);
   int ProductPrice4=  obj.getProductPriceInArray(3);
   int ProductPrice5=  obj.getProductPriceInArray(4);

     int total=  ProductPrice1+ProductPrice2+ProductPrice3+ProductPrice4+ProductPrice5;



//declaring default variables for a further use
String Email="";
String ClientName="";
        int Cedula=0;
        int Cod_Facura=0;
         int cod_Cliente=0,telefono=0;
           int Cod_Product=0;
            int NormalProductPrice=0;
        
         ConsultTables.Consult objConsult = new ConsultTables.Consult();
        
  try {
      
      ////////////////////////////
        // COnsult the user data
        /////////////////////////////
      
    
    rs= objConsult.GlobalConsult("select usuario.*,cliente.* from usuario inner join Cliente on cliente.nombre_usuario=usuario.nombre_usuario where usuario.nombre_usuario='" + ActiveUser+ "'","S_I_LaFazenda");
    rs.next();
    Cedula =rs.getInt("cedula");
    ClientName=rs.getString("nombre");
    Email=rs.getString("email");
    cod_Cliente=rs.getInt("cod_Cliente");
    telefono=rs.getInt("telefono");
    rs.close();
     
        
          
         ////////////////////////////
        // consult the last inserted cod_factura 
        /////////////////////////////

 
    
            rs1= objConsult.ConsultLastInsertedRow("factura", "cod_factura", "S_I_LaFazenda");
            rs1.next();
            Cod_Facura =rs1.getInt("cod_factura"); 
            Cod_Facura=Cod_Facura+1;
            rs1.close();
      
        
      
       
    
      
      
        ////////////////////////////
        // Insert the Compra in the database
        /////////////////////////////
            try {
          
         
                  java.text.DateFormat df = new java.text.SimpleDateFormat("dd/MM/yyyy"); 
                   String lola= df.format(new java.util.Date());
         
        
                         String database="S_I_LaFazenda";
                   int AfectedRows = objInsert.InsertNew("insert into factura values ("+Cod_Facura+",'"+lola+"',"+cod_Cliente+",'En Espera')","S_I_LaFazenda");
                     int TotalAmountOfProducts=  obj.getAmountArray();
       
                  
                  
                 for(int a=0;a<TotalAmountOfProducts;a++)
                 {
                     
                    int haha =obj.getProductPriceInArray(a);

                     if(haha==0)
                     {

                     }
                     else
                     {
                         
                           String SelectedProductInArray2 = obj.getSelectedProductsInArray(a);
                            

                         if (SelectedProductInArray2.equals("Paleta De Cerdo")) 
                            //Set the cod_producto by its price
                         {
                             Cod_Product=4;
                             NormalProductPrice=9000; 
                            

                         }
                         else if(SelectedProductInArray2.equals("Lomo "))
                         {
                              Cod_Product=5;
                              NormalProductPrice=9000;
 
                         }
                         else if(obj.getSelectedProductsInArray(a).contentEquals("Pezuña "))
                         {
                             Cod_Product=6; 
                             NormalProductPrice=4000; 
                         }
                         else if(obj.getSelectedProductsInArray(a).contentEquals("Osobuco"))
                         {
                             Cod_Product=7; 
                             NormalProductPrice=11000; 
                         }
                         else if(obj.getSelectedProductsInArray(a).contentEquals("Chuleta"))
                         {
                           Cod_Product=8; 
                           NormalProductPrice=15000; 
                         } 
                      //Calculates the Amount Of Bought Products FOr Each item
                     int Amount = obj.getProductPriceInArray(a)/NormalProductPrice;
                       if (Amount<1)
                       {
                           Amount=1;
                       }
                            
                   int AfectedRows1 = objInsert.InsertNew("insert into producto_factura values(null,"+Cod_Product+","+Cod_Facura+","+Amount+")","S_I_LaFazenda");
           
                    if (AfectedRows1<=0)
                    {
                        //Shows a message with HTML customisable properties
                            String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                    + "Error Generando su compra, porfavor intente de nuevo</div></html>";
                            JOptionPane optionpane = new JOptionPane();
                            optionpane.setMessage(msg);
                            optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                            JDialog dialog = optionpane.createDialog(null, "La Fazenda");
                            dialog.setVisible(true);
                    }
                   
                     }
                  
                  

                 }  //end loop
    
                              ///--------------------------------------------
                            ///            Send the confirmation email
                            ///--------------------------------------------
    
                
                 objSendEmail.SendEmail1("david.st_rock@hotmail.com", "Compras La Fazenda", "<center><h1>La Fazenda</h1></center><br><br><br> El usuario: "+ActiveUser+ ". identificado con el documento: "+Cedula+ "  De Nombre "+ClientName+ " Puede Ser Contactado al Numero: "+telefono+ " <br> Hace Uso De La Factura Numero: "+Cod_Facura+" Solicitando la "+NombreSede+" <br> <br> <br> <B>Ya puede Cambiar el estado de la Factura A 'Aprovado'</B>");
                 
              }
             catch(Exception as)
             {
                    
                JOptionPane.showMessageDialog(null,"Error Generando Su Compra Porfavor Intente De Nuevo");
             } 
        
 
     
     
     }
     catch(Exception as)
     {
         JOptionPane.showMessageDialog(null,"Error Consultando Sus Datos"); 
     }
     


%>

<%@page import="javax.swing.JDialog"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<!DOCTYPE html>
<html>
	<head>
            
            
		<title>La Fazenda</title>
	
                <script type="text/javascript" src="js/validanguage.js"></script> 
                
               
                
                
		 <script src="js/jquery.min.js"></script>
		<script src="js/jquery.dropotron.js"></script>
		<script src="js/config.js"></script>
		<script src="js/skel.min.js"></script>
		<script src="js/skel-panels.min.js"></script>
	    
            <style>  
 
                
header {margin-bottom:0}      
                
                
                
                
body 
{
background-image:url('images/banner.jpg'); 
}

label {
		display: inline;
		margin-left: 24px;
		vertical-align: middle;
	}
	
	label span {
		color: #555555;
		font-size: 12px;
	}
	
	.table { 
border: 1px solid #9BA0AF;
height:152px;
width: 476px;
background: #F1F1F4;
 
-moz-box-shadow:    3px 3px 5px 6px #ccc;
  -webkit-box-shadow: 3px 3px 5px 6px #ccc;
  box-shadow:         3px 3px 5px 6px #ccc;
}
 
.table td {
 padding: 10px;
 border-bottom: 1px solid #ddd;
}
.table thead td {
 font-weight: bold;
 border-bottom: 3px double #ddd;
 border-top: 1px solid #ddd;
 background: #fff;
}
.table .odd td { background: #fff; }

</style>          
	</head>
	<body class="homepage" >
  
									
									<!-- **************************
									 
									            Logo 
									
									 ***************************-->
                                                                               
                                                                                 <div id="header">
                                                                                     <center>   <img src="images/LaFazenda.png" Width="310px"  Height="114px" position="relative"/></center> 
 
                                                                                 
                                                                           
                                                                       <div style="position:relative;left:65px;top:-180px;">
                                                              <br/>
                                                                                                           <br/>
                                                                                   <!--creates the table to show the products-->
                                                                               <table class="table" >
                                                                                 <tr>
                                                                                    <th>Nombre Producto</th>
                                                                                    <th>Precio: </th>
                                                                                    </tr>
                                                                                 <tr>
                                                                                    <td>
                                                                                           <label ID="Name1" ><%= ProductName1 %></label>    <br />
                                                                                         
                                                                                           
                                                                                           <td> <label ID="price1" ><%=ProductPrice1%></label>   </td> <br />
                                                                                           <tr>

                                                                                           <td> <label ID="name2" ><%= ProductName2 %></label>    </td>
                                                                                           
                                                                                            <td> <label ID="price2" ><%=ProductPrice2%></label>    </td>


                                                                                            <br />
                                                                                            <br />
                                                                                            <tr>

                                                                                        <td> <label ID="name3" ><%= ProductName3 %></label>   </td>

                                                                                      
                                                                                       <td> <label ID="price3" ><%=ProductPrice3%></label>   </td>


                                                                                            <br />
                                                                                            <br />

                                                                                 <tr>
                                                                                      <td>   <label ID="name4" ><%= ProductName4 %></label>   </td>

                                                                                        
                                                                                         <td> <label ID="price4" ><%=ProductPrice4%></label>    </td>

                                                                                            <tr>
                                                                                            <br />
                                                                                            <br />


                                                                                       <td> <label ID="name5" ><%= ProductName5 %></label>  </td>

                                                                                      
                                                                                       <td> <label ID="price5" ><%=ProductPrice5%></label>   </td>
                                                                                       <tr>
                                                                                           
                                                                                           
                                                                                       <td> <label ID="LBtotal"  Font-Bold="True" Font-Size="Larger" ForeColor="Black">Total: <%=total%></label>    </td> 
                                                                                </tr>
                                                                               </table>
                                                                                <br/>
                                                                                <br />
               

                                                                                <br />
                                                                                <div align="center">
                                                                                                       <labelID ID="Cod_Facura"  Font-Bold="true"  Font-Size="Medium" ForeColor="Black">El Codigo De Su Factura Es: <%=Cod_Facura%></label>  
                                                                                                   </div>
                                                                                
                                                                                      <div align="center">
                                                                                               <labelID ID="LBCedula"  Font-Bold="False"  Font-Size="Medium" ForeColor="Black">Cedula: <%=Cedula%></label>  
                                                                                        </div> 



                                                                                    <br />
                                                                                     <div align="center">
                                                                                                  <labelID ID="LBUserName"  Font-Bold="False"  Font-Size="Medium" ForeColor="Black">Usuario: <%=ActiveUser%></label> 

                                                                                     </div>       
                                                                                       <br/>
                                                                                       <div align="center">
                                                                                      <labelID ID="LBNombreClient"  Font-Bold="False"  Font-Size="Medium" ForeColor="Black">Cliente:<%=ClientName%></label> 

                                                                                     
                                                                                     <labelID ID="LBEmail"  Font-Bold="False"  Font-Size="Medium" ForeColor="Black">Se ha enviado Un Correo A  <%=Email%> Con los Datos Nesesarios"</label> 
                                                                                         </div> 
                                                                                
                                                                                
                                                                                
                                                                                
                                                                                
                                                                                
                                                                                
                                                                                
                                                              
                                                                   </div>
                                                              
                                                               </div> 
                                                              <br/><br/><br/>
                                          
   
        </body>
        
</html>    
<script language="JavaScript">
  window.onbeforeunload = confirmExit;
  function confirmExit()
  {  
    return "Si Sale De La Pagina Perdera Los Productos Comprados";    
  }
</script>
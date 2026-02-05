package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.text.SimpleDateFormat;
import java.sql.Date;
import java.text.DateFormat;
import java.sql.ResultSet;
import GlobalVariables1.GlobalVariables;
import javax.swing.JDialog;
import javax.swing.JOptionPane;

public final class Factura_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("  \n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");

    
    //declaring resultsets
    ResultSet rs=null;
     ResultSet rs1=null;
     ResultSet rs2=null;
     
     //Reference of the new object
         Inserts.NewInsert objInsert = new Inserts.NewInsert();
            
          //reference to the global layer
             GlobalVariables1.GlobalVariables obj = new GlobalVariables();
             //Saves the Current loged user
             String ActiveUser=obj.getUser();
             
             
   
   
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
         int cod_Cliente=0;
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
     



      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write(" \n");
      out.write("<!DOCTYPE html>\n");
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
      out.write("\t    \n");
      out.write("            <style>  \n");
      out.write(" \n");
      out.write("                \n");
      out.write("header {margin-bottom:0}      \n");
      out.write("                \n");
      out.write("                \n");
      out.write("                \n");
      out.write("                \n");
      out.write("body \n");
      out.write("{\n");
      out.write("background-image:url('images/banner.jpg'); \n");
      out.write("}\n");
      out.write("\n");
      out.write("label {\n");
      out.write("\t\tdisplay: inline;\n");
      out.write("\t\tmargin-left: 24px;\n");
      out.write("\t\tvertical-align: middle;\n");
      out.write("\t}\n");
      out.write("\t\n");
      out.write("\tlabel span {\n");
      out.write("\t\tcolor: #555555;\n");
      out.write("\t\tfont-size: 12px;\n");
      out.write("\t}\n");
      out.write("\t\n");
      out.write("\t.table { \n");
      out.write("border: 1px solid #9BA0AF;\n");
      out.write("height:152px;\n");
      out.write("width: 476px;\n");
      out.write("background: #F1F1F4;\n");
      out.write(" \n");
      out.write("-moz-box-shadow:    3px 3px 5px 6px #ccc;\n");
      out.write("  -webkit-box-shadow: 3px 3px 5px 6px #ccc;\n");
      out.write("  box-shadow:         3px 3px 5px 6px #ccc;\n");
      out.write("}\n");
      out.write(" \n");
      out.write(".table td {\n");
      out.write(" padding: 10px;\n");
      out.write(" border-bottom: 1px solid #ddd;\n");
      out.write("}\n");
      out.write(".table thead td {\n");
      out.write(" font-weight: bold;\n");
      out.write(" border-bottom: 3px double #ddd;\n");
      out.write(" border-top: 1px solid #ddd;\n");
      out.write(" background: #fff;\n");
      out.write("}\n");
      out.write(".table .odd td { background: #fff; }\n");
      out.write("\n");
      out.write("</style>          \n");
      out.write("\t</head>\n");
      out.write("\t<body class=\"homepage\" >\n");
      out.write("  \n");
      out.write("\t\t\t\t\t\t\t\t\t\n");
      out.write("\t\t\t\t\t\t\t\t\t<!-- **************************\n");
      out.write("\t\t\t\t\t\t\t\t\t \n");
      out.write("\t\t\t\t\t\t\t\t\t            Logo \n");
      out.write("\t\t\t\t\t\t\t\t\t\n");
      out.write("\t\t\t\t\t\t\t\t\t ***************************-->\n");
      out.write("                                                                               \n");
      out.write("                                                                                 <div id=\"header\">\n");
      out.write("                                                                                     <center>   <img src=\"images/LaFazenda.png\" Width=\"310px\"  Height=\"114px\" position=\"relative\"/></center> \n");
      out.write(" \n");
      out.write("                                                                                 \n");
      out.write("                                                                           \n");
      out.write("                                                                       <div style=\"position:relative;left:65px;top:-180px;\">\n");
      out.write("                                                              <br/>\n");
      out.write("                                                                                                           <br/>\n");
      out.write("                                                                                   <!--creates the table to show the products-->\n");
      out.write("                                                                               <table class=\"table\" >\n");
      out.write("                                                                                 <tr>\n");
      out.write("                                                                                    <th>Nombre Producto</th>\n");
      out.write("                                                                                    <th>Precio: </th>\n");
      out.write("                                                                                    </tr>\n");
      out.write("                                                                                 <tr>\n");
      out.write("                                                                                    <td>\n");
      out.write("                                                                                           <label ID=\"Name1\" >");
      out.print( ProductName1 );
      out.write("</label>    <br />\n");
      out.write("                                                                                         \n");
      out.write("                                                                                           \n");
      out.write("                                                                                           <td> <label ID=\"price1\" >");
      out.print(ProductPrice1);
      out.write("</label>   </td> <br />\n");
      out.write("                                                                                           <tr>\n");
      out.write("\n");
      out.write("                                                                                           <td> <label ID=\"name2\" >");
      out.print( ProductName2 );
      out.write("</label>    </td>\n");
      out.write("                                                                                           \n");
      out.write("                                                                                            <td> <label ID=\"price2\" >");
      out.print(ProductPrice2);
      out.write("</label>    </td>\n");
      out.write("\n");
      out.write("\n");
      out.write("                                                                                            <br />\n");
      out.write("                                                                                            <br />\n");
      out.write("                                                                                            <tr>\n");
      out.write("\n");
      out.write("                                                                                        <td> <label ID=\"name3\" >");
      out.print( ProductName3 );
      out.write("</label>   </td>\n");
      out.write("\n");
      out.write("                                                                                      \n");
      out.write("                                                                                       <td> <label ID=\"price3\" >");
      out.print(ProductPrice3);
      out.write("</label>   </td>\n");
      out.write("\n");
      out.write("\n");
      out.write("                                                                                            <br />\n");
      out.write("                                                                                            <br />\n");
      out.write("\n");
      out.write("                                                                                 <tr>\n");
      out.write("                                                                                      <td>   <label ID=\"name4\" >");
      out.print( ProductName4 );
      out.write("</label>   </td>\n");
      out.write("\n");
      out.write("                                                                                        \n");
      out.write("                                                                                         <td> <label ID=\"price4\" >");
      out.print(ProductPrice4);
      out.write("</label>    </td>\n");
      out.write("\n");
      out.write("                                                                                            <tr>\n");
      out.write("                                                                                            <br />\n");
      out.write("                                                                                            <br />\n");
      out.write("\n");
      out.write("\n");
      out.write("                                                                                       <td> <label ID=\"name5\" >");
      out.print( ProductName5 );
      out.write("</label>  </td>\n");
      out.write("\n");
      out.write("                                                                                      \n");
      out.write("                                                                                       <td> <label ID=\"price5\" >");
      out.print(ProductPrice5);
      out.write("</label>   </td>\n");
      out.write("                                                                                       <tr>\n");
      out.write("                                                                                           \n");
      out.write("                                                                                           \n");
      out.write("                                                                                       <td> <label ID=\"LBtotal\"  Font-Bold=\"True\" Font-Size=\"Larger\" ForeColor=\"Black\">Total: ");
      out.print(total);
      out.write("</label>    </td> \n");
      out.write("                                                                                </tr>\n");
      out.write("                                                                               </table>\n");
      out.write("                                                                                <br/>\n");
      out.write("                                                                                <br />\n");
      out.write("               \n");
      out.write("\n");
      out.write("                                                                                <br />\n");
      out.write("                                                                                <div align=\"center\">\n");
      out.write("                                                                                                       <labelID ID=\"Cod_Facura\"  Font-Bold=\"true\"  Font-Size=\"Medium\" ForeColor=\"Black\">El Codigo De Su Factura Es: ");
      out.print(Cod_Facura);
      out.write("</label>  \n");
      out.write("                                                                                                   </div>\n");
      out.write("                                                                                \n");
      out.write("                                                                                      <div align=\"center\">\n");
      out.write("                                                                                               <labelID ID=\"LBCedula\"  Font-Bold=\"False\"  Font-Size=\"Medium\" ForeColor=\"Black\">Cedula: ");
      out.print(Cedula);
      out.write("</label>  \n");
      out.write("                                                                                        </div> \n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("                                                                                    <br />\n");
      out.write("                                                                                     <div align=\"center\">\n");
      out.write("                                                                                                  <labelID ID=\"LBUserName\"  Font-Bold=\"False\"  Font-Size=\"Medium\" ForeColor=\"Black\">Usuario: ");
      out.print(ActiveUser);
      out.write("</label> \n");
      out.write("\n");
      out.write("                                                                                     </div>       \n");
      out.write("                                                                                       <br/>\n");
      out.write("                                                                                       <div align=\"center\">\n");
      out.write("                                                                                      <labelID ID=\"LBNombreClient\"  Font-Bold=\"False\"  Font-Size=\"Medium\" ForeColor=\"Black\">Cliente:");
      out.print(ClientName);
      out.write("</label> \n");
      out.write("\n");
      out.write("                                                                                     \n");
      out.write("                                                                                     <labelID ID=\"LBEmail\"  Font-Bold=\"False\"  Font-Size=\"Medium\" ForeColor=\"Black\">Se ha enviado Un Correo A  ");
      out.print(Email);
      out.write(" Con los Datos Nesesarios\"</label> \n");
      out.write("                                                                                         </div> \n");
      out.write("                                                                                \n");
      out.write("                                                                                \n");
      out.write("                                                                                \n");
      out.write("                                                                                \n");
      out.write("                                                                                \n");
      out.write("                                                                                \n");
      out.write("                                                                                \n");
      out.write("                                                                                \n");
      out.write("                                                              \n");
      out.write("                                                                   </div>\n");
      out.write("                                                              \n");
      out.write("                                                               </div> \n");
      out.write("                                                              <br/><br/><br/>\n");
      out.write("                                                                   \n");
      out.write("                                                \n");
      out.write("               <div style=\"float: right;\">\n");
      out.write("                <p class=\"submit\"> \n");
      out.write("                <header class=\"style1\">\n");
      out.write("           <input type=\"button\" id=\"btnsalir\" value=\"cerrar\" />\n");
      out.write("                    \n");
      out.write("            <li><a href=\"#\" id='btnsalir' class=\"button button-style3 button-big\">Cerrar Sesion</a></li> \n");
      out.write("\n");
      out.write("\n");
      out.write("\t\t </header>\n");
      out.write("                \n");
      out.write("                \n");
      out.write("               </p>\n");
      out.write("               </div> \n");
      out.write("   \n");
      out.write("        </body>\n");
      out.write("        \n");
      out.write("</html>    \n");
      out.write("<script language=\"JavaScript\">\n");
      out.write("  window.onbeforeunload = confirmExit;\n");
      out.write("  function confirmExit()\n");
      out.write("  {  \n");
      out.write("    return \"Si Sale De La Pagina Perdera Los Productos Comprados\";    \n");
      out.write("  }\n");
      out.write("</script>");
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

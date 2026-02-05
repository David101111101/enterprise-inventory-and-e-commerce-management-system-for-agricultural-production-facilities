 

package Servlets;

import GlobalVariables1.GlobalVariables;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.swing.JDialog;
import javax.swing.JOptionPane; 
 
@WebServlet(name = "ServletShoopingCart", urlPatterns = {"/ServletShoopingCart"})
public class ServletShoopingCart extends HttpServlet {           
   
   public static int precio1=0;
    public static String name1 = "";

public static int arrayIndex=0;


 static  String[] SelectedProducts = new String[7];

 static int[] SelectedProductsPrices = new int[7];
 
     String nombre_sede="";
     String direccion = "";
   
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
             /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ServletLogin</title>");            
            out.println("</head>");
            out.println("<body>");
            
            //creates the object
             GlobalVariables1.GlobalVariables objGlobal = new GlobalVariables1.GlobalVariables();
            
           
         
            
           
            //Saves the Name oF the function
            String FunctionName =request.getParameter("FunctionName");
            
            
            ///////////////////////////7
            //Consult  User Data
            /////////////////////////7
             
           
            if (FunctionName.contentEquals(""))
             {
                  
                 //Cleans the arrays
                  objGlobal.ClearArrays();
                 //Sends the Total Amount Of products  to a global variable for a further use
              int arrayIndex = Integer.parseInt(request.getParameter("ArrayAmount"));
              
               
              
             //set the variable into the getter and setter of the globalVariables class
            objGlobal.setAmountArray(arrayIndex);
            
             }
             else if (FunctionName.contentEquals("SetProductPrices"))
             {
                
                //Saves the Count Of the products in the loop to save them in teh array
            int ProductsCount = Integer.parseInt(request.getParameter("ProductsCount"));
            
            //Saves the Count Of the products in the loop to save them in teh array
            int ProductPrice = Integer.parseInt(request.getParameter("ProductPrice"));
            
             //Saves the Total Amount Of products selected by the user 
             //   int arrayIndex = Integer.parseInt(request.getParameter("ArrayAmount"));
             
            
               objGlobal.setProductPriceInArray(ProductsCount, ProductPrice);
                 
               
                
             }
            
              else if (FunctionName.contentEquals("SetProductNames"))
             {
                 
                //Saves the Count Of the products in the loop to save them in teh array
            int ProductsCount = Integer.parseInt(request.getParameter("ProductsCount1"));
            
            //Saves the Count Of the products in the loop to save them in teh array
            String ProductName =  request.getParameter("ProductName");
            
             //Saves the Total Amount Of products selected by the user 
         //   int arrayIndex = Integer.parseInt(request.getParameter("ArrayAmount"));
              
            
               objGlobal.setSelectedProductsInArray(ProductsCount, ProductName);
                 
                
                 
             }
            
       
          

             

          out.println(" </body>");
            out.println("</html>");
        } finally {
            
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {         
        processRequest(request, response);
    }
   
    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         processRequest(request, response);
     }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}

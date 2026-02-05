 
package Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import ConsultTables.Consult;
import java.sql.ResultSet;
import javax.servlet.http.HttpSession;
import javax.swing.JDialog;
import javax.swing.JOptionPane; 

  
@WebServlet(name = "ServletLogin", urlPatterns = {"/ServletLogin"})
public class ServletLogin extends HttpServlet {
   
    ResultSet rs=null;
 private String user;
 private String password;
  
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
            try {
                
                
            if (request.getParameter("BTNlogIn")!=null)
            { 
                
                
                 user=request.getParameter("username");
                password=request.getParameter("password");
               if (user.contentEquals("")|| password.contentEquals(""))
               {
                                       
                      
                      //Shows a message with HTML customisable properties
                   String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                           + "Error Campos Vacios</div></html>";
                   JOptionPane optionpane = new JOptionPane();
                   optionpane.setMessage(msg);
                   optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                   JDialog dialog = optionpane.createDialog(null, "Message");
                   dialog.setVisible(true);
                   
                    //Redirect the page to the index
                   request.getRequestDispatcher("newjsp.jsp").forward(request, response);
                      
                      
               }
               else
               {
                   
               //references the custom library that has the global connection
                ConsultTables.Consult objUsuario2 = new ConsultTables.Consult();
               rs= objUsuario2.LogInValidation(user, password,"S_I_LaFazenda");
               rs.next();
               String Perfil= rs.getString("perfil_usuario");
                      
                    if (Perfil.contentEquals("Administrador"))
                    {
                        
                             //creates the session variable to validate the user session in the page
                            HttpSession sesionOk = request.getSession();
                            //Set the Value to the session variable
                             sesionOk.setAttribute("usuario",user);

                        
                        
                        //Shows a message with HTML customisable properties
                        String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                + "Bienvenido "+rs.getString("nombre_usuario")+"</div></html>";
                        JOptionPane optionpane = new JOptionPane();
                        optionpane.setMessage(msg);
                        optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                        JDialog dialog = optionpane.createDialog(null, "Message");
                        dialog.setVisible(true);
                         
                        
                        
                        //this line redirect the page to the next one
                       response.sendRedirect(response.encodeRedirectURL("indexAdmin.jsp"));
   
                          
                          
                    }
                    else if (Perfil.contentEquals("Empleado"))
                    {
                        
                         //Shows a message with HTML customisable properties
                        String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                + "Bienvenido "+rs.getString("nombre_usuario")+"</div></html>";
                        JOptionPane optionpane = new JOptionPane();
                        optionpane.setMessage(msg);
                        optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                        JDialog dialog = optionpane.createDialog(null, "Message");
                        dialog.setVisible(true);
                         
                        
                        
                        //this line redirect the page to the next one
                       response.sendRedirect(response.encodeRedirectURL("indexEmpleado.jsp"));
                        
                    }
                     else if (Perfil.contentEquals("Cliente"))
                    {
                       /* //Shows a message with HTML customisable properties
                        String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                + "Bienvenido "+rs.getString("nombre_usuario")+"</div></html>";
                        JOptionPane optionpane = new JOptionPane();
                        optionpane.setMessage(msg);
                        optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                        JDialog dialog = optionpane.createDialog(null, "Message");
                        dialog.setVisible(true);
                         
                        */
                         //creates the session variable to validate the user session in the page
                            HttpSession sesionOk = request.getSession();
                            //Set the Value to the session variable
                             sesionOk.setAttribute("usuario",user);
                             
                             
                        //this line redirect the page to the next one
                       response.sendRedirect(response.encodeRedirectURL("indexClient.jsp"));
                    }
                    else
                     {
                         //Shows a message with HTML customisable properties
                        String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                + "Datos Incorrectos</div></html>";
                        JOptionPane optionpane = new JOptionPane();
                        optionpane.setMessage(msg);
                        optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                        JDialog dialog = optionpane.createDialog(null, "Intente De Nuevo");
                        dialog.setVisible(true);
                         
                        
                        
                        //this line redirect the page to the next one
                       response.sendRedirect(response.encodeRedirectURL("newjsp.jsp"));
                     }
                    
                     
               }
               rs.close();
            }
            
            } catch (Exception e) { 
                
                    //Shows a message with HTML customisable properties
               String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                        + "Error: Datos Incorrectos</div></html>";
                JOptionPane optionpane = new JOptionPane();
                optionpane.setMessage(msg);
                optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                JDialog dialog = optionpane.createDialog(null, "Intente De Nuevo");
                dialog.setVisible(true);
                
                 //this line redirect the page to the index so the user can input the information again
                       response.sendRedirect(response.encodeRedirectURL("newjsp.jsp"));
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
     * Handles the HTTP
     * <code>POST</code> method.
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

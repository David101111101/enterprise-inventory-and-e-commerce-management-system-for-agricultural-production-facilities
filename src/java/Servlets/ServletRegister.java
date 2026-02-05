 
package Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.swing.JDialog;
import javax.swing.JOptionPane;
 
@WebServlet(name = "ServletRegister", urlPatterns = {"/ServletRegister"})
public class ServletRegister extends HttpServlet {

     ResultSet rs=null;
 private String Name;
 private String email;
 private int id; 
 private int phone;
 private String address;   
 private String estado;
 private String user;
 private String password;
 private String perfil;
 

    
    
    
    /**
     * Processes requests for both HTTP
     * <code>GET</code> and
     * <code>POST</code> methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
            /* TODO output your page here. You may use following sample code. */
             
            
              
            
            
            
            
             
                
            
                  Name=request.getParameter("name");
                  email=request.getParameter("email2");
                id=Integer.valueOf(request.getParameter("id")); 
                 phone=Integer.valueOf(request.getParameter("cellPhone"));
                 address=request.getParameter("address");
                 user=request.getParameter("UserName1");
                 password=request.getParameter("password2");
                  email=request.getParameter("email2");
                  estado="Activo";
                 perfil ="Cliente";
                 
                 
                 
                 JOptionPane.showMessageDialog(null,"name:"+Name+"_email_"+email+"_id_"+id+"_phone_"+address+"_user_"+user+"_pass_"+password+"_email_"+email+"");
                 
                 //references the custom library that has the global connection
                Inserts.NewInsert OBJinsert = new Inserts.NewInsert();
                    
                 
                
                 
                 
                //String with the query for the database                
                String NewUser ="insert usuario  values ('"+user+"','"+password+"','"+perfil+"','"+estado+"')";
                               
                 //INSERT NEW USUARIO:
                
                // the integer variable saves the affected records IF IS 0 then show the error message
                int CountNewUser = OBJinsert.InsertNew(NewUser,"S_I_LaFazendaWEB");

                   if (CountNewUser!=0)  ///the insercion was sussesfull 
               {
                       //String with the query for the database                
                        String newCliente ="insert into cliente values (null,'"+Name+"','"+email+"',"+id+",'bogota',"+phone+",'"+address+"','"+estado+"','"+user+"')";
                        
                         //INSERT NEW CLIENTE:
                        
                        // the integer variable saves the affected records IF IS 0 then show the error message
                      int CountNewCliente = OBJinsert.InsertNew(newCliente,"S_I_LaFazendaWEB");

                             if (CountNewCliente!=0)  ///the insercion was sussesfull 
                             {
                                 
                                 
                                 /****************************************
                                 * CREATING SESSION VARIABLE 
                                 ************************************   */    
                                 
                                 
                            //creates the session variable to validate the user session in the page
                            HttpSession sesionOk = request.getSession();
                            //Set the Value to the session variable
                             sesionOk.setAttribute("usuario",user);
                
                 
                                 //Shows a message with HTML customisable properties
                                 String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                         + "Bienvenido "+Name+"  </div></html>";
                                 JOptionPane optionpane = new JOptionPane();
                                 optionpane.setMessage(msg);
                                 optionpane.setMessageType(JOptionPane.INFORMATION_MESSAGE);
                                 JDialog dialog = optionpane.createDialog(null, "La Fazenda");
                                 dialog.setVisible(true);
                                 
                                 
                        //this line redirect the page to the next one
                       response.sendRedirect(response.encodeRedirectURL("indexClient.jsp"));
                                 
                            }
                             else
                             {
                                 
                                   //Shows a message with HTML customisable properties
                                 String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                         + "Error en la insercion Del Cliente </div></html>";
                                 JOptionPane optionpane = new JOptionPane();
                                 optionpane.setMessage(msg);
                                 optionpane.setMessageType(JOptionPane.ERROR_MESSAGE);
                                 JDialog dialog = optionpane.createDialog(null, "Intente De Nuevo");
                                 dialog.setVisible(true); 
                             }
               } 
                   else   ///Theres an error
                {
                        //Shows a message with HTML customisable properties
                         String msg = "<html><div face='Arial Black';style='font-style: normal; font-weight: bold; font-size: 14pt;'>"
                                 + "Error en la insercion Del Usuario </div></html>";
                         JOptionPane optionpane = new JOptionPane();
                         optionpane.setMessage(msg);
                         optionpane.setMessageType(JOptionPane.ERROR_MESSAGE);
                         JDialog dialog = optionpane.createDialog(null, "Intente De Nuevo");
                         dialog.setVisible(true);
                }
           
        } finally {            
            out.close();
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP
     * <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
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

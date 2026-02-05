package GlobalVariables1;

import java.sql.Date;
import java.text.SimpleDateFormat;
import javax.swing.JDialog;
import javax.swing.JOptionPane; 


public class GlobalVariables 
{

     public static String user ;
    
    //Declares the int Variable that will save the total amount of selected products
     public static int AmountArray ;
     
     //Declares the arrays for the prices and names of the products
    static  String[] SelectedProducts = new String[7];

  public  static int[] SelectedProductsPrices = new int[7];
     
     
     public void setAmountArray(int AmountArray1) {
        this.AmountArray= AmountArray1;
        
          
    }
 
 
    public int getAmountArray() {
         
        return AmountArray;
    }
    
    //Public function to set a new value into the global array
    public void setProductPriceInArray(int ArrayIndex,int ProductPrice) {
        this.SelectedProductsPrices[ArrayIndex]= ProductPrice;
    }
    
    //public function to consult an specific row of the global array of product prices
     public int getProductPriceInArray(int ArrayIndex1) 
     {
         
         return  this.SelectedProductsPrices[ArrayIndex1];
    }
    
    
     
     
     
     
      //Public function to set a new value into the global array
    public void setSelectedProductsInArray(int ArrayIndex2,String ProductName) {
        this.SelectedProducts[ArrayIndex2]= ProductName;
    }
    
    //public function to consult an specific row of the global array of product prices
     public String  getSelectedProductsInArray(int ArrayIndex13) 
     {    
         
         return  this.SelectedProducts[ArrayIndex13];
          
    }
    
     
     
     public void ClearArrays()
     {
     
              SelectedProducts = new String[7];
      SelectedProductsPrices= new int[7];
     }

    public  String getUser() {
        return user;
    }

    public  void setUser(String user1) {
        GlobalVariables.user = user1;
    }
   
     
     
     
}

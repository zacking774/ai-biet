/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import dbutils.DBUtils;
import dto.Customer;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author LOQ
 */
public class CustomerDAO {
    public Customer getCustomer(String email, String password){
        Customer result=null;
        Connection cn=null;
        try{
            //buoc 1 make connection
            cn = DBUtils.getConnection();
            if(cn!= null){
                //buoc 2 viet sql
                String sql=" select [CustomerID],FullName,Email,password,TierID,CreatedAt,Status\n"
                        + "from dbo.Customers\n"
                        + "where Email=? and password=? ";
                PreparedStatement st = cn.prepareStatement(sql);
                st.setString(1, email);
                st.setString(2, password);
                
                ResultSet table=st.executeQuery();
                
                while(table.next());
                int cusid=table.getInt("CustomerID");
                String name=table.getString("FullName");
                int tierid=table.getInt("TierID");
                Date createDate=table.getDate("CreatedAt");
                boolean status=table.getBoolean("Status");
                result=new Customer(cusid, name, email, password, createDate, status);
            }
        }catch(Exception e ){
            e.printStackTrace();
        }finally{
            try{
                //buoc 4
                if(cn!=null) cn.close();
            }catch(Exception e ){
                e.printStackTrace();
            }
        }
        return result;

    }
}

package com.tech.blog.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;


public class LikeDao {
    Connection con;
    
    public LikeDao(Connection con){
        this.con=con;
    }
    
    public boolean insertLike(int pid,int uid)
    {
        boolean f=false;
        
        try{
            String q="insert into like(pid,uid)values(?,?)";
            PreparedStatement ps=this.con.prepareStatement(q);
            
            //value set
            ps.setInt(1,pid);
            ps.setInt(2, uid);
            ps.executeUpdate();
            
            f=true;
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return f;
    }
}

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package test;

import java.sql.SQLException;

/**
 *
 * @author alunocmc
 */
public class ConnectBaseTest {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) throws SQLException,ClassNotFoundException{
        java.sql.Connection con = null;
        con = util.Conexao.getConexao();
        
        if(con == null){
            System.out.println("Erro ao conectar com o banco de dados.");
        }else {
            System.out.println("Conexao Realizada com sucesso!");
            con.close();
        }
    }
    
}


























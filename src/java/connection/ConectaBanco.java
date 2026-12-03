/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 *
 * @author Chandilene
 */
public class ConectaBanco {
    //metodo para criar e retornar conexao com banco de dados
    public static Connection conectar() throws ClassNotFoundException{
        Connection conexao = null; //inicia a variavel da conexao
        
        try{
            Class.forName("com.mysql.cj.jdbc.Driver"); //carrega o driver JDBC do mySQL
            //faz a conexao passando o endereço, a porta, nome do banco, user e senha
            conexao = DriverManager.getConnection("jdbc:mysql://localhost:3307/gestao_congregacional", "root", "");
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex); //retorna a mensagem do erro
        }
        return conexao;
    }
}

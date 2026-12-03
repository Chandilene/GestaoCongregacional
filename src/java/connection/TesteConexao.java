/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package connection;

import java.sql.Connection;

/**
 *
 * @author jaque
 */
public class TesteConexao {
     public static void main(String[] args) throws ClassNotFoundException {

        Connection conexao = ConectaBanco.conectar();

        if (conexao != null) {
            System.out.println("Conexão realizada com sucesso!");
        } else {
            System.out.println("Não foi possível conectar ao banco.");
        }
    }
}

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package util;

/**
 *
 * @author chandilene
 */
public class TesteSenha {
       public static void main(String[] args) {

        // Senha escolhida para o primeiro acesso
        String senha = "gestao9876congre";

        // Gerar o hash da senha
        String hash = SenhaUtil.gerarHash(senha);

        // Exibir o resultado no console
        System.out.println("Hash gerado:");
        System.out.println(hash);
    }
    
}

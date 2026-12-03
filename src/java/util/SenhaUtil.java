/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package util;
import java.security.MessageDigest; //lidar com hashes
import java.security.SecureRandom;//gerar numeros aleatorios criptografados
import java.security.spec.KeySpec;//informações necessarias para gerar um hash
import java.util.Base64;//converte binario em texto
import javax.crypto.SecretKeyFactory;//gera a chave criptografada
import javax.crypto.spec.PBEKeySpec;//prepara os parametros para proteção da senha
/**
 *
 * @author chandilene
 */
public class SenhaUtil {
     // Quantidade de vezes que o algoritmo será executado
    private static final int ITERACOES = 120000;

    // Tamanho da chave gerada
    private static final int TAMANHO_CHAVE = 256;

    // Tamanho do salt em bytes
    private static final int TAMANHO_SALT = 16;

    // Método para gerar o hash da senha
    public static String gerarHash(String senha) {

        try {

            // Gerar um salt aleatório
            byte[] salt = new byte[TAMANHO_SALT];

            SecureRandom random = new SecureRandom();
            random.nextBytes(salt);

            // Preparar a senha e gerar a chave
            KeySpec spec = new PBEKeySpec(
                    senha.toCharArray(),
                    salt,
                    ITERACOES,
                    TAMANHO_CHAVE
            );

            SecretKeyFactory factory = SecretKeyFactory.getInstance(
                    "PBKDF2WithHmacSHA256"
            );

            byte[] hash = factory.generateSecret(spec).getEncoded();

            // Converter salt e hash para Base64
            String saltTexto = Base64.getEncoder().encodeToString(salt);
            String hashTexto = Base64.getEncoder().encodeToString(hash);

            // Retornar os dados necessários para verificar a senha
            return ITERACOES + ":" + saltTexto + ":" + hashTexto;

        } catch (Exception ex) {

            throw new RuntimeException("Erro ao gerar hash da senha.", ex);
        }
    }

    // Método para verificar se a senha informada está correta
    public static boolean verificarSenha(String senha, String senhaArmazenada) {

        try {

            // Separar as informações armazenadas
            String[] partes = senhaArmazenada.split(":");

            int iteracoes = Integer.parseInt(partes[0]);

            byte[] salt = Base64.getDecoder().decode(partes[1]);
            byte[] hashArmazenado = Base64.getDecoder().decode(partes[2]);

            // Gerar novamente o hash da senha informada
            KeySpec spec = new PBEKeySpec(
                    senha.toCharArray(),
                    salt,
                    iteracoes,
                    TAMANHO_CHAVE
            );

            SecretKeyFactory factory = SecretKeyFactory.getInstance(
                    "PBKDF2WithHmacSHA256"
            );

            byte[] hashCalculado = factory.generateSecret(spec).getEncoded();

            // Comparar os hashes
            return MessageDigest.isEqual(hashArmazenado, hashCalculado);

        } catch (Exception ex) {

            return false;
        }
    }
    
}

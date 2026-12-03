/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;
import model.Usuario;
import connection.ConectaBanco;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.sql.SQLException;

/**
 *
 * @author chandilene
 */
public class UsuarioDAO {
    
    public Usuario buscarPorEmail(String email) {

        Connection conexao = null;

        Usuario usuario = null;

        try {

            // Abrir conexão
            conexao = ConectaBanco.conectar();

            // Comando SQL para buscar o usuário pelo e-mail
            String sql = "SELECT * FROM usuario WHERE email = ?";

            // Preparar comando
            PreparedStatement pstm = conexao.prepareStatement(sql);

            // Informar o e-mail
            pstm.setString(1, email);

            // Executar consulta
            ResultSet rs = pstm.executeQuery();

            // Verificar se encontrou algum usuário
            if (rs.next()) {

                Timestamp dataCadastro = rs.getTimestamp("data_cadastro");
                Timestamp ultimoAcesso = rs.getTimestamp("ultimo_acesso");

                usuario = new Usuario(
                    rs.getInt("id_usuario"),
                    rs.getString("nome"),
                    rs.getString("email"),
                    rs.getString("senha"),
                    rs.getString("cpf"),
                    rs.getString("telefone"),
                    rs.getString("endereco"),
                    dataCadastro != null ? dataCadastro.toLocalDateTime() : null,
                    rs.getBoolean("ativo"),
                    ultimoAcesso != null ? ultimoAcesso.toLocalDateTime() : null
                );
            }

            // Fechar resultados e comando
            rs.close();
            pstm.close();

        } catch (Exception ex) {

            System.out.println("Erro ao buscar usuário: " + ex.getMessage());

        } 

        return usuario;
    }
    
    //metodo para registrar a data e o horario que o usuario fez login no sistema
    public boolean atualizarUltimoAcesso(int idUsuario) {

        Connection conexao = null;

        try {

            // Abrir conexão
            conexao = ConectaBanco.conectar();

            // Comando SQL para atualizar a data do último acesso
            String sql = "UPDATE usuario SET ultimo_acesso = NOW() WHERE id_usuario = ?";

            // Preparar comando
            PreparedStatement pstm = conexao.prepareStatement(sql);

            // Informar o ID do usuário
            pstm.setInt(1, idUsuario);

           int resp = pstm.executeUpdate();  //Insert, Update, Delete
            pstm.close();
            
            if (resp == 1){           
                return true;
            }else{
                return false;                               
            } 

        } catch (Exception ex) {

            System.out.println("Erro ao atualizar último acesso: " + ex.getMessage());
            return false;

        }
    }

    
}

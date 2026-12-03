/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import java.sql.*;
import connection.ConectaBanco;
import model.Membro;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author chandilene
 */
public class MembroDAO {
    public boolean cadastrar(Membro membro) throws ClassNotFoundException{
        Connection conexao = null;
        
        try {
            //abrir conexao com banco de dados
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO membro (nome, cpf,rg,data_nascimento,sexo,telefone,email,endereco,"
                    + "numero,bairro,cidade,estado_civil,data_entrada,situacao)"
                    + "VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            
            //prepara o comando SQL para recebr os valores e enviar para o banco
            PreparedStatement pstm = conexao.prepareStatement(sql);
            
            //preenchendo cada valor para enviar ao banco
            pstm.setString(1, membro.getNome());
            pstm.setString(2, membro.getCpf());
            pstm.setString(3, membro.getRg());
            pstm.setDate(4, java.sql.Date.valueOf(membro.getDataNascimento()));
            pstm.setString(5, membro.getSexo());
            pstm.setString(6, membro.getTelefone());
            pstm.setString(7, membro.getEmail());
            pstm.setString(8, membro.getEndereco());
            pstm.setString(9, membro.getNumero());
            pstm.setString(10, membro.getBairro());
            pstm.setString(11, membro.getCidade());
            pstm.setString(12, membro.getEstadoCivil());
            pstm.setDate(13, java.sql.Date.valueOf(membro.getDataEntrada()));
            pstm.setString(14, membro.getSituacao());
            
            //comando para usar no Insert, Update e Delete
            pstm.executeUpdate();  
            
            //fechar a conexao com banco
            pstm.close();
            
            return true;
        }
        catch(Exception ex){
            System.out.println("Erro - SQL: " + ex.getMessage());
            ex.printStackTrace();
            
            
            return false;
        }
    }
    
    public List<Membro> listarTodos() throws ClassNotFoundException{
        List<Membro> lista = new ArrayList<>();
        
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM membro ORDER BY nome ASC";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            ResultSet rs = pstm.executeQuery();
            
            while (rs.next()){
                Membro membro = new Membro(
                rs.getInt("id_membro"),
                rs.getString("nome"),
                rs.getString("cpf"),
                rs.getString("rg"),
                rs.getDate("data_nascimento").toLocalDate(),
                rs.getString("sexo"),
                rs.getString("telefone"),
                rs.getString("email"),
                rs.getString("endereco"),
                rs.getString("numero"),
                rs.getString("bairro"),
                rs.getString("cidade"),
                rs.getString("estado_civil"),
                rs.getDate("data_entrada").toLocalDate(),
                rs.getString("situacao"));
                
                lista.add(membro);
            }
            
            rs.close();
            pstm.close();
        } catch (Exception ex) {
            System.out.println("Erro ao listar membros: " + ex.getMessage());
        ex.printStackTrace();
        }
        
        return lista;
    }
    
    public Membro buscarPorId(int idMembro) throws ClassNotFoundException{
         Connection conexao = null;
         Membro membro = null;
         
         try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM membro where id_membro= ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, idMembro); 
            ResultSet rs = pstm.executeQuery();
            
            if (rs.next()) {
            membro = new Membro(
                rs.getInt("id_membro"),
                rs.getString("nome"),
                rs.getString("cpf"),
                rs.getString("rg"),
                rs.getDate("data_nascimento").toLocalDate(),
                rs.getString("sexo"),
                rs.getString("telefone"),
                rs.getString("email"),
                rs.getString("endereco"),
                rs.getString("numero"),
                rs.getString("bairro"),
                rs.getString("cidade"),
                rs.getString("estado_civil"),
                rs.getDate("data_entrada").toLocalDate(),
                rs.getString("situacao")
            );
        }
            rs.close();
        pstm.close();
            
            
        } catch (Exception ex) {
            System.out.println("Erro ao buscar membro: " + ex.getMessage());
            ex.printStackTrace();
        }
         
         return membro;
    }
    
    public boolean editar(Membro membro) throws ClassNotFoundException{
        Connection conexao = null;
        try {
            conexao = ConectaBanco.conectar();
        
        String sql = "UPDATE membro SET "
                + "nome = ?, "
                + "cpf = ?, "
                + "rg = ?, "
                + "data_nascimento = ?, "
                + "sexo = ?, "
                + "telefone = ?, "
                + "email = ?, "
                + "endereco = ?, "
                + "numero = ?, "
                + "bairro = ?, "
                + "cidade = ?, "
                + "estado_civil = ?, "
                + "data_entrada = ?, "
                + "situacao = ? "
                + "WHERE id_membro = ?";
        
        PreparedStatement pstm = conexao.prepareStatement(sql);
        
        pstm.setString(1, membro.getNome());
        pstm.setString(2, membro.getCpf());
        pstm.setString(3, membro.getRg());
        pstm.setDate(4, java.sql.Date.valueOf(membro.getDataNascimento()));
        pstm.setString(5, membro.getSexo());
        pstm.setString(6, membro.getTelefone());
        pstm.setString(7, membro.getEmail());
        pstm.setString(8, membro.getEndereco());
        pstm.setString(9, membro.getNumero());
        pstm.setString(10, membro.getBairro());
        pstm.setString(11, membro.getCidade());
        pstm.setString(12, membro.getEstadoCivil());
        pstm.setDate(13, java.sql.Date.valueOf(membro.getDataEntrada()));
        pstm.setString(14, membro.getSituacao());
        
        // O ID do registro será atualizado
        pstm.setInt(15, membro.getIdMembro());
        
        int resultado = pstm.executeUpdate();
        
        pstm.close();
        return resultado > 0;
        } catch (Exception ex) {
            System.out.println("Erro ao editar membro: " + ex.getMessage());
            ex.printStackTrace();
            return false;
        }
        
    }
    
    public List<Membro> buscarPorNome(String nome) throws ClassNotFoundException{
        List<Membro> lista = new ArrayList<>();
        
        try {
            Connection conexao = ConectaBanco.conectar();

        // query significa: selecionar todos os registros da tabela membro onde(where) o nome esteja em alguma parte do texto(like), 
        // transformando em minuscula(lower)e trazendo o resultado por ordem alfabetica
        
        String sql = "SELECT * FROM membro WHERE LOWER(nome) LIKE LOWER(?) ORDER BY nome";

        PreparedStatement pstm = conexao.prepareStatement(sql);

        // O símbolo % serve para encontrar partes do nome
        pstm.setString(1, "%" + nome + "%");

        ResultSet rs = pstm.executeQuery();

        while (rs.next()) {

            Membro membro = new Membro(
                rs.getInt("id_membro"),
                rs.getString("nome"),
                rs.getString("cpf"),
                rs.getString("rg"),
                rs.getDate("data_nascimento").toLocalDate(),
                rs.getString("sexo"),
                rs.getString("telefone"),
                rs.getString("email"),
                rs.getString("endereco"),
                rs.getString("numero"),
                rs.getString("bairro"),
                rs.getString("cidade"),
                rs.getString("estado_civil"),
                rs.getDate("data_entrada").toLocalDate(),
                rs.getString("situacao")
            );

            lista.add(membro);
        }

        rs.close();
        pstm.close();
        conexao.close();

        } catch (Exception ex) {
            System.out.println("Erro ao buscar membro pelo nome: " + ex.getMessage());
            ex.printStackTrace();
        }
        
        return lista;
    }
    
    public boolean excluir(int idMembro) throws ClassNotFoundException{
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar();// abrir a conexão
            String sql = "DELETE FROM membro WHERE id_membro = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1,idMembro);
            int resp = pstm.executeUpdate();  //Insert, Update, Delete
            pstm.close();
            
            if (resp == 1){           
                return true;
            }else{
                return false;                               
            }
        } catch (Exception ex) {
            System.out.println("Erro ao excluir membro: " + ex);
            return false;
        }
    }
}

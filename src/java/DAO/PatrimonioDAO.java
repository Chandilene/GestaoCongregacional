/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import model.Patrimonio;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import connection.ConectaBanco;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.sql.Date;
import java.sql.Types;

/**
 *
 * @author mellissa
 */
    
public class PatrimonioDAO {

    // metodo de cadastro de um patrimonio
    public boolean cadastrar(Patrimonio patrimonio) {

        Connection conexao = null;

        try {

            // Abrir conexão com o banco
            conexao = ConectaBanco.conectar();

            // Comando SQL para inserir o patrimônio
            String sql = "INSERT INTO patrimonio "
                    + "(nome, categoria, descricao, marca, modelo, numero_serie, "
                    + "quantidade, valor_unitario, data_aquisicao, fornecedor, "
                    + "estado_conservacao, localizacao, observacoes) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            // Preparar o comando SQL
            PreparedStatement pstm = conexao.prepareStatement(sql);

            // Preencher os parâmetros do comando
            pstm.setString(1, patrimonio.getNome());
            pstm.setString(2, patrimonio.getCategoria());
            pstm.setString(3, patrimonio.getDescricao());
            pstm.setString(4, patrimonio.getMarca());
            pstm.setString(5, patrimonio.getModelo());
            pstm.setString(6, patrimonio.getNumeroSerie());
            pstm.setInt(7, patrimonio.getQuantidade());
            pstm.setBigDecimal(8, patrimonio.getValorUnitario());

            // Verificar se a data foi informada
            if (patrimonio.getDataAquisicao() != null) {
                pstm.setDate(9, Date.valueOf(patrimonio.getDataAquisicao()));
            } else {
                pstm.setNull(9, Types.DATE);
            }

            pstm.setString(10, patrimonio.getFornecedor());
            pstm.setString(11, patrimonio.getEstadoConservacao());
            pstm.setString(12, patrimonio.getLocalizacao());
            pstm.setString(13, patrimonio.getObservacoes());

            pstm.executeUpdate(); //comando para executar o insert no banco de dados
            pstm.close(); //fecha conexao com banco
            return true;

        } catch (Exception ex) {
            System.out.println("Erro ao cadastrar patrimônio: " + ex.getMessage());
            return false;

        }
    }

    // metodo para listar todos
    public List<Patrimonio> listarTodos() {

        Connection conexao = null;

        List<Patrimonio> lista = new ArrayList<>();

        try {

            // Abrir conexão
            conexao = ConectaBanco.conectar();

            // Comando SQL para buscar todos os patrimônios
            String sql = "SELECT * FROM patrimonio ORDER BY nome ASC";
            PreparedStatement pstm = conexao.prepareStatement(sql);
            
            ResultSet rs = pstm.executeQuery(); //excutar o select

            // Percorrer os resultados
            while (rs.next()) {

                //monta objeto com os valores vindos do banco de dados
                Patrimonio patrimonio = new Patrimonio(
                    rs.getInt("id_patrimonio"),
                    rs.getString("nome"),
                    rs.getString("categoria"),
                    rs.getString("descricao"),
                    rs.getString("marca"),
                    rs.getString("modelo"),
                    rs.getString("numero_serie"),
                    rs.getInt("quantidade"),
                    rs.getBigDecimal("valor_unitario"),
                    rs.getDate("data_aquisicao") != null
                            ? rs.getDate("data_aquisicao").toLocalDate() : null,
                    rs.getString("fornecedor"),
                    rs.getString("estado_conservacao"),
                    rs.getString("localizacao"),
                    rs.getString("observacoes")
            );
               //adiciona na lista cada patrimonio
                lista.add(patrimonio);
            }
            rs.close();
            pstm.close();

        } catch (Exception ex) {
            System.out.println("Erro ao listar patrimônios: " + ex.getMessage());

        } 

        return lista;
    }

    // buscar pelo id
    public Patrimonio buscarPorId(int id) {

        Connection conexao = null;

        Patrimonio patrimonio = null;

        try {

            conexao = ConectaBanco.conectar();

            // Buscar o patrimônio pelo seu código
            String sql = "SELECT * FROM patrimonio WHERE id_patrimonio = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            
            pstm.setInt(1, id);
            ResultSet rs = pstm.executeQuery(); //excutar o select

            // Verificar se encontrou o patrimônio
            if (rs.next()) {

                patrimonio = new Patrimonio(
                        rs.getInt("id_patrimonio"),
                        rs.getString("nome"),
                        rs.getString("categoria"),
                        rs.getString("descricao"),
                        rs.getString("marca"),
                        rs.getString("modelo"),
                        rs.getString("numero_serie"),
                        rs.getInt("quantidade"),
                        rs.getBigDecimal("valor_unitario"),
                        rs.getDate("data_aquisicao") != null
                                ? rs.getDate("data_aquisicao").toLocalDate() : null,
                        rs.getString("fornecedor"),
                        rs.getString("estado_conservacao"),
                        rs.getString("localizacao"),
                        rs.getString("observacoes")
                );
            }
         
            pstm.close();
            return patrimonio;

        } catch (Exception ex) {
            System.out.println("Erro ao buscar patrimônio: " + ex.getMessage());
            ex.printStackTrace();

        }

        return patrimonio;
    }

    // buscar pelo nome
    public List<Patrimonio> buscarPorNome(String nome) {

        Connection conexao = null;

        List<Patrimonio> lista = new ArrayList<>();

        try {

            conexao = ConectaBanco.conectar();

            // Buscar patrimônios que contenham o nome informado
            String sql = "SELECT * FROM patrimonio WHERE nome LIKE ? ORDER BY nome ASC";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, "%" + nome + "%");

            ResultSet rs = pstm.executeQuery(); //executa o select

            while (rs.next()) {

                Patrimonio patrimonio = new Patrimonio(
                        rs.getInt("id_patrimonio"),
                        rs.getString("nome"),
                        rs.getString("categoria"),
                        rs.getString("descricao"),
                        rs.getString("marca"),
                        rs.getString("modelo"),
                        rs.getString("numero_serie"),
                        rs.getInt("quantidade"),
                        rs.getBigDecimal("valor_unitario"),
                        rs.getDate("data_aquisicao") != null
                                ? rs.getDate("data_aquisicao").toLocalDate() : null,
                        rs.getString("fornecedor"),
                        rs.getString("estado_conservacao"),
                        rs.getString("localizacao"),
                        rs.getString("observacoes")
                );
                lista.add(patrimonio);
            }
                pstm.close();

        } catch (Exception ex) {
            System.out.println("Erro ao pesquisar patrimônio: " + ex.getMessage());
            ex.printStackTrace();

        } 

        return lista;
    }

    // MÉTODO PARA EDITAR UM PATRIMÔNIO
    public boolean editar(Patrimonio patrimonio) {

        Connection conexao = null;

        try {

            conexao = ConectaBanco.conectar();

            // Comando SQL para atualizar os dados
            String sql = "UPDATE patrimonio SET "
                    + "nome = ?, categoria = ?, descricao = ?, marca = ?, "
                    + "modelo = ?, numero_serie = ?, quantidade = ?, "
                    + "valor_unitario = ?, data_aquisicao = ?, fornecedor = ?, "
                    + "estado_conservacao = ?, localizacao = ?, observacoes = ? "
                    + "WHERE id_patrimonio = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            // Preencher os parâmetros
            pstm.setString(1, patrimonio.getNome());
            pstm.setString(2, patrimonio.getCategoria());
            pstm.setString(3, patrimonio.getDescricao());
            pstm.setString(4, patrimonio.getMarca());
            pstm.setString(5, patrimonio.getModelo());
            pstm.setString(6, patrimonio.getNumeroSerie());
            pstm.setInt(7, patrimonio.getQuantidade());
            pstm.setBigDecimal(8, patrimonio.getValorUnitario());

            if (patrimonio.getDataAquisicao() != null) {
                pstm.setDate(9, Date.valueOf(patrimonio.getDataAquisicao()));
            } else {
                pstm.setNull(9, Types.DATE);
            }

            pstm.setString(10, patrimonio.getFornecedor());
            pstm.setString(11, patrimonio.getEstadoConservacao());
            pstm.setString(12, patrimonio.getLocalizacao());
            pstm.setString(13, patrimonio.getObservacoes());

            // Informar qual patrimônio será atualizado
            pstm.setInt(14, patrimonio.getIdPatrimonio());

            // Executar o update
            int resp = pstm.executeUpdate();

            if (resp == 1){           
                return true;
            }else{
                return false;                               
            }

        } catch (Exception ex) {
            System.out.println("Erro ao editar patrimônio: " + ex.getMessage());

            return false;

        } 
    }

    // excluir um patrimonio
    public boolean excluir(int id) {

        Connection conexao = null;


        try {

            conexao = ConectaBanco.conectar();

            // Comando SQL para excluir pelo ID
            String sql = "DELETE FROM patrimonio WHERE id_patrimonio = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, id);

            // Executar a exclusão
            int resp = pstm.executeUpdate();
            pstm.close();

            if (resp == 1){           
                return true;
            }else{
                return false;                               
            }

        } catch (Exception ex) {
            System.out.println("Erro ao excluir patrimônio: " + ex.getMessage());
            return false;

        } 
    }
}



/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import connection.ConectaBanco;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Turma;
import java.time.LocalDate;
import java.time.LocalTime;

/**
 *
 * @author mellissa
 */
public class TurmaDAO {
    //metodo para cadastrar uma turma
    public boolean cadastrar(Turma turma) throws ClassNotFoundException{
        Connection conexao = null;
        try {
            conexao = ConectaBanco.conectar(); //abrir conexao
            String sql = "INSERT INTO turma "
            + "(nome, descricao, faixa_etaria, professor_id, dia_aula, "
            + "horario_inicio, horario_fim, sala, capacidade, data_inicio, ativa) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            
            pstm.setString(1, turma.getNome());
            pstm.setString(2, turma.getDescricao());
            pstm.setString(3, turma.getFaixaEtaria());
            pstm.setInt(4, turma.getProfessorId());
            pstm.setString(5, turma.getDiaAula());
            pstm.setTime(6, java.sql.Time.valueOf(turma.getHorarioInicio()));
            pstm.setTime(7, java.sql.Time.valueOf(turma.getHorarioFim()));
            pstm.setString(8, turma.getSala());
            // verificar se a capacidade foi informada, se não cadastra com nulo
            if (turma.getCapacidade() > 0) {
                pstm.setInt(9, turma.getCapacidade());
            } else {
                pstm.setNull(9, java.sql.Types.INTEGER);
            }
            pstm.setDate(10, java.sql.Date.valueOf(turma.getDataInicio()));
            pstm.setBoolean(11, turma.isAtiva());
            
            pstm.executeUpdate(); //comando para executar o insert no banco de dados
            pstm.close(); //fecha conexao com banco
            return true;
        } catch (Exception ex) {
            System.out.println("Erro ao cadastrar turma: " + ex.getMessage());
            ex.printStackTrace();
            return false;
        }

    }
    
    //metodo para buscar todas as turmas
    public List<Turma> listarTodos() {

        // Lista que armazenará as turmas encontradas no banco
        List<Turma> lista = new ArrayList<>();

        Connection conexao = null;

        try {

            conexao = ConectaBanco.conectar();

            String sql = "SELECT * FROM turma ORDER BY nome ASC";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            ResultSet rs = pstm.executeQuery();

            while (rs.next()) {

                // Vamos converter os horários e a data do banco
                LocalTime horarioInicio = rs.getTime("horario_inicio").toLocalTime();
                LocalTime horarioFim = rs.getTime("horario_fim").toLocalTime();
                LocalDate dataInicio = rs.getDate("data_inicio").toLocalDate();

                // Criando um objeto Turma com os dados encontrados
                Turma turma = new Turma(
                    rs.getInt("id_turma"),
                    rs.getString("nome"),
                    rs.getString("descricao"),
                    rs.getString("faixa_etaria"),
                    rs.getInt("professor_id"),
                    rs.getString("dia_aula"),
                    horarioInicio,
                    horarioFim,
                    rs.getString("sala"),
                    rs.getInt("capacidade"),
                    dataInicio,
                    rs.getBoolean("ativa")
                );

                // Adicionando a turma na lista
                lista.add(turma);
            }

            rs.close();
            pstm.close();
          

        } catch (Exception ex) {
            System.out.println("Erro ao listar turmas: " + ex.getMessage());
        }

        return lista;
    }
    
    // buscar turma pelo ID
    public Turma buscarPorId(int id) {
        Connection conexao = null;
        Turma turma = null;

        try {
            conexao = ConectaBanco.conectar(); // abrir conexão com banco

            // comando para selecionar a turma pelo ID
            String sql = "SELECT * FROM turma WHERE id_turma = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setInt(1, id);

            ResultSet rs = pstm.executeQuery();//excutar o select

            if (rs.next()) {

                turma = new Turma(
                    rs.getInt("id_turma"),
                    rs.getString("nome"),
                    rs.getString("descricao"),
                    rs.getString("faixa_etaria"),
                    rs.getInt("professor_id"),
                    rs.getString("dia_aula"),
                    rs.getTime("horario_inicio").toLocalTime(),
                    rs.getTime("horario_fim").toLocalTime(),
                    rs.getString("sala"),
                    rs.getInt("capacidade"),
                    rs.getDate("data_inicio").toLocalDate(),
                    rs.getBoolean("ativa")
                );
            }

            rs.close();
            pstm.close();
            conexao.close();

            return turma;

        } catch (Exception ex) {
            System.out.println("Erro ao buscar turma: " + ex.getMessage());
            ex.printStackTrace();
        }

        return turma;
    }
    
    //metodo para editar uma turma
    public boolean editar(Turma turma) throws ClassNotFoundException{
        Connection conexao = null;
        
        try {
            //abrir conexao com banco ded dados
            conexao = ConectaBanco.conectar();
            
            String sql = "UPDATE turma SET "
                + "nome = ?, "
                + "descricao = ?, "
                + "faixa_etaria = ?, "
                + "professor_id = ?, "
                + "dia_aula = ?, "
                + "horario_inicio = ?, "
                + "horario_fim = ?, "
                + "sala = ?, "
                + "capacidade = ?, "
                + "data_inicio = ?, "
                + "ativa = ? "
                + "WHERE id_turma = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            
            //preenchendo parametros do sql
            pstm.setString(1, turma.getNome());
            pstm.setString(2, turma.getDescricao());
            pstm.setString(3, turma.getFaixaEtaria());
            pstm.setInt(4, turma.getProfessorId());
            pstm.setString(5, turma.getDiaAula());
            pstm.setTime(6, java.sql.Time.valueOf(turma.getHorarioInicio()));
            pstm.setTime(7, java.sql.Time.valueOf(turma.getHorarioFim()));
            pstm.setString(8, turma.getSala());

            if (turma.getCapacidade() > 0) {
                pstm.setInt(9, turma.getCapacidade());
            } else {
                pstm.setNull(9, java.sql.Types.INTEGER);
            }

            pstm.setDate(10, java.sql.Date.valueOf(turma.getDataInicio()));
            pstm.setBoolean(11, turma.isAtiva());
            pstm.setInt(12, turma.getIdTurma());
            
            int resp = pstm.executeUpdate();  //Insert, Update, Delete
            pstm.close();
            
            if (resp == 1){           
                return true;
            }else{
                return false;                               
            } 
            
        } catch (Exception ex) {
                System.out.println("Erro - SQL: " + ex);
            
            return false;
        }
    }
    
    //metodo para ecluir uma turma
    public boolean excluir(int id) throws ClassNotFoundException {

        Connection conexao = null;

        try {

            // Abrir conexão com o banco
            conexao = ConectaBanco.conectar();

            // Comando SQL para excluir a turma
            String sql = "DELETE FROM turma WHERE id_turma = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setInt(1, id);

            int resp = pstm.executeUpdate();  //Insert, Update, Delete
            pstm.close();
            
            if (resp == 1){           
                return true;
            }else{
                return false;                               
            }  

        } catch (Exception ex) {

            System.out.println("Erro ao excluir turma: " + ex.getMessage());
            return false;
        }
    }
}

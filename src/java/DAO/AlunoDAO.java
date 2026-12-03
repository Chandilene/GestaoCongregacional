/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import connection.ConectaBanco;
import model.Aluno;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;
import java.time.LocalDate;
import java.sql.Statement;
import java.sql.ResultSet;

/**
 *
 * @author chandilene
 */
public class AlunoDAO {
    
    public boolean cadastrar(Aluno aluno) throws ClassNotFoundException{
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar(); //abrir a conexao com o banco de dados
            
            String sql = "INSERT INTO aluno "
                + "(nome, cpf, data_nascimento, telefone, email, endereco, "
                + "numero, bairro, cidade, responsavel, telefone_responsavel, "
                + "data_matricula, situacao, turma_id) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setString(1, aluno.getNome());

            // cria uma variavel para pegar o cpf do model Aluno com o get
            String cpf = aluno.getCpf();
            // verifica se o cpf é null ou com espaços vazios, e envia como null ou o numero do cpf
            pstm.setString(2, (cpf == null || cpf.trim().isEmpty()) ? null : cpf);

            // verifica se a data de nascimento não é nula, 
            // se não for transforma no formato de data que o jdbc entende.  
            // se for nula envia como null para o banco
            if (aluno.getDataNascimento() != null) {
                pstm.setDate(3, java.sql.Date.valueOf(aluno.getDataNascimento()));
            } else {
                pstm.setNull(3, Types.DATE);
            }

            pstm.setString(4, aluno.getTelefone());
            pstm.setString(5, aluno.getEmail());
            pstm.setString(6, aluno.getEndereco());
            pstm.setString(7, aluno.getNumero());
            pstm.setString(8, aluno.getBairro());
            pstm.setString(9, aluno.getCidade());
            pstm.setString(10, aluno.getResponsavel());
            pstm.setString(11, aluno.getTelefoneResponsavel());

            pstm.setDate(12, java.sql.Date.valueOf(aluno.getDataMatricula()));

            pstm.setString(13, aluno.getSituacao());

            // Turma pode ser enviada como null
            if (aluno.getTurmaId() != null) {
                pstm.setInt(14, aluno.getTurmaId());
            } else {
                pstm.setNull(14, Types.INTEGER);
            }
            pstm.executeUpdate(); //comando para executar o insert no banco de dados
            pstm.close(); //fecha conexao com banco
           
            return true;

        } catch (Exception ex) {
            System.out.println("Erro ao cadastrar aluno: " + ex.getMessage());
            ex.printStackTrace();
            return false;
        }
    }

    // metodo para listar todos os alunos
    public List<Aluno> listarTodos() {

        //lista de alunos
        List<Aluno> lista = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar(); //abrir a conexao com o banco de dados
            
            // comando sql para selecionar todos os registros em aluno ordenando por ascendente
            String sql = "SELECT * FROM aluno ORDER BY nome ASC";
            PreparedStatement pstm = conexao.prepareStatement(sql);
            
            ResultSet rs = pstm.executeQuery(); // comando para executar o SELECT no banco de dados

            while (rs.next()) {
                

                // Verifica se o aluno possui uma turma vinculada
                Object turma = rs.getObject("turma_id");
                Integer turmaId = null;

                if (turma != null) {
                    turmaId = ((Number) turma).intValue();
                }
                
                //recupera a data do banco de dados
                java.sql.Date dataNascimento = rs.getDate("data_nascimento");
                //cria uma variavel para a data que começa vazia
                LocalDate dataNasc = null;
                // Verifica se a data de nascimento não é nula
                if (dataNascimento != null) {
                    dataNasc = dataNascimento.toLocalDate();
                }
                
                //cria um objeto aluno ocm os dados do banco de dados
                Aluno aluno = new Aluno(                      
                rs.getInt("id_aluno"),
                rs.getString("nome"),
                rs.getString("cpf"),
                dataNasc, //passa a variavel para o objeto aluno
                rs.getString("telefone"),
                rs.getString("email"),
                rs.getString("endereco"),
                rs.getString("numero"),
                rs.getString("bairro"),
                rs.getString("cidade"),
                rs.getString("responsavel"),
                rs.getString("telefone_responsavel"),
                rs.getDate("data_matricula").toLocalDate(),
                rs.getString("situacao"),
                turmaId);
                
                lista.add(aluno);
            }
            
            rs.close();
            pstm.close();

        } catch (Exception ex) {
            System.out.println("Erro ao listar alunos: " + ex.getMessage());
            ex.printStackTrace();
        }

        return lista;
    }

    // buscar aluno pelo ID
    public Aluno buscarPorId(int id) {
        Connection conexao = null;
        Aluno aluno = null;

        try {
            conexao = ConectaBanco.conectar(); //abrir conexao com banco
            //comando para selecionar todos os campos onde o id_aluno seja igual ao id passado por parametro
            String sql = "SELECT * FROM aluno WHERE id_aluno = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setInt(1, id);
            ResultSet rs = pstm.executeQuery();// comando para executar o SELECT no banco de dados

            if(rs.next()){
                    // verificar se a data de nascimento é nula
                LocalDate nascimento = null;

                if (rs.getDate("data_nascimento") != null) {
                    nascimento = rs.getDate("data_nascimento").toLocalDate();
                }

                // verificar se o aluno possui turma
                Integer idTurma = null;

                if (rs.getObject("turma_id") != null) {
                    idTurma = rs.getInt("turma_id");
                }
            
                aluno = new Aluno(
                rs.getInt("id_aluno"),
                rs.getString("nome"),
                rs.getString("cpf"),
                nascimento,
                rs.getString("telefone"),
                rs.getString("email"),
                rs.getString("endereco"),
                rs.getString("numero"),
                rs.getString("bairro"),
                rs.getString("cidade"),
                rs.getString("responsavel"),
                rs.getString("telefone_responsavel"),
                rs.getDate("data_matricula").toLocalDate(),
                rs.getString("situacao"),
                idTurma);
            }
         
            pstm.close();
            
            return aluno; 

        } catch (Exception ex) {
            System.out.println("Erro ao buscar aluno: " + ex.getMessage());
            ex.printStackTrace();
        }

        return aluno;
    }

    // buscar aluno pelo nome
    public List<Aluno> buscarPorNome(String nome) {

        Connection conexao = null;
        List<Aluno> alunos = new ArrayList<>();

        try {
            conexao = ConectaBanco.conectar();

            String sql = "SELECT * FROM aluno WHERE nome LIKE ? ORDER BY nome ASC";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setString(1, "%" + nome + "%");

            ResultSet rs = pstm.executeQuery(); //executa o select

            while (rs.next()) {

                LocalDate nascimento = null;

                if (rs.getDate("data_nascimento") != null) {
                    nascimento = rs.getDate("data_nascimento").toLocalDate();
                }

                Integer idTurma = null;

                if (rs.getObject("turma_id") != null) {
                    idTurma = rs.getInt("turma_id");
                }

                Aluno aluno = new Aluno(
                    rs.getInt("id_aluno"),
                    rs.getString("nome"),
                    rs.getString("cpf"),
                    nascimento,
                    rs.getString("telefone"),
                    rs.getString("email"),
                    rs.getString("endereco"),
                    rs.getString("numero"),
                    rs.getString("bairro"),
                    rs.getString("cidade"),
                    rs.getString("responsavel"),
                    rs.getString("telefone_responsavel"),
                    rs.getDate("data_matricula").toLocalDate(),
                    rs.getString("situacao"),
                    idTurma
                );

                alunos.add(aluno);
            }

            rs.close();
            pstm.close();
            conexao.close();

        } catch (Exception ex) {
            System.out.println("Erro ao buscar aluno pelo nome: " + ex.getMessage());
            ex.printStackTrace();
        }

        return alunos;
    }

    
    // editar um aluno usando a transacao para alterar a tabela de historico de matricula no banco de dados
    public boolean editar(Aluno aluno) {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            // Inicia a transação
            conexao.setAutoCommit(false);

            // Atualiza os dados do aluno
            String sql = "UPDATE aluno SET nome = ?, cpf = ?, data_nascimento = ?, "
                    + "telefone = ?, email = ?, endereco = ?, numero = ?, bairro = ?, "
                    + "cidade = ?, responsavel = ?, telefone_responsavel = ?, "
                    + "data_matricula = ?, situacao = ?, turma_id = ? "
                    + "WHERE id_aluno = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setString(1, aluno.getNome());

            String cpf = aluno.getCpf();
            pstm.setString(2, (cpf == null || cpf.trim().isEmpty()) ? null : cpf);

            if (aluno.getDataNascimento() != null) {
                pstm.setDate(3, java.sql.Date.valueOf(aluno.getDataNascimento()));
            } else {
                pstm.setNull(3, Types.DATE);
            }

            pstm.setString(4, aluno.getTelefone());
            pstm.setString(5, aluno.getEmail());
            pstm.setString(6, aluno.getEndereco());
            pstm.setString(7, aluno.getNumero());
            pstm.setString(8, aluno.getBairro());
            pstm.setString(9, aluno.getCidade());
            pstm.setString(10, aluno.getResponsavel());
            pstm.setString(11, aluno.getTelefoneResponsavel());

            pstm.setDate(12, java.sql.Date.valueOf(aluno.getDataMatricula()));
            pstm.setString(13, aluno.getSituacao());

            if (aluno.getTurmaId() != null) {
                pstm.setInt(14, aluno.getTurmaId());
            } else {
                pstm.setNull(14, Types.INTEGER);
            }

            pstm.setInt(15, aluno.getIdAluno());

            int resultado = pstm.executeUpdate();
            pstm.close();

            // Se o aluno não foi encontrado, desfaz a operação
            if (resultado == 0) {
                conexao.rollback();
                return false;
            }

            // Registra a alteração no histórico
            String sqlHistorico = "INSERT INTO historico_matricula "
                    + "(aluno_id, turma_id, data_matricula, situacao) "
                    + "VALUES (?, ?, CURRENT_DATE, ?)";

            PreparedStatement pstmHistorico = conexao.prepareStatement(sqlHistorico);

            pstmHistorico.setInt(1, aluno.getIdAluno());

            if (aluno.getTurmaId() != null) {
                pstmHistorico.setInt(2, aluno.getTurmaId());
            } else {
                pstmHistorico.setNull(2, Types.INTEGER);
            }

            pstmHistorico.setString(3, aluno.getSituacao());

            pstmHistorico.executeUpdate();
            pstmHistorico.close();

            // Confirma as duas operações
            conexao.commit();

            conexao.close();

            return true;

        } catch (Exception ex) {
            System.out.println("Erro ao editar aluno: " + ex.getMessage());
            ex.printStackTrace();

            try {
                if (conexao != null) {
                    conexao.rollback();
                    conexao.close();
                }
            } catch (Exception erro) {
                erro.printStackTrace();
            }

            return false;
        }
    }

    // excluir aluno
    public boolean excluir(int id) {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            String sql = "DELETE FROM aluno WHERE id_aluno = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, id);

            int resultado = pstm.executeUpdate();

            pstm.close();
            conexao.close();

            return resultado > 0;

        } catch (Exception ex) {
            System.out.println("Erro ao excluir aluno: " + ex.getMessage());
            ex.printStackTrace();
            return false;
        }
    }
    
    //metodo de transacao
    public boolean cadastrarComTransacao(Aluno aluno) throws ClassNotFoundException {

        //variaveis que guardam a conexao e os comandos sql que serão usados no metodo
        Connection conexao = null;
        PreparedStatement pstmAluno = null;
        PreparedStatement pstmHistorico = null;
        ResultSet rs = null;

        try {

            conexao = ConectaBanco.conectar(); // abrir conexao com banco

            // Desativa o salvamento automático da transação
            conexao.setAutoCommit(false);
            //comando sql para inserir um aluno na tabela aluno
            String sqlAluno = "INSERT INTO aluno "
                + "(nome, cpf, data_nascimento, telefone, email, endereco, numero, "
                + "bairro, cidade, responsavel, telefone_responsavel, "
                + "data_matricula, situacao, turma_id) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            //prepara o sql e pede o id que foi gerado automaticamente no banco
            pstmAluno = conexao.prepareStatement(sqlAluno,Statement.RETURN_GENERATED_KEYS);

            //
            pstmAluno.setString(1, aluno.getNome());
            pstmAluno.setString(2, aluno.getCpf());

            //verifica a data de nascimento se foi informada no cadastro, se não cadastra nulo
            if (aluno.getDataNascimento() != null) {
                pstmAluno.setDate(3, java.sql.Date.valueOf(aluno.getDataNascimento()));
            } else {
                pstmAluno.setNull(3, java.sql.Types.DATE);
            }

            pstmAluno.setString(4, aluno.getTelefone());
            pstmAluno.setString(5, aluno.getEmail());
            pstmAluno.setString(6, aluno.getEndereco());
            pstmAluno.setString(7, aluno.getNumero());
            pstmAluno.setString(8, aluno.getBairro());
            pstmAluno.setString(9, aluno.getCidade());
            pstmAluno.setString(10, aluno.getResponsavel());
            pstmAluno.setString(11, aluno.getTelefoneResponsavel());
            pstmAluno.setDate(12, java.sql.Date.valueOf(aluno.getDataMatricula()));
            pstmAluno.setString(13, aluno.getSituacao());

            // Verifica se o aluno foi vinculado a alguma turma, se não recebe valor nulo
            if (aluno.getTurmaId() != null) {
                pstmAluno.setInt(14, aluno.getTurmaId());
            } else {
                pstmAluno.setNull(14, java.sql.Types.INTEGER);
            }

            pstmAluno.executeUpdate(); //insert no banco de dados
            
            rs = pstmAluno.getGeneratedKeys(); // recupera o id e colocar na variavel rs

            int idAluno = 0;

            if (rs.next()) {
                idAluno = rs.getInt(1);
            }
            
            if (idAluno == 0) {
                throw new Exception("Não foi possível recuperar o ID do aluno.");
            }
            
            // Comando SQL para inserir o registro no histórico de matrícula
            String sqlHistorico = "INSERT INTO historico_matricula "
                + "(aluno_id, turma_id, data_matricula, situacao) "
                + "VALUES (?, ?, ?, ?)";

            // Preparar o comando SQL
            pstmHistorico = conexao.prepareStatement(sqlHistorico);

            // Informar os dados do histórico
            pstmHistorico.setInt(1, idAluno);

            // Verificar se o aluno possui turma
            if (aluno.getTurmaId() != null) {
                pstmHistorico.setInt(2, aluno.getTurmaId());
            } else {
                pstmHistorico.setNull(2, Types.INTEGER);
            }

            pstmHistorico.setDate(3, java.sql.Date.valueOf(aluno.getDataMatricula()));
            pstmHistorico.setString(4, aluno.getSituacao());

            pstmHistorico.executeUpdate(); //insert no banco
            
            conexao.commit();// confirma que a transacao ocorreu corretamente

            return true;


        } catch (Exception ex) {

            // Desfaz as operações caso aconteça algum erro
            if (conexao != null) {
                
                try {
                    conexao.rollback();
                    System.out.println("Transação desfeita!");
                } catch (Exception erroRollback) {
                    System.out.println("Erro ao desfazer transação: " + erroRollback.getMessage());
                }
            }

            System.out.println("Erro ao cadastrar aluno: " + ex.getMessage());
            ex.printStackTrace();

            return false;

            //fecha tudo que foi usado
        } finally {

                try {

                    if (rs != null) {
                        rs.close();
                    }

                    if (pstmAluno != null) {
                        pstmAluno.close();
                    }

                    if (pstmHistorico != null) {
                        pstmHistorico.close();
                    }

                    if (conexao != null) {
                        conexao.close();
                    }

                } catch (Exception ex) {
                    System.out.println("Erro ao fechar conexão: " + ex.getMessage());
                }

            }

    }
    
        // Método para listar os alunos de uma turma específica
    public List<Aluno> listarPorTurma(int idTurma) {

        // Lista de alunos
        List<Aluno> lista = new ArrayList<>();

        Connection conexao = null;

        try {

            // Abrir conexão com o banco de dados
            conexao = ConectaBanco.conectar();

            // Comando SQL para buscar os alunos vinculados à turma
            String sql = "SELECT * FROM aluno WHERE turma_id = ? ORDER BY nome ASC";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            // Informar o ID da turma
            pstm.setInt(1, idTurma);

            ResultSet rs = pstm.executeQuery();

            // Percorrer os resultados encontrados
            while (rs.next()) {

                // Recuperar a data de nascimento
                LocalDate nascimento = null;

                if (rs.getDate("data_nascimento") != null) {
                    nascimento = rs.getDate("data_nascimento").toLocalDate();
                }

                // Recuperar o ID da turma
                Integer turmaId = null;

                if (rs.getObject("turma_id") != null) {
                    turmaId = rs.getInt("turma_id");
                }

                // Criar objeto Aluno com os dados do banco
                Aluno aluno = new Aluno(
                    rs.getInt("id_aluno"),
                    rs.getString("nome"),
                    rs.getString("cpf"),
                    nascimento,
                    rs.getString("telefone"),
                    rs.getString("email"),
                    rs.getString("endereco"),
                    rs.getString("numero"),
                    rs.getString("bairro"),
                    rs.getString("cidade"),
                    rs.getString("responsavel"),
                    rs.getString("telefone_responsavel"),
                    rs.getDate("data_matricula").toLocalDate(),
                    rs.getString("situacao"),
                    turmaId
                );

                // Adicionar aluno à lista
                lista.add(aluno);
            }

            rs.close();
            pstm.close();
            conexao.close();

        } catch (Exception ex) {

            System.out.println("Erro ao listar alunos da turma: " + ex.getMessage());
            ex.printStackTrace();
        }

        return lista;
    }
    
    // Método para listar o histórico de matrículas de um aluno
    public List<Object[]> listarHistoricoMatricula(int idAluno) {

        Connection conexao = null;
        // Lista que armazenará os registros do histórico
        List<Object[]> lista = new ArrayList<>();

        try {

            // Abrir conexão com o banco de dados
            conexao = ConectaBanco.conectar();

            // Buscar o histórico e o nome da turma correspondente
            String sql = "SELECT h.data_matricula, t.nome AS nome_turma, h.situacao "
                    + "FROM historico_matricula h "
                    + "LEFT JOIN turma t ON h.turma_id = t.id_turma "
                    + "WHERE h.aluno_id = ? "
                    + "ORDER BY h.data_matricula DESC";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            // Informar o ID do aluno
            pstm.setInt(1, idAluno);

            // Executar a consulta
            ResultSet rs = pstm.executeQuery();

            // Percorrer os registros encontrados
            while (rs.next()) {

                Object[] historico = {
                    rs.getDate("data_matricula").toLocalDate(),
                    rs.getString("nome_turma"),
                    rs.getString("situacao")
                };

                lista.add(historico);
            }

            rs.close();
            pstm.close();
            conexao.close();

        } catch (Exception ex) {

            System.out.println("Erro ao listar histórico de matrícula: " + ex.getMessage());
            ex.printStackTrace();
        }

        return lista;
    }
}

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 *
 * @author mellissa
 */
public class Turma {
    private int idTurma;
    private String nome;
    private String descricao;
    private String faixaEtaria;
    private int professorId;
    private String diaAula;
    private LocalTime horarioInicio;
    private LocalTime horarioFim;
    private String sala;
    private int capacidade;
    private LocalDate dataInicio;
    private boolean ativa;

    public Turma(int idTurma, String nome, String descricao, String faixaEtaria, int professorId, String diaAula, LocalTime horarioInicio, LocalTime horarioFim, String sala, int capacidade, LocalDate dataInicio, boolean ativa) {
        this.idTurma = idTurma;
        this.nome = nome;
        this.descricao = descricao;
        this.faixaEtaria = faixaEtaria;
        this.professorId = professorId;
        this.diaAula = diaAula;
        this.horarioInicio = horarioInicio;
        this.horarioFim = horarioFim;
        this.sala = sala;
        this.capacidade = capacidade;
        this.dataInicio = dataInicio;
        this.ativa = ativa;
    }

    public Turma(String nome, String descricao, String faixaEtaria, int professorId, String diaAula, LocalTime horarioInicio, LocalTime horarioFim, String sala, int capacidade, LocalDate dataInicio, boolean ativa) {
        this.nome = nome;
        this.descricao = descricao;
        this.faixaEtaria = faixaEtaria;
        this.professorId = professorId;
        this.diaAula = diaAula;
        this.horarioInicio = horarioInicio;
        this.horarioFim = horarioFim;
        this.sala = sala;
        this.capacidade = capacidade;
        this.dataInicio = dataInicio;
        this.ativa = ativa;
    }
    
    

    public int getIdTurma() {
        return idTurma;
    }

    public void setIdTurma(int idTurma) {
        this.idTurma = idTurma;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public String getFaixaEtaria() {
        return faixaEtaria;
    }

    public void setFaixaEtaria(String faixaEtaria) {
        this.faixaEtaria = faixaEtaria;
    }

    public int getProfessorId() {
        return professorId;
    }

    public void setProfessorId(int professorId) {
        this.professorId = professorId;
    }

    public String getDiaAula() {
        return diaAula;
    }

    public void setDiaAula(String diaAula) {
        this.diaAula = diaAula;
    }

    public LocalTime getHorarioInicio() {
        return horarioInicio;
    }

    public void setHorarioInicio(LocalTime horarioInicio) {
        this.horarioInicio = horarioInicio;
    }

    public LocalTime getHorarioFim() {
        return horarioFim;
    }

    public void setHorarioFim(LocalTime horarioFim) {
        this.horarioFim = horarioFim;
    }

    public String getSala() {
        return sala;
    }

    public void setSala(String sala) {
        this.sala = sala;
    }

    public int getCapacidade() {
        return capacidade;
    }

    public void setCapacidade(int capacidade) {
        this.capacidade = capacidade;
    }

    public LocalDate getDataInicio() {
        return dataInicio;
    }

    public void setDataInicio(LocalDate dataInicio) {
        this.dataInicio = dataInicio;
    }

    public boolean isAtiva() {
        return ativa;
    }

    public void setAtiva(boolean ativa) {
        this.ativa = ativa;
    }
    
    
}

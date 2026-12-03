/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 *
 * @author mellissa
 */
public class Patrimonio {
    private int idPatrimonio;
    private String nome;
    private String categoria;
    private String descricao;
    private String marca;
    private String modelo;
    private String numeroSerie;
    private int quantidade;
    private BigDecimal valorUnitario;
    private LocalDate dataAquisicao;
    private String fornecedor;
    private String estadoConservacao;
    private String localizacao;
    private String observacoes;

    public Patrimonio(int idPatrimonio, String nome, String categoria, String descricao, String marca, String modelo, String numeroSerie, int quantidade, BigDecimal valorUnitario, LocalDate dataAquisicao, String fornecedor, String estadoConservacao, String localizacao, String observacoes) {
        this.idPatrimonio = idPatrimonio;
        this.nome = nome;
        this.categoria = categoria;
        this.descricao = descricao;
        this.marca = marca;
        this.modelo = modelo;
        this.numeroSerie = numeroSerie;
        this.quantidade = quantidade;
        this.valorUnitario = valorUnitario;
        this.dataAquisicao = dataAquisicao;
        this.fornecedor = fornecedor;
        this.estadoConservacao = estadoConservacao;
        this.localizacao = localizacao;
        this.observacoes = observacoes;
    }

    public Patrimonio(String nome, String categoria, String descricao, String marca, String modelo, String numeroSerie, int quantidade, BigDecimal valorUnitario, LocalDate dataAquisicao, String fornecedor, String estadoConservacao, String localizacao, String observacoes) {
        this.nome = nome;
        this.categoria = categoria;
        this.descricao = descricao;
        this.marca = marca;
        this.modelo = modelo;
        this.numeroSerie = numeroSerie;
        this.quantidade = quantidade;
        this.valorUnitario = valorUnitario;
        this.dataAquisicao = dataAquisicao;
        this.fornecedor = fornecedor;
        this.estadoConservacao = estadoConservacao;
        this.localizacao = localizacao;
        this.observacoes = observacoes;
    }
    
    

    public int getIdPatrimonio() {
        return idPatrimonio;
    }

    public void setIdPatrimonio(int idPatrimonio) {
        this.idPatrimonio = idPatrimonio;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getCategoria() {
        return categoria;
    }

    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public String getMarca() {
        return marca;
    }

    public void setMarca(String marca) {
        this.marca = marca;
    }

    public String getModelo() {
        return modelo;
    }

    public void setModelo(String modelo) {
        this.modelo = modelo;
    }

    public String getNumeroSerie() {
        return numeroSerie;
    }

    public void setNumeroSerie(String numeroSerie) {
        this.numeroSerie = numeroSerie;
    }

    public int getQuantidade() {
        return quantidade;
    }

    public void setQuantidade(int quantidade) {
        this.quantidade = quantidade;
    }

    public BigDecimal getValorUnitario() {
        return valorUnitario;
    }

    public void setValorUnitario(BigDecimal valorUnitario) {
        this.valorUnitario = valorUnitario;
    }

    public LocalDate getDataAquisicao() {
        return dataAquisicao;
    }

    public void setDataAquisicao(LocalDate dataAquisicao) {
        this.dataAquisicao = dataAquisicao;
    }

    public String getFornecedor() {
        return fornecedor;
    }

    public void setFornecedor(String fornecedor) {
        this.fornecedor = fornecedor;
    }

    public String getEstadoConservacao() {
        return estadoConservacao;
    }

    public void setEstadoConservacao(String estadoConservacao) {
        this.estadoConservacao = estadoConservacao;
    }

    public String getLocalizacao() {
        return localizacao;
    }

    public void setLocalizacao(String localizacao) {
        this.localizacao = localizacao;
    }

    public String getObservacoes() {
        return observacoes;
    }

    public void setObservacoes(String observacoes) {
        this.observacoes = observacoes;
    }
    
    
}

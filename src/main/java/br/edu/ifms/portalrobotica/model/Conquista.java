package br.edu.ifms.portalrobotica.model;
import java.time.LocalDate;
public class Conquista  {
    private Long id,atividadeId;
    private String titulo,descricao;
    private LocalDate data;
    public Long getId() {
        return id;
    }
    public void setId(Long v) {
        id=v;
    }
    public Long getAtividadeId() {
        return atividadeId;
    }
    public void setAtividadeId(Long v) {
        atividadeId=v;
    }
    public String getTitulo() {
        return titulo;
    }
    public void setTitulo(String v) {
        titulo=v;
    }
    public String getDescricao() {
        return descricao;
    }
    public void setDescricao(String v) {
        descricao=v;
    }
    public LocalDate getData() {
        return data;
    }
    public void setData(LocalDate v) {
        data=v;
    }
}

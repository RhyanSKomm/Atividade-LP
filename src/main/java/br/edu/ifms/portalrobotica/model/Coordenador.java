package br.edu.ifms.portalrobotica.model;
public class Coordenador  {
    private Long id;
    private String nome;
    private String minibio;
    private String foto;
    private String email;
    private String senhaHash;
    private boolean ativo = true;
    public Long getId()  {
        return id;
    }
    public void setId(Long valor)  {
        id = valor;
    }
    public String getNome()  {
        return nome;
    }
    public void setNome(String valor)  {
        nome = valor;
    }
    public String getMinibio()  {
        return minibio;
    }
    public void setMinibio(String valor)  {
        minibio = valor;
    }
    public String getFoto()  {
        return foto;
    }
    public void setFoto(String valor)  {
        foto = valor;
    }
    public String getEmail()  {
        return email;
    }
    public void setEmail(String valor)  {
        email = valor;
    }
    public String getSenhaHash()  {
        return senhaHash;
    }
    public void setSenhaHash(String valor)  {
        senhaHash = valor;
    }
    public boolean isAtivo()  {
        return ativo;
    }
    public void setAtivo(boolean valor)  {
        ativo = valor;
    }
}

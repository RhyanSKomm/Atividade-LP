package br.edu.ifms.portalrobotica.dao;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import br.edu.ifms.portalrobotica.dao.util.Conexao;
import br.edu.ifms.portalrobotica.model.Estudante;
public class EstudanteDAO  {
    public List<Estudante> listar() throws SQLException, NamingException  {
        List<Estudante> lista = new ArrayList<>();
        try (Connection c = Conexao.getConnection(); PreparedStatement s = c.prepareStatement("SELECT * FROM estudante ORDER BY nome"); ResultSet r = s.executeQuery())  {
            while (r.next()) lista.add(criar(r));
        }
        return lista;
    }
    public Estudante buscarPorId(Long id) throws SQLException, NamingException  {
        try (Connection c = Conexao.getConnection(); PreparedStatement s = c.prepareStatement("SELECT * FROM estudante WHERE id=?"))  {
            s.setLong(1,id);
            try (ResultSet r=s.executeQuery())  {
                return r.next()?criar(r):null;
            }
        }
    }
    public Estudante buscarPorEmail(String email) throws SQLException, NamingException  {
        if (email == null) return null;
        try (Connection c = Conexao.getConnection(); PreparedStatement s = c.prepareStatement("SELECT * FROM estudante WHERE lower(btrim(email))=lower(btrim(?))"))  {
            s.setString(1,email);
            try (ResultSet r=s.executeQuery())  {
                return r.next()?criar(r):null;
            }
        }
    }
    public void inserir(Estudante p) throws SQLException, NamingException  {
        try (Connection c=Conexao.getConnection(); PreparedStatement s=c.prepareStatement("INSERT INTO estudante(nome,minibio,foto,email,senha_hash,ativo) VALUES(?,?,?,?,?,?)"))  {
            dados(s,p);
            s.setString(5,p.getSenhaHash());
            s.setBoolean(6,p.isAtivo());
            s.executeUpdate();
        }
    }
    public void atualizar(Estudante p) throws SQLException, NamingException  {
        try (Connection c=Conexao.getConnection(); PreparedStatement s=c.prepareStatement("UPDATE estudante SET nome=?,minibio=?,foto=?,email=?,ativo=? WHERE id=?"))  {
            dados(s,p);
            s.setBoolean(5,p.isAtivo());
            s.setLong(6,p.getId());
            if(s.executeUpdate()!=1) throw new SQLException("Registro inexistente");
        }
    }
    public boolean alterarSenha(Long id,String anterior,String nova) throws SQLException, NamingException  {
        try(Connection c=Conexao.getConnection(); PreparedStatement s=c.prepareStatement("UPDATE estudante SET senha_hash=? WHERE id=? AND senha_hash=? AND ativo=true"))  {
            s.setString(1,nova);
            s.setLong(2,id);
            s.setString(3,anterior);
            return s.executeUpdate()==1;
        }
    }
    private void dados(PreparedStatement s,Estudante p) throws SQLException  {
        s.setString(1,p.getNome());
        s.setString(2,p.getMinibio());
        s.setString(3,p.getFoto());
        s.setString(4,p.getEmail().trim());
    }
    private Estudante criar(ResultSet r) throws SQLException  {
        Estudante p=new Estudante();
        p.setId(r.getLong("id"));
        p.setNome(r.getString("nome"));
        p.setMinibio(r.getString("minibio"));
        p.setFoto(r.getString("foto"));
        p.setEmail(r.getString("email"));
        p.setSenhaHash(r.getString("senha_hash"));
        p.setAtivo(r.getBoolean("ativo"));
        return p;
    }
}

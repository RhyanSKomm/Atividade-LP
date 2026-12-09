package br.edu.ifms.portalrobotica.dao;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import br.edu.ifms.portalrobotica.dao.util.Conexao;
import br.edu.ifms.portalrobotica.model.Conquista;
public class ConquistaDAO  {
    public List<Conquista> listarPorAtividade(Long id)throws SQLException,NamingException  {
        List<Conquista> lista=new ArrayList<>();
        try(Connection c=Conexao.getConnection();PreparedStatement s=c.prepareStatement("SELECT * FROM conquista WHERE atividade_id=? ORDER BY data NULLS LAST,id")) {
            s.setLong(1,id);
            try(ResultSet r=s.executeQuery()) {
                while(r.next())lista.add(criar(r));
            }
        }
        return lista;
    }
    public Conquista buscarPorId(Long id)throws SQLException,NamingException  {
        try(Connection c=Conexao.getConnection();PreparedStatement s=c.prepareStatement("SELECT * FROM conquista WHERE id=?")) {
            s.setLong(1,id);
            try(ResultSet r=s.executeQuery()) {
                return r.next()?criar(r):null;
            }
        }
    }
    public void salvar(Conquista p)throws SQLException,NamingException  {
        String sql=p.getId()==null?"INSERT INTO conquista(titulo,data,descricao,atividade_id) VALUES(?,?,?,?)":"UPDATE conquista SET titulo=?,data=?,descricao=?,atividade_id=? WHERE id=?";
        try(Connection c=Conexao.getConnection();PreparedStatement s=c.prepareStatement(sql)) {
            s.setString(1,p.getTitulo());
            s.setObject(2,p.getData(),Types.DATE);
            s.setString(3,p.getDescricao());
            s.setLong(4,p.getAtividadeId());
            if(p.getId()!=null)s.setLong(5,p.getId());
            if(s.executeUpdate()!=1)throw new SQLException("Conquista inexistente");
        }
    }
    public void excluir(Long id)throws SQLException,NamingException {
        try(Connection c=Conexao.getConnection();PreparedStatement s=c.prepareStatement("DELETE FROM conquista WHERE id=?")) {
            s.setLong(1,id);
            s.executeUpdate();
        }
    }
    private Conquista criar(ResultSet r)throws SQLException {
        Conquista p=new Conquista();
        p.setId(r.getLong("id"));
        p.setAtividadeId(r.getLong("atividade_id"));
        p.setTitulo(r.getString("titulo"));
        p.setDescricao(r.getString("descricao"));
        p.setData(r.getObject("data",java.time.LocalDate.class));
        return p;
    }
}

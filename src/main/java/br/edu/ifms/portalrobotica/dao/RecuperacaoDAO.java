package br.edu.ifms.portalrobotica.dao;
import java.sql.*;
import java.util.*;
import java.security.*;
import java.nio.charset.StandardCharsets;
import javax.naming.NamingException;
import br.edu.ifms.portalrobotica.dao.util.Conexao;
public class RecuperacaoDAO  {
    public static String tabela(String tipo)  {
        if("estudante".equals(tipo))return "estudante";
        if("coordenador".equals(tipo))return "coordenador";
        throw new IllegalArgumentException("Tipo invalido");
    }
    public static String hash(String token)  {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(token.getBytes(StandardCharsets.UTF_8)));
        }catch(NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }
    public String criar(String tipo,Long id) throws SQLException,NamingException  {
        String tabela=tabela(tipo),coluna=tabela+"_id";
        byte[] bytes=new byte[32];
        new SecureRandom().nextBytes(bytes);
        String token=Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
        try(Connection c=Conexao.getConnection())  {
            c.setAutoCommit(false);
            try  {
                try(PreparedStatement s=c.prepareStatement("SELECT id FROM "+tabela+" WHERE id=? AND ativo=true FOR UPDATE")) {
                    s.setLong(1,id);
                    try(ResultSet r=s.executeQuery()) {
                        if(!r.next()) {
                            c.rollback();
                            return null;
                        }
                    }
                }
                try(PreparedStatement s=c.prepareStatement("SELECT 1 FROM redefinicao_senha WHERE "+coluna+"=? AND criado_em>now()-interval '1 minute'")) {
                    s.setLong(1,id);
                    try(ResultSet r=s.executeQuery()) {
                        if(r.next()) {
                            c.rollback();
                            return null;
                        }
                    }
                }
                try(PreparedStatement s=c.prepareStatement("UPDATE redefinicao_senha SET usado_em=now() WHERE "+coluna+"=? AND usado_em IS NULL")) {
                    s.setLong(1,id);
                    s.executeUpdate();
                }
                try(PreparedStatement s=c.prepareStatement("INSERT INTO redefinicao_senha(token_hash,"+coluna+",senha_origem,expira_em) SELECT ?,id,senha_hash,now()+interval '15 minutes' FROM "+tabela+" WHERE id=?")) {
                    s.setString(1,hash(token));
                    s.setLong(2,id);
                    s.executeUpdate();
                }
                c.commit();
                return token;
            } catch(SQLException|RuntimeException e) {
                c.rollback();
                throw e;
            }
        }
    }
    public boolean valida(String token) throws SQLException,NamingException  {
        if(token==null||!token.matches("[A-Za-z0-9_-]{43}"))return false;
        try(Connection c=Conexao.getConnection();PreparedStatement s=c.prepareStatement("SELECT 1 FROM redefinicao_senha t LEFT JOIN estudante e ON e.id=t.estudante_id LEFT JOIN coordenador c ON c.id=t.coordenador_id WHERE token_hash=? AND usado_em IS NULL AND expira_em>now() AND ((e.ativo AND e.senha_hash=t.senha_origem) OR (c.ativo AND c.senha_hash=t.senha_origem))")) {
            s.setString(1,hash(token));
            try(ResultSet r=s.executeQuery()) {
                return r.next();
            }
        }
    }
    public boolean consumir(String token,String novoHash) throws SQLException,NamingException  {
        if(token==null||!token.matches("[A-Za-z0-9_-]{43}"))return false;
        try(Connection c=Conexao.getConnection())  {
            c.setAutoCommit(false);
            try  {
                Long id;
                String tabela,anterior;
                try(PreparedStatement s=c.prepareStatement("SELECT * FROM redefinicao_senha WHERE token_hash=? AND usado_em IS NULL AND expira_em>now() FOR UPDATE"))  {
                    s.setString(1,hash(token));
                    try(ResultSet r=s.executeQuery()) {
                        if(!r.next()) {
                            c.rollback();
                            return false;
                        }
                        id=r.getObject("estudante_id",Long.class);
                        tabela=id==null?"coordenador":"estudante";
                        if(id==null)id=r.getObject("coordenador_id",Long.class);
                        anterior=r.getString("senha_origem");
                    }
                }
                try(PreparedStatement s=c.prepareStatement("UPDATE "+tabela+" SET senha_hash=? WHERE id=? AND ativo=true AND senha_hash=?")) {
                    s.setString(1,novoHash);
                    s.setLong(2,id);
                    s.setString(3,anterior);
                    if(s.executeUpdate()!=1) {
                        c.rollback();
                        return false;
                    }
                }
                try(PreparedStatement s=c.prepareStatement("UPDATE redefinicao_senha SET usado_em=now() WHERE token_hash=?")) {
                    s.setString(1,hash(token));
                    s.executeUpdate();
                }
                c.commit();
                return true;
            }catch(SQLException|RuntimeException e) {
                c.rollback();
                throw e;
            }
        }
    }
}

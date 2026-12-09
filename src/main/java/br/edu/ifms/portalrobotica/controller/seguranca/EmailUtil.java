package br.edu.ifms.portalrobotica.controller.seguranca;
import java.util.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import javax.mail.*;
import javax.mail.internet.*;
public class EmailUtil  {
    private static String config(Properties p,String chave,String padrao) {
        String v=System.getenv(chave);
        return v==null?p.getProperty(chave,padrao):v;
    }
    public static void enviar(String destino,String token,ResourceBundle mensagens) throws Exception  {
        Properties config=new Properties();
        try(InputStream in=EmailUtil.class.getResourceAsStream("/email.properties")) {
            if(in!=null)config.load(in);
        }
        Properties p=new Properties();
        p.setProperty("mail.smtp.host",config(config,"SMTP_HOST","127.0.0.1"));
        p.setProperty("mail.smtp.port",config(config,"SMTP_PORT","1025"));
        p.setProperty("mail.smtp.connectiontimeout","5000");
        p.setProperty("mail.smtp.timeout","5000");
        p.setProperty("mail.smtp.writetimeout","5000");
        p.setProperty("mail.smtp.starttls.enable",config(config,"SMTP_TLS","false"));
        String usuario=config(config,"SMTP_USER","");
        p.setProperty("mail.smtp.auth",String.valueOf(!usuario.isBlank()));
        Session sessao=Session.getInstance(p,new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(usuario,config(config,"SMTP_PASSWORD",""));
            }
        });
        MimeMessage mensagem=new MimeMessage(sessao);
        mensagem.setFrom(new InternetAddress(config(config,"SMTP_FROM","portal@ifms.test")));
        mensagem.setRecipient(Message.RecipientType.TO,new InternetAddress(destino));
        String base=config(config,"APP_BASE_URL","http://localhost:8080/portal-robotica");
        mensagem.setSubject(mensagens.getString("n2.emailAssunto"),"UTF-8");
        mensagem.setText(mensagens.getString("n2.emailCorpo")+"\n\n"+base.replaceAll("/+$","")+"/redefinir-senha?token="+token,"UTF-8");
        Transport.send(mensagem);
    }
}

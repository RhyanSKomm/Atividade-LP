package br.edu.ifms.portalrobotica.controller.seguranca;
import at.favre.lib.crypto.bcrypt.BCrypt;
public class SenhaUtil  {
    public static boolean confere(String senha,String hash)  {
        if(senha==null||hash==null) return false;
        try  {
            return verificar(senha,hash);
        } catch(IllegalArgumentException e) {
            return false;
        }
    }
    public static boolean valida(String senha)  {
        return senha != null && senha.length() >= 8 && senha.getBytes(java.nio.charset.StandardCharsets.UTF_8).length <= 72;
    }
    public static boolean emailValido(String email)  {
        return email != null && email.length() <= 254 && email.trim().matches("[^\\s@]+@[^\\s@]+\\.[^\\s@]+");
    }
    public static void main(String[] args)  {
        java.io.Console console=System.console();
        String senha=console==null?new java.util.Scanner(System.in).nextLine():new String(console.readPassword("Senha inicial: "));
        if(!valida(senha)) throw new IllegalArgumentException("Use 8 caracteres ou mais, ate 72 bytes UTF-8");
        System.out.println(gerarHash(senha));
    }
    private static final int CUSTO = 12;
    public static String gerarHash(String senha)  {
        return BCrypt.withDefaults() .hashToString(CUSTO, senha.toCharArray());
    }
    public static boolean verificar(String senha, String hashArmazenado)  {
        return BCrypt.verifyer() .verify(senha.toCharArray(), hashArmazenado) .verified;
    }
}

package util;

import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class PasswordUtil {

    public static String hasher(String motDePasse) {
        try {
            if (motDePasse == null || motDePasse.isEmpty()) return null;
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(motDePasse.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (UnsupportedEncodingException | NoSuchAlgorithmException e) {
            throw new RuntimeException("Erreur hashage : " + e.getMessage());
        }
    }

    public static boolean verifier(String motDePasse, String hash) {
        if (motDePasse == null || hash == null) return false;
        return hasher(motDePasse).equals(hash);
    }
}

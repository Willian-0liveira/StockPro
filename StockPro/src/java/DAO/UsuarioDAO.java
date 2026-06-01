package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import model.Usuario;
import util.Conexao;

public class UsuarioDAO {

    public Usuario login(String email, String senha) throws ClassNotFoundException, SQLException {

        Connection con = Conexao.getConexao();

        String sql = "SELECT * FROM usuario WHERE email = ? AND senha = ?";
        PreparedStatement stmt = con.prepareStatement(sql);
        stmt.setString(1, email);
        stmt.setString(2, senha);

        ResultSet rs = stmt.executeQuery();

        Usuario u = null;

        if (rs.next()) {
            u = new Usuario();
            u.setId(rs.getInt("id"));
            u.setNome(rs.getString("nome"));
            u.setEmail(rs.getString("email"));
            u.setSenha(rs.getString("senha"));
        }

        rs.close();
        stmt.close();
        con.close();

        return u;
    }
}
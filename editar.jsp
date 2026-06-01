package DAO;



import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Produto;
import util.Conexao;

public class ProdutoDAO {

    public void cadastrar(Produto p) throws ClassNotFoundException, SQLException {
        Connection con = util.Conexao.getConexao();
        PreparedStatement query = con.prepareStatement("INSERT INTO produto (nome,descricao, preco, qtd_estoque,categoria,peso,imagem_url,status) values (?,?,?,?,?,?,?,?)");
        query.setString(1, p.getNome());
        query.setString(2, p.getDescricao());
        query.setFloat(3, p.getPreco());
        query.setInt(4, p.getQtd_estoque());
        query.setString(5, p.getCategoria());
        query.setFloat(6, p.getPeso());
        query.setString(7, p.getImagem_url());
        query.setString(8, p.getStatus());
        query.execute();
        con.close();
    }

    public void deletar(Produto p) throws ClassNotFoundException, SQLException {
        Connection con = util.Conexao.getConexao();
        PreparedStatement query = con.prepareStatement("DELETE from produto where id = ?");
        query.setInt(1, p.getId());
        query.execute();
        con.close();
    }

    public void atualizar(Produto p) throws ClassNotFoundException, SQLException {
        Connection con = util.Conexao.getConexao();
        PreparedStatement query = con.prepareStatement("UPDATE produto SET nome = ?, descricao = ?, preco = ?, qtd_estoque = ?, categoria = ?, peso = ?, imagem_url = ?,status = ? WHERE id = ?");
        query.setString(1, p.getNome());
        query.setString(2, p.getDescricao());
        query.setFloat(3, p.getPreco());
        query.setInt(4, p.getQtd_estoque());
        query.setString(5, p.getCategoria());
        query.setFloat(6, p.getPeso());
        query.setString(7, p.getImagem_url());
        query.setString(8, p.getStatus());
        query.setInt(9, p.getId());
        query.execute();
        con.close();
    }

    public Produto consultarPorId(Produto p) throws ClassNotFoundException, SQLException {
        Connection con = util.Conexao.getConexao();
        PreparedStatement query = con.prepareStatement("SELECT * FROM produto where id= ?");
        query.setInt(1, p.getId());
        ResultSet rs = query.executeQuery();
        Produto prod = new Produto();
        if (rs.next()) {
            prod.setId(rs.getInt("id"));
            prod.setNome(rs.getString("nome"));
            prod.setDescricao(rs.getString("descricao"));
            prod.setPreco(rs.getFloat("preco"));
            prod.setQtd_estoque(rs.getInt("qtd_estoque"));
            prod.setCategoria(rs.getString("categoria"));
            prod.setPeso(rs.getFloat("peso"));
            prod.setImagem_url(rs.getString("imagem_url"));
            prod.setData_cadastro(rs.getString("data_cadastro"));
            prod.setStatus(rs.getString("status"));
        }
        return prod;
    }

    public List<Produto> consultarTodos() throws ClassNotFoundException, SQLException {
        Connection con = util.Conexao.getConexao();
        PreparedStatement query = con.prepareStatement("SELECT * FROM produto");
        ResultSet rs = query.executeQuery();

        List<Produto> lprod = new ArrayList<Produto>();
        while (rs.next()) {
            Produto prod = new Produto();
            prod.setId(rs.getInt("id"));
            prod.setNome(rs.getString("nome"));
            prod.setDescricao(rs.getString("descricao"));
            prod.setPreco(rs.getFloat("preco"));
            prod.setQtd_estoque(rs.getInt("qtd_estoque"));
            prod.setCategoria(rs.getString("categoria"));
            prod.setPeso(rs.getFloat("peso"));
            prod.setImagem_url(rs.getString("imagem_url"));
            prod.setData_cadastro(rs.getString("data_cadastro"));
            prod.setStatus(rs.getString("status"));
            lprod.add(prod);
        }
        return lprod;
    }

}

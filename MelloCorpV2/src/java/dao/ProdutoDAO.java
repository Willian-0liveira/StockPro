package dao;

import model.Produto;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProdutoDAO {

    public void inserir(Produto p) throws SQLException {
        String sql = "INSERT INTO produto (nome, descricao, preco, quantidade_estoque, categoria, marca, codigo_barras, peso_kg, data_cadastro, ativo) VALUES (?,?,?,?,?,?,?,?,?,?)";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getNome());
            ps.setString(2, p.getDescricao());
            ps.setBigDecimal(3, p.getPreco());
            ps.setInt(4, p.getQuantidadeEstoque());
            ps.setString(5, p.getCategoria());
            ps.setString(6, p.getMarca());
            ps.setString(7, p.getCodigoBarras());
            ps.setBigDecimal(8, p.getPesoKg());
            ps.setDate(9, Date.valueOf(p.getDataCadastro()));
            ps.setBoolean(10, p.isAtivo());
            ps.executeUpdate();
        }
    }

    public void atualizar(Produto p) throws SQLException {
        String sql = "UPDATE produto SET nome=?, descricao=?, preco=?, quantidade_estoque=?, categoria=?, marca=?, codigo_barras=?, peso_kg=?, data_cadastro=?, ativo=? WHERE id=?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getNome());
            ps.setString(2, p.getDescricao());
            ps.setBigDecimal(3, p.getPreco());
            ps.setInt(4, p.getQuantidadeEstoque());
            ps.setString(5, p.getCategoria());
            ps.setString(6, p.getMarca());
            ps.setString(7, p.getCodigoBarras());
            ps.setBigDecimal(8, p.getPesoKg());
            ps.setDate(9, Date.valueOf(p.getDataCadastro()));
            ps.setBoolean(10, p.isAtivo());
            ps.setInt(11, p.getId());
            ps.executeUpdate();
        }
    }

    public void deletar(int id) throws SQLException {
        String sql = "DELETE FROM produto WHERE id=?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    public Produto buscarPorId(int id) throws SQLException {
        String sql = "SELECT * FROM produto WHERE id=?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapear(rs);
        }
        return null;
    }

    public List<Produto> buscarTodos() throws SQLException {
        List<Produto> lista = new ArrayList<>();
        String sql = "SELECT * FROM produto";
        try (Connection con = ConnectionFactory.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) lista.add(mapear(rs));
        }
        return lista;
    }

    private Produto mapear(ResultSet rs) throws SQLException {
        Produto p = new Produto();
        p.setId(rs.getInt("id"));
        p.setNome(rs.getString("nome"));
        p.setDescricao(rs.getString("descricao"));
        p.setPreco(rs.getBigDecimal("preco"));
        p.setQuantidadeEstoque(rs.getInt("quantidade_estoque"));
        p.setCategoria(rs.getString("categoria"));
        p.setMarca(rs.getString("marca"));
        p.setCodigoBarras(rs.getString("codigo_barras"));
        p.setPesoKg(rs.getBigDecimal("peso_kg"));
        p.setDataCadastro(rs.getDate("data_cadastro").toLocalDate());
        p.setAtivo(rs.getBoolean("ativo"));
        return p;
    }
}
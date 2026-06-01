/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import DAO.ProdutoDAO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Produto;

/**
 *
 * @author Micro
 */
@WebServlet(name = "controleProduto", urlPatterns = {"/controleProduto"})
public class controleProduto extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        response.setContentType("text/html;charset=UTF-8");

        String op = request.getParameter("op");
        ProdutoDAO pdao = new ProdutoDAO();
        Produto p = new Produto();

        if ("CADASTRAR".equals(op)) {
            String nome = request.getParameter("input_nome");
            String descricao = request.getParameter("input_descricao");
            float preco = Float.parseFloat(request.getParameter("input_preco"));
            int qtd_estoque = Integer.parseInt(request.getParameter("input_qtd_estoque"));
            String categoria = request.getParameter("input_categoria");
            float peso = Float.parseFloat(request.getParameter("input_peso"));
            String imagem_url = request.getParameter("input_imagem_url");
            if (imagem_url == null || imagem_url.trim().isEmpty()) {
                imagem_url = "placeholder.png";
            }
            String status = request.getParameter("input_status");

            p.setNome(nome);
            p.setDescricao(descricao);
            p.setPreco(preco);
            p.setQtd_estoque(qtd_estoque);
            p.setCategoria(categoria);
            p.setPeso(peso);
            p.setImagem_url(imagem_url);
            p.setStatus(status);

            String msg = "Cadastrar";
            try {
                pdao.cadastrar(p);
                System.out.println("Cadastrado com sucesso!!");
                request.setAttribute("message", msg);
                request.getRequestDispatcher("index.jsp").forward(request, response);
            } catch (ClassNotFoundException | SQLException ex) {
                System.out.println("Erro ClassNotFound: " + ex.getMessage());
                request.setAttribute("message", msg);
                request.getRequestDispatcher("erro.jsp").forward(request, response);
            }

        } else if ("DELETAR".equals(op)) {
            int id = Integer.parseInt(request.getParameter("input_id"));
            p.setId(id);
            String msg = "Deletar";
            try {
                pdao.deletar(p);
                request.setAttribute("message", msg);
                request.getRequestDispatcher("index.jsp").forward(request, response);
            } catch (ClassNotFoundException | SQLException ex) {
                System.out.println("Erro ClassNotFound: " + ex.getMessage());
                request.setAttribute("message", msg);
                request.getRequestDispatcher("erro.jsp").forward(request, response);
            }
        } else if ("ATUALIZAR".equals(op)) {
            String origem = request.getParameter("origem");

            // Veio do botão de editar da tabela → busca o produto e abre tela de edição
            if ("editar".equals(origem)) {
                int id = Integer.parseInt(request.getParameter("input_id"));
                p.setId(id);
                try {
                    Produto prod = pdao.consultarPorId(p);
                    request.setAttribute("p", prod);
                    request.getRequestDispatcher("editar.jsp").forward(request, response);
                } catch (ClassNotFoundException | SQLException ex) {
                    request.setAttribute("message", "Atualizar");
                    request.getRequestDispatcher("erro.jsp").forward(request, response);
                }

            } else {
                int id = Integer.parseInt(request.getParameter("input_id"));
                String nome = request.getParameter("input_nome");
                String descricao = request.getParameter("input_descricao");
                float preco = Float.parseFloat(request.getParameter("input_preco"));
                int qtd_estoque = Integer.parseInt(request.getParameter("input_qtd_estoque"));
                String categoria = request.getParameter("input_categoria");
                float peso = Float.parseFloat(request.getParameter("input_peso"));
                String imagem_url = request.getParameter("input_imagem_url");
                String status = request.getParameter("input_status");

                p.setId(id);
                p.setNome(nome);
                p.setDescricao(descricao);
                p.setPreco(preco);
                p.setQtd_estoque(qtd_estoque);
                p.setCategoria(categoria);
                p.setPeso(peso);
                p.setImagem_url(imagem_url);
                p.setStatus(status);

                String msg = "Atualizar";
                try {
                    pdao.atualizar(p);
                    request.setAttribute("message", msg);
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                } catch (ClassNotFoundException | SQLException ex) {
                    request.setAttribute("message", msg);
                    request.getRequestDispatcher("erro.jsp").forward(request, response);

                }
            }
        } else if ("CONSULTAR ID".equals(op)) {
            int id = Integer.parseInt(request.getParameter("input_id"));
            p.setId(id);
            try {
                Produto prod = pdao.consultarPorId(p);
                request.setAttribute("p", prod);
                request.getRequestDispatcher("index.jsp").forward(request, response);
            } catch (ClassNotFoundException | SQLException ex) {
                request.setAttribute("message", "Consultar Por ID");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        } else if ("CONSULTAR TODOS".equals(op)) {
            try {
                List<Produto> lprod = pdao.consultarTodos();
                request.setAttribute("lprod", lprod);
                request.getRequestDispatcher("index.jsp").forward(request, response);
            } catch (ClassNotFoundException | SQLException ex) {
                request.setAttribute("message", "Consultar Todos");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(controleProduto.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(controleProduto.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}

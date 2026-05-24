package controller;

import dao.ProdutoDAO;
import model.Produto;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/produto")
public class ProdutoServlet extends HttpServlet {

    private ProdutoDAO dao = new ProdutoDAO();

    // ── Verifica se a requisição quer JSON ──────────────────
    private boolean isJson(HttpServletRequest req) {
        return "json".equals(req.getParameter("formato"));
    }

    // ── Envia resposta JSON ─────────────────────────────────
    private void sendJson(HttpServletResponse resp, String json) throws IOException {
        resp.setContentType("application/json;charset=UTF-8");
        resp.setHeader("Cache-Control", "no-cache");
        PrintWriter out = resp.getWriter();
        out.print(json);
        out.flush();
    }

    // ── Converte Produto → JSON manualmente (sem biblioteca) ─
    private String toJson(Produto p) {
        return String.format(
            "{\"id\":%d,\"nome\":\"%s\",\"descricao\":\"%s\"," +
            "\"preco\":%s,\"quantidade_estoque\":%d,\"categoria\":\"%s\"," +
            "\"fabricante\":\"%s\",\"codigo_barras\":\"%s\",\"peso_kg\":%s," +
            "\"data_cadastro\":\"%s\",\"ativo\":%b}",
            p.getId(),
            esc(p.getNome()), esc(p.getDescricao()),
            p.getPreco(), p.getQuantidadeEstoque(),
            esc(p.getCategoria()), esc(p.getMarca()),
            esc(p.getCodigoBarras()), p.getPesoKg(),
            p.getDataCadastro(), p.isAtivo()
        );
    }

    private String esc(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String acao = req.getParameter("acao");
        if (acao == null) acao = "listar";

        switch (acao) {

            case "listar":
                try {
                    List<Produto> lista = dao.buscarTodos();

                    if (isJson(req)) {
                        // ── Resposta para o app.js ──
                        StringBuilder sb = new StringBuilder("[");
                        for (int i = 0; i < lista.size(); i++) {
                            if (i > 0) sb.append(",");
                            sb.append(toJson(lista.get(i)));
                        }
                        sb.append("]");
                        sendJson(resp, sb.toString());
                    } else {
                        // ── Resposta para o JSP normal ──
                        req.setAttribute("produtos", lista);
                        req.getRequestDispatcher("/lista.jsp").forward(req, resp);
                    }
                } catch (Exception e) {
                    if (isJson(req)) sendJson(resp, "{\"erro\":\"" + e.getMessage() + "\"}");
                    else throw new ServletException(e);
                }
                break;

            case "deletar":
                try {
                    int id = Integer.parseInt(req.getParameter("id"));
                    dao.deletar(id);

                    if (isJson(req)) {
                        sendJson(resp, "{\"ok\":true}");
                    } else {
                        resp.sendRedirect("produto?acao=listar");
                    }
                } catch (Exception e) {
                    if (isJson(req)) sendJson(resp, "{\"erro\":\"" + e.getMessage() + "\"}");
                    else throw new ServletException(e);
                }
                break;

            case "editar":
                try {
                    int id = Integer.parseInt(req.getParameter("id"));
                    Produto p = dao.buscarPorId(id);
                    req.setAttribute("produto", p);
                    req.getRequestDispatcher("/form.jsp").forward(req, resp);
                } catch (Exception e) {
                    throw new ServletException(e);
                }
                break;

            case "novo":
                req.getRequestDispatcher("/form.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        Produto p = new Produto();

        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            p.setId(Integer.parseInt(idStr));
        }

        p.setNome(req.getParameter("nome"));
        p.setDescricao(req.getParameter("descricao"));
        p.setPreco(new BigDecimal(req.getParameter("preco")));
        p.setQuantidadeEstoque(Integer.parseInt(req.getParameter("quantidade_estoque")));
        p.setCategoria(req.getParameter("categoria"));
        p.setMarca(req.getParameter("fabricante"));       // app.js envia "fabricante"
        p.setCodigoBarras(req.getParameter("codigo_barras"));
        p.setPesoKg(new BigDecimal(req.getParameter("peso_kg")));
        p.setDataCadastro(LocalDate.parse(req.getParameter("data_cadastro")));
        p.setAtivo("true".equals(req.getParameter("ativo")));  // app.js envia "true"/"false"

        try {
            if (p.getId() == 0) {
                dao.inserir(p);
            } else {
                dao.atualizar(p);
            }

            if (isJson(req)) {
                sendJson(resp, "{\"ok\":true,\"id\":" + p.getId() + "}");
            } else {
                resp.sendRedirect("produto?acao=listar");
            }
        } catch (Exception e) {
            if (isJson(req)) sendJson(resp, "{\"erro\":\"" + e.getMessage() + "\"}");
            else throw new ServletException(e);
        }
    }
}
package com.project.petvitta.service;

import com.project.petvitta.model.produto.Produto;
import com.project.petvitta.model.produto.VariacaoProduto;
import com.project.petvitta.repository.produto.ProdutoRepository;
import com.project.petvitta.repository.produto.VariacaoProdutoRepository;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.stereotype.Service;

@Service
public class EstoqueService {

    private final VariacaoProdutoRepository variacaoRepository;
    private final ProdutoRepository produtoRepository;

    public EstoqueService(VariacaoProdutoRepository variacaoRepository,
                          ProdutoRepository produtoRepository) {
        this.variacaoRepository = variacaoRepository;
        this.produtoRepository = produtoRepository;
    }

    @Transactional
    public void alterar(VariacaoProduto variacao, int delta) {
        int novoEstoque = variacao.getEstoqueAtual() + delta;

        if (novoEstoque < 0) {
            throw new IllegalArgumentException("Estoque insuficiente.");
        }

        variacao.setEstoqueAtual(novoEstoque);
        variacaoRepository.save(variacao);

        Produto produto = variacao.getProduto();
        boolean temEstoque = false;

        for (int i = 0; i < produto.getVariacoes().size(); i++) {
            if (produto.getVariacoes().get(i).getEstoqueAtual() > 0) {
                temEstoque = true;
            }
        }

        if (produto.isAtivo() != temEstoque) {
            produto.setAtivo(temEstoque);
            produtoRepository.save(produto);
        }
    }
}

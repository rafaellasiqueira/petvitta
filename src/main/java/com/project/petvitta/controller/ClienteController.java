package com.project.petvitta.controller;

import com.project.petvitta.dto.cliente.AlterarSenhaDTO;
import com.project.petvitta.dto.cliente.ClienteCadastroDTO;
import com.project.petvitta.dto.cliente.ClienteEdicaoDTO;
import com.project.petvitta.dto.cliente.FinalizarCompraDTO;
import com.project.petvitta.dto.troca.SolicitarTrocaDTO;
import com.project.petvitta.model.carrinho.Carrinho;
import com.project.petvitta.model.carrinho.ItemCarrinho;
import com.project.petvitta.model.chat.Conversa;
import com.project.petvitta.model.chat.Mensagem;
import com.project.petvitta.model.cliente.Cliente;
import com.project.petvitta.model.cliente.Cupom;
import com.project.petvitta.model.cliente.Endereco;
import com.project.petvitta.model.cliente.Notificacao;
import com.project.petvitta.model.pedido.CartaoCompra;
import com.project.petvitta.model.pedido.EnderecoCompra;
import com.project.petvitta.model.pedido.Pedido;
import com.project.petvitta.model.troca.Troca;
import com.project.petvitta.service.*;
import com.project.petvitta.service.chat.ConversaService;
import com.project.petvitta.service.cliente.*;
import com.project.petvitta.service.pedido.PedidoService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
public class ClienteController {

    private final ClienteService clienteService;
    private final EnderecoService enderecoService;
    private final CartaoService cartaoService;
    private final CupomService cupomService;
    private final CarrinhoService carrinhoService;
    private final PedidoService pedidoService;
    private final TrocaService trocaService;
    private final NotificacaoService notificacaoService;
    private final ConversaService conversaService;

    public ClienteController(
            ClienteService clienteService,
            EnderecoService enderecoService,
            CartaoService cartaoService,
            CupomService cupomService,
            CarrinhoService carrinhoService,
            PedidoService pedidoService,
            TrocaService trocaService,
            NotificacaoService notificacaoService,
            ConversaService conversaService
    ) {
        this.clienteService = clienteService;
        this.enderecoService = enderecoService;
        this.cartaoService = cartaoService;
        this.cupomService = cupomService;
        this.carrinhoService = carrinhoService;
        this.pedidoService = pedidoService;
        this.trocaService = trocaService;
        this.notificacaoService = notificacaoService;
        this.conversaService = conversaService;
    }

    @ModelAttribute
    public void carregarDadosCadastro(Model model) {

        model.addAttribute(
                "tiposTelefone",
                clienteService.listarTiposTelefone()
        );

        model.addAttribute(
                "generos",
                clienteService.listarGeneros()
        );

        model.addAttribute(
                "tiposEndereco",
                enderecoService.listarTiposEndereco()
        );

        model.addAttribute(
                "tiposResidencia",
                enderecoService.listarTiposResidencia()
        );

        model.addAttribute(
                "tiposLogradouro",
                enderecoService.listarTiposLogradouro()
        );

        model.addAttribute(
                "estados",
                enderecoService.listarEstados()
        );

        model.addAttribute(
                "bandeiras",
                cartaoService.listarBandeiras()
        );

        model.addAttribute(
                "motivosTroca",
                trocaService.listarMotivoTroca()
        );
    }


    @GetMapping("/cliente/login")
    public String login() {
        return "cliente/login";
    }

    @PostMapping("/cliente/login")
    public String realizarLogin(
            @RequestParam String email,
            @RequestParam String senha,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Cliente cliente = clienteService.realizarLogin(email, senha);

        if (cliente != null) {

            session.setAttribute("perfil", "CLIENTE");
            session.setAttribute("clienteId", cliente.getId());

            return "redirect:/cliente/produtos";
        }

        redirectAttributes.addFlashAttribute(
                "tipoToast",
                "erro"
        );

        redirectAttributes.addFlashAttribute(
                "mensagemToast",
                "E-mail ou senha incorretos. Verifique os dados e tente novamente."
        );

        return "redirect:/cliente/login";
    }


    @GetMapping("/cliente/cadastrar")
    public String cadastrar(Model model) {

        model.addAttribute(
                "cliente",
                new ClienteCadastroDTO()
        );

        return "cliente/cadastrar";
    }

    @PostMapping("/cliente/cadastrar")
    public String cadastrar(
            @Valid
            @ModelAttribute("cliente") ClienteCadastroDTO dto,
            BindingResult result,
            Model model,
            RedirectAttributes redirectAttributes
    ) {

        if (result.hasErrors()) {

            model.addAttribute(
                    "tipoToast",
                    "erro"
            );

            model.addAttribute(
                    "mensagemToast",
                    result.getFieldError().getDefaultMessage()
            );

            return "cliente/cadastrar";
        }

        try {

            clienteService.cadastrar(dto);

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Cadastro concluído com sucesso!"
            );

            return "redirect:/cliente/cadastrar";

        } catch (IllegalArgumentException e) {

            model.addAttribute(
                    "tipoToast",
                    "erro"
            );

            model.addAttribute(
                    "mensagemToast",
                    e.getMessage()
            );

            return "cliente/cadastrar";
        }
    }

    @GetMapping("/cliente/perfil")
    public String perfil(Model model, HttpSession session) {

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        Conversa conversa = conversaService.buscarOuCriar(clienteId);

        List<Mensagem> mensagens = conversaService.buscarMensagens(conversa.getId());

        Cliente cliente = clienteService.buscarPorId(clienteId);

        boolean temNotificacaoNaoLida = notificacaoService.temNotificacaoNaoLida(clienteId);

        model.addAttribute("mensagens", mensagens);
        model.addAttribute("temNotificacaoNaoLida", temNotificacaoNaoLida);
        model.addAttribute("cliente", cliente);
        model.addAttribute("enderecos", cliente.getEnderecos());
        model.addAttribute("cartoes", cliente.getCartoes());
        model.addAttribute("cupons", cupomService.listarCupoms());

        return "cliente/perfil";
    }

    @PostMapping("/cliente/alterar")
    public String alterar(
            @Valid ClienteEdicaoDTO dto,
            BindingResult result,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        if (result.hasErrors()) {

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    result.getFieldError().getDefaultMessage()
            );

            return "redirect:/cliente/perfil";
        }

        try {

            Long clienteId = (Long) session.getAttribute("clienteId");

            clienteService.alterar(clienteId, dto);

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Dados salvos com sucesso!"
            );

            return "redirect:/cliente/perfil";

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    e.getMessage()
            );

            return "redirect:/cliente/perfil";
        }
    }

    @PostMapping("/cliente/alterar-senha")
    public String alterarSenha(
            @Valid AlterarSenhaDTO dto,
            BindingResult result,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        if (result.hasErrors()) {

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    result.getFieldError().getDefaultMessage()
            );

            return "redirect:/cliente/perfil";
        }

        try {

            Long clienteId = (Long) session.getAttribute("clienteId");

            clienteService.alterarSenha(clienteId, dto);

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Senha alterada com sucesso!"
            );

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    e.getMessage()
            );
        }

        return "redirect:/cliente/perfil";
    }

    @GetMapping("/cliente/finalizar-compra")
    public String finalizarCompra(
            @RequestParam(required = false) List<Long> itensSelecionados,
            Model model,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        // Nenhum item selecionado
        if (itensSelecionados == null || itensSelecionados.isEmpty()) {
            redirectAttributes.addFlashAttribute("tipoToast", "erro");
            redirectAttributes.addFlashAttribute("mensagemToast", "Selecione pelo menos um produto.");

            return "redirect:/cliente/carrinho";
        }

        model.addAttribute("itensSelecionados", itensSelecionados);

        Cliente cliente = clienteService.buscarPorId(clienteId);
        Carrinho carrinho = carrinhoService.buscarPorCliente(cliente.getId());
        List<ItemCarrinho> itensExpirados = carrinhoService.verificarExpiracao(carrinho);

        // Carrinho expirado
        if (itensExpirados != null && !itensExpirados.isEmpty()) {
            redirectAttributes.addFlashAttribute("tipoToast", "erro");
            redirectAttributes.addFlashAttribute("mensagemToast", "Seu carrinho expirou. Adicione os produtos novamente.");

            return "redirect:/cliente/carrinho";
        }

        // Carrinho vazio
        if (carrinho == null || carrinho.getItens() == null || carrinho.getItens().isEmpty()) {
            redirectAttributes.addFlashAttribute("tipoToast", "erro");
            redirectAttributes.addFlashAttribute("mensagemToast", "Seu carrinho está vazio.");

            return "redirect:/cliente/carrinho";
        }

        // Endereços temporários não utilizados em outras compras
        List<EnderecoCompra> enderecosTemporarios = enderecoService.buscarTemporariosNaoUtilizados(clienteId);
        model.addAttribute("enderecosTemporarios", enderecosTemporarios);

        // Endereço temporário selecionado
        EnderecoCompra enderecoCompra = null;

        Long enderecoTemporarioId = (Long) session.getAttribute("enderecoTemporarioId");

        if (enderecoTemporarioId != null) {
            enderecoCompra = enderecoService.buscarTemporarioPorId(enderecoTemporarioId);
        }

        model.addAttribute("enderecoCompra", enderecoCompra);

        // Endereço normal salvo
        Endereco endereco = null;

        Long enderecoSelecionadoId = (Long) session.getAttribute("enderecoSelecionadoId");

        if (enderecoSelecionadoId != null) {
            for (int i = 0; i < cliente.getEnderecos().size(); i++) {
                Endereco enderecoAtual = cliente.getEnderecos().get(i);

                if (enderecoAtual.getId().equals(enderecoSelecionadoId)) {
                    endereco = enderecoAtual;
                    break;
                }
            }
        }

        // Se não tiver endereço selecionado
        if (endereco == null &&
                enderecoCompra == null &&
                cliente.getEnderecos() != null &&
                !cliente.getEnderecos().isEmpty()) {

            for (int i = 0; i < cliente.getEnderecos().size(); i++) {
                Endereco enderecoAtual = cliente.getEnderecos().get(i);

                if ("Entrega".equalsIgnoreCase(enderecoAtual.getTipoEndereco().getDescricao())
                        || "Cobrança e Entrega".equalsIgnoreCase(
                        enderecoAtual.getTipoEndereco().getDescricao())) {
                    endereco = enderecoAtual;
                    break;
                }
            }
        }

        model.addAttribute("endereco", endereco);

        // Listar os cupons
        List<Cupom> cupons = cupomService.listarCupoms();
        model.addAttribute("cupons", cupons);

        // Cartões temporários não utilizados
        List<CartaoCompra> cartoesTemporarios = cartaoService.buscarTemporariosNaoUtilizados(clienteId);
        model.addAttribute("cartoesTemporarios", cartoesTemporarios);

        model.addAttribute("cliente", cliente);
        model.addAttribute("carrinho", carrinho);

        return "cliente/finalizar-compra";
    }

    @PostMapping("/cliente/finalizar-compra")
    public String finalizarCompra(
            FinalizarCompraDTO dto,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        try {
            Long clienteId = (Long) session.getAttribute("clienteId");

            pedidoService.finalizarCompra(clienteId, dto, session);

            session.removeAttribute("enderecoSelecionadoId");
            session.removeAttribute("enderecoTemporarioId");

            String cupomTroca = (String) session.getAttribute("cupomTrocaGerado");

            if (cupomTroca != null) {
                redirectAttributes.addFlashAttribute(
                        "tipoToast",
                        "sucesso"
                );

                redirectAttributes.addFlashAttribute(
                        "mensagemToast",
                        "Compra realizada com sucesso! Cupom de Troca gerado: " + cupomTroca
                );

                session.removeAttribute("cupomTrocaGerado");

            } else {
                redirectAttributes.addFlashAttribute(
                        "tipoToast",
                        "sucesso"
                );

                redirectAttributes.addFlashAttribute(
                        "mensagemToast",
                        "Compra realizada com sucesso!"
                );
            }

            return "redirect:/cliente/pedido";

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    e.getMessage()
            );

            redirectAttributes.addAttribute(
                    "itensSelecionados",
                    dto.getItensSelecionados()
            );

            return "redirect:/cliente/finalizar-compra";
        }
    }

    @GetMapping("/cliente/pedido")
    public String pedidos(
            @RequestParam(required = false) String codigo,
            HttpSession session,
            Model model
    ) {

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        Cliente cliente = clienteService.buscarPorId(clienteId);

        Conversa conversa = conversaService.buscarOuCriar(clienteId);

        List<Mensagem> mensagens = conversaService.buscarMensagens(conversa.getId());

        model.addAttribute("mensagens", mensagens);

        boolean temNotificacaoNaoLida = notificacaoService.temNotificacaoNaoLida(clienteId);
        model.addAttribute("temNotificacaoNaoLida", temNotificacaoNaoLida);

        List<Pedido> pedidos;

        if (codigo != null && !codigo.isBlank()) {
            pedidos = pedidoService.buscarPorCodigo(codigo, cliente.getId());
        } else {
            pedidos = pedidoService.listarPorCliente(cliente.getId());
        }

        for (int i = 0; i < pedidos.size(); i++) {
            Pedido pedido = pedidos.get(i);

            if ("Em processamento".equals(pedido.getStatusPedido().getDescricao())) {
                pedidoService.agendarVerificacaoCompra(pedido.getId());
            }
        }

        List<Troca> trocas = trocaService.buscarPorCliente(cliente.getId());

        model.addAttribute("trocas", trocas);
        model.addAttribute("pedidos", pedidos);
        model.addAttribute("codigoPesquisa", codigo);

        return "cliente/pedido";
    }

    @PostMapping("/cliente/pedido/solicitar-troca")
    public String solicitarTroca(
            @Valid @ModelAttribute SolicitarTrocaDTO dto,
            BindingResult resultado,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        if (resultado.hasErrors()) {
            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    resultado.getFieldError().getDefaultMessage());

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro");

            return "redirect:/cliente/pedido";
        }

        try {
            Long clienteId = (Long) session.getAttribute("clienteId");

            Cliente cliente = clienteService.buscarPorId(clienteId);

            trocaService.solicitarTroca(dto, cliente.getId());

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Troca solicitada com sucesso!");

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso");

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    e.getMessage());

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro");
        }

        return "redirect:/cliente/pedido";
    }

    @PostMapping("/cliente/troca/item-enviado")
    public String itemEnviado(
            Long trocaId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        try {
            Long clienteId = (Long) session.getAttribute("clienteId");

            Cliente cliente = clienteService.buscarPorId(clienteId);

            trocaService.itemEnviado(trocaId, cliente.getId());

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Item enviado!");

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso");

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    e.getMessage());

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro");
        }

        return "redirect:/cliente/pedido";
    }


    @GetMapping("/cliente/notificacao")
    public String notificacao(
            Model model,
            HttpSession session) {


        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        Conversa conversa = conversaService.buscarOuCriar(clienteId);

        List<Mensagem> mensagens = conversaService.buscarMensagens(conversa.getId());

        model.addAttribute("mensagens", mensagens);

        Cliente cliente = clienteService.buscarPorId(clienteId);

        boolean temNotificacaoNaoLida = notificacaoService.temNotificacaoNaoLida(clienteId);
        model.addAttribute("temNotificacaoNaoLida", temNotificacaoNaoLida);

        List<Notificacao> notificacoes = notificacaoService.buscarPorClienteId(cliente.getId());

        model.addAttribute("notificacoes", notificacoes);

        return "cliente/notificacao";
    }

    @GetMapping("/cliente/notificacao/lida/{id}")
    public String marcarComoLida(
            @PathVariable Long id,
            HttpSession session) {

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        notificacaoService.marcarComoLida(id);

        return "redirect:/cliente/notificacao";
    }

    @GetMapping("/cliente/inativo")
    public String inativo(
            Model model,
            HttpSession session) {

        if (!verificarClienteAtivo(session)) {
            return "redirect:/cliente/inativo";
        }

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        Cliente cliente = clienteService.buscarPorId(clienteId);

        model.addAttribute(
                "cliente",
                cliente
        );

        return "cliente/inativo";
    }

    @GetMapping("/cliente/sair")
    public String sair(HttpSession session) {
        session.invalidate();
        return "redirect:/cliente/login";
    }

    private boolean verificarClienteAtivo(HttpSession session) {

        Long clienteId = (Long) session.getAttribute("clienteId");

        return clienteService.clienteAtivo(
                clienteId
        );
    }

}

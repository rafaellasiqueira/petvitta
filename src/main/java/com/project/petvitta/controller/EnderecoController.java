package com.project.petvitta.controller;

import com.project.petvitta.dto.cliente.EnderecoDTO;
import com.project.petvitta.service.cliente.EnderecoService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
public class EnderecoController {

    private final EnderecoService enderecoService;

    public EnderecoController(
            EnderecoService enderecoService
    ) {
        this.enderecoService = enderecoService;
    }

    @PostMapping("/cliente/adicionar-endereco")
    public String adicionar(
            @Valid EnderecoDTO dto,
            BindingResult result,
            @RequestParam(required = false) String voltarPara,
            @RequestParam(required = false) List<Long> itensSelecionados,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    result.getFieldError().getDefaultMessage()
            );

            if ("finalizar-compra".equals(voltarPara)) {
                redirectAttributes.addAttribute("itensSelecionados", itensSelecionados);

                return "redirect:/cliente/finalizar-compra";
            }

            return "redirect:/cliente/perfil";
        }

        try {
            enderecoService.adicionar(clienteId, dto);

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Endereço adicionado com sucesso!"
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

        if ("finalizar-compra".equals(voltarPara)) {
            redirectAttributes.addAttribute(
                    "itensSelecionados",
                    itensSelecionados
            );

            return "redirect:/cliente/finalizar-compra";
        }

        return "redirect:/cliente/perfil";
    }

    @PostMapping("/cliente/adicionar-endereco-temporario")
    public String adicionarTemporario(
            @Valid EnderecoDTO dto,
            BindingResult result,
            @RequestParam(required = false) List<Long> itensSelecionados,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    result.getFieldError().getDefaultMessage()
            );

            redirectAttributes.addAttribute(
                    "itensSelecionados",
                    itensSelecionados
            );

            return "redirect:/cliente/finalizar-compra";
        }

        try {
            enderecoService.adicionarTemporario(clienteId, dto);

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Endereço adicionado com sucesso!"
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

        redirectAttributes.addAttribute(
                "itensSelecionados",
                itensSelecionados
        );

        return "redirect:/cliente/finalizar-compra";
    }

    @PostMapping("/cliente/editar-endereco/{id}")
    public String editar(
            @Valid EnderecoDTO dto,
            BindingResult result,
            @PathVariable Long id,
            @RequestParam(required = false) String voltarPara,
            @RequestParam(required = false) List<Long> itensSelecionados,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "erro"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    result.getFieldError().getDefaultMessage()
            );

            if ("finalizar-compra".equals(voltarPara)) {
                redirectAttributes.addAttribute(
                        "itensSelecionados",
                        itensSelecionados
                );

                return "redirect:/cliente/finalizar-compra";
            }

            return "redirect:/cliente/perfil";
        }

        try {
            enderecoService.editar(clienteId, id, dto);

            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Endereço alterado com sucesso!"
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

        if ("finalizar-compra".equals(voltarPara)) {
            redirectAttributes.addAttribute(
                    "itensSelecionados",
                    itensSelecionados
            );

            return "redirect:/cliente/finalizar-compra";
        }

        return "redirect:/cliente/perfil";
    }

    @PostMapping("/cliente/excluir-endereco/{id}")
    public String excluir(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        Long clienteId = (Long) session.getAttribute("clienteId");

        try {
            enderecoService.excluir(clienteId, id);
            redirectAttributes.addFlashAttribute(
                    "tipoToast",
                    "sucesso"
            );

            redirectAttributes.addFlashAttribute(
                    "mensagemToast",
                    "Endereço excluído com sucesso!"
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

    @PostMapping("/cliente/finalizar-compra/endereco")
    public String selecionarEndereco(
            @RequestParam(required = false) String enderecoSelecionado,
            @RequestParam List<Long> itensSelecionados,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        if (enderecoSelecionado != null) {
            if (enderecoSelecionado.startsWith("temporario-")) {
                Long enderecoTemporarioId = Long.valueOf(enderecoSelecionado.replace("temporario-", ""));

                session.setAttribute("enderecoTemporarioId", enderecoTemporarioId);
                session.removeAttribute("enderecoSelecionadoId");

            } else if (enderecoSelecionado.startsWith("salvo-")) {
                Long enderecoId = Long.valueOf(enderecoSelecionado.replace("salvo-", ""));

                session.setAttribute("enderecoSelecionadoId", enderecoId);
                session.removeAttribute("enderecoTemporarioId");
            }
        }

        redirectAttributes.addAttribute("itensSelecionados", itensSelecionados);

        return "redirect:/cliente/finalizar-compra";
    }

    @PostMapping("/cliente/excluir-endereco-temporario")
    public String excluirEnderecoTemporario(
            @RequestParam Long enderecoTemporarioId,
            @RequestParam List<Long> itensSelecionados,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {
        String perfil = (String) session.getAttribute("perfil");

        if (!"CLIENTE".equals(perfil)) {
            return "redirect:/cliente/login";
        }

        enderecoService.excluirTemporario(enderecoTemporarioId);

        redirectAttributes.addFlashAttribute(
                "tipoToast",
                "sucesso"
        );

        redirectAttributes.addFlashAttribute(
                "mensagemToast",
                "Endereço excluído com sucesso!"
        );

        redirectAttributes.addAttribute(
                "itensSelecionados",
                itensSelecionados
        );

        return "redirect:/cliente/finalizar-compra";
    }
}
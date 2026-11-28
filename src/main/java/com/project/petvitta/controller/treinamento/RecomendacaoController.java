package com.project.petvitta.controller.treinamento;

import com.project.petvitta.service.treinamento.RecomendacaoService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
public class RecomendacaoController {

    private final RecomendacaoService recomendacaoService;

    public RecomendacaoController(RecomendacaoService recomendacaoService) {
        this.recomendacaoService = recomendacaoService;
    }

    @PostMapping("/admin/api/treinamento/treinar")
    public ResponseEntity<?> treinar() {
        try {
            return ResponseEntity.ok(recomendacaoService.treinar());
        } catch (Exception e) {
            return ResponseEntity.internalServerError()
                    .body("Erro ao treinar o modelo: " + e.getMessage());
        }
    }
}

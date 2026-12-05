-- SCRIPT PRODUTOS

-- RAÇÕES MEDICAMENTOSAS

-- Produto 000001
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000001',
    '7897348207306',
    'Ração Premier Nutrição Clínica Hipoalergênico Cães Frango e Mandioca',
    'Premier',
    'Alimento coadjuvante indicado para cães adultos e filhotes de pequeno porte com reações adversas aos alimentos. Possui proteína hidrolisada e farinha de mandioca, ingredientes selecionados para auxiliar na redução das reações alimentares. Contém ômega 3 e 6, contribuindo para a integridade da pele e a saúde intestinal.',
    'https://cdn.awsli.com.br/600x700/2763/2763587/produto/289012987/7897348207320-2tl7bvgq8g.jpg',
    'Proteína hidrolisada de frango, farinha de mandioca, polpa desidratada de beterraba, banha refinada, gordura de frango, óleo refinado de peixe, cloreto de sódio, cloreto de potássio, fosfato bicálcico, levedura de cana-de-açúcar, ácido propiônico, bentonita, BHA, BHT, DL-metionina, frutooligossacarídeos, galactooligossacarídeos, hidrolisado de fígado de aves e suíno, L-triptofano, parede celular de levedura, taurina, vitaminas A, B1, B2, B3, B5, B6, B9, B12, C, D3, E, H e K3, cloreto de colina, ferro, cobre, manganês, zinco, iodo e selênio.',
    TRUE,
    FALSE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('5 kg', '80 - 100 g', @produto_id),
    ('10 kg', '130 - 160 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('2 KG', 65.00, 100.00, 30, @produto_id), ('10,1 KG', 260.00, 400.00, 30, @produto_id);


-- Produto 000002
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000002',
    '7897348207344',
    'Ração Premier Nutrição Clínica Hipoalergênico Cordeiro e Arroz',
    'Premier',
    'Alimento coadjuvante indicado para cães adultos de pequeno porte com reações adversas aos alimentos e manifestações dermatológicas ou intestinais. Elaborado com ingredientes selecionados e fontes de proteína para auxiliar no manejo nutricional das sensibilidades alimentares.',
    'https://storage.googleapis.com/retailon-publico/hiperzoo/admin/22838.webp',
    'Farinha de carne e ossos de ovino, quirera de arroz, polpa desidratada de beterraba, gordura de frango, óleo refinado de peixe, cloreto de potássio, cloreto de sódio, levedura de cana-de-açúcar, ácido propiônico, bentonita, BHA, BHT, DL-metionina, frutooligossacarídeos, galactooligossacarídeos, hidrolisado de fígado de aves e suíno, L-lisina, L-triptofano, parede celular de levedura, taurina, vitaminas A, B1, B2, B3, B5, B6, B9, B12, C, D3, E, H e K3, cloreto de colina, ferro, cobre, manganês, zinco, iodo e selênio.',
    TRUE,
    FALSE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 5);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('5 kg', '75 - 95 g', @produto_id),
    ('10 kg', '125 - 150 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('2 KG', 65.00, 100.00, 40, @produto_id), ('10.1 KG', 65.00, 260.00, 40, @produto_id);


-- Produto 000003
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000003',
    '7897348208181',
    'Ração Royal Canin Lata Veterinary Diet Recovery para Cães e Gatos',
    'Royal Canin',
    'Alimento coadjuvante de alta digestibilidade e densidade energética, ideal para cães e gatos em recuperação nutricional, convalescença ou lipidose hepática felina.',
    'https://images.petz.com.br/fotos/10001330000047_1790958394389.jpg',
    'Água, carne mecanicamente separada de frango, miúdos de frango, pescoço de frango sem pele, amido modificado de milho, gelatina hidrolisada, celulose, óleo branqueado e desodorizado de peixes, óleo de girassol refinado, amido de ervilha, farinha de marigold, casca de psyllium, caseinato de cálcio, fosfato bicálcico, cloreto de potássio, carbonato de cálcio, óxido de magnésio, carbonato de sódio, tripolifosfato de sódio, goma guar, frutooligossacarídeos, mananoligossacarídeos, carragena, retinol (vitamina A), ácido ascórbico (vitamina C), colecalciferol (vitamina D3), acetato de dl-alfa tocoferol (vitamina E), cloridrato de tiamina (vitamina B1), riboflavina (vitamina B2), cloridrato de piridoxina (vitamina B6), cianocobalamina (vitamina B12), ácido nicotínico (niacina), D-pantotenato de cálcio, ácido fólico, biotina, cloreto de colina, sulfato de manganês, sulfato de cálcio, sulfato de zinco, sulfato de ferro, sulfato de cobre, iodato de cálcio, selenito de sódio, taurina, DL-metionina.',
    FALSE,
    FALSE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('2 kg', '93g', @produto_id),
    ('10 kg', '311g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('1 UNIDADE', 24.87, 38.27, 35, @produto_id);


-- Produto 000004
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000004',
    '7896181213987',
    'Ração Vet Life Natural Urinary Ossalati para Cães',
    'Vet Life',
    'Alimento coadjuvante seco formulado para prevenir cálculos urinários (oxalato, cistina e urato) e auxiliar no manejo de cães com insuficiência renal avançada.',
    'https://images.petz.com.br/fotos/1478787058423.jpg',
    'Arroz integral, celulose em pó, milho integral moído, gordura de frango, hidrolisado de frango e/ou subprodutos, linhaça integral moída, óleo de peixe refinado, óleo vegetal, ovo desidratado, polpa de beterraba, carbonato de cálcio, cloreto de colina, cloreto de potássio, cloreto de sódio (sal comum), citrato de potássio, antioxidante, ácido propiônico, premix vitamínico mineral, L-carnitina, mannan-oligossacarídeos, metionina, taurina, extrato de yucca.',
    FALSE,
    FALSE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('5 kg', '75 - 90 g', @produto_id),
    ('10 kg', '125 - 150 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('2 KG', 115.37, 177.50, 25, @produto_id), ('10.1 KG', 403.35, 620.50, 25, @produto_id);


-- Produto 000005
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000005',
    '7896181213994',
    'Ração Fórmula Natural Vet Care Gastrointestinal para Cães',
    'Fórmula Natural',
    'Alimento coadjuvante de alta digestibilidade formulado para auxiliar na recuperação de distúrbios digestivos.',
    'https://images.petz.com.br/fotos/1728398145385.jpg',
    'Carne de frango com ossos, fígado de frango, carne mecanicamente separada de frango, proteína hidrolisada de frango, óleo de aves, óleo refinado de peixe, óleo de girassol refinado, polpa de beterraba, fibra de cana-de-açúcar, quirera de arroz, semente de psyllium, levedura de cana-de-açúcar inativada e desidratada, biomassa de microalgas (Schizochytrium sp.), óleo essencial de copaíba (copaifera officinalis), líquido da casca da castanha de caju (LCC), oleoresina de pimenta, hidrolisado de fígado de aves, cloreto de sódio, cloreto de potássio, fosfato bicálcico, carbonato de cálcio, zeolita, parede celular de levedura, frutooligossacarídeos, galactooligossacarídeos, probióticos, extrato de yucca, vitaminas (A, D3, E, K3, B1, B2, B5, B6, B12, C, niacina, ácido fólico, biotina, cloreto de colina, fosfatidilcolina), minerais (sulfato de ferro, sulfato de cobre, sulfato de manganês, sulfato de zinco, iodato de cálcio, selenito de sódio, organozinco, organosselênio, organomanganês), ácido propiônico, metionina, taurina, triptofano, extrato de alecrim, extrato de chá verde, extrato de hortelã, concentrado de tocoferóis (0,01%). Níveis de Garantia',
    FALSE,
    TRUE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('5 - 10 kg', '115 – 190 g', @produto_id),
    ('10 – 15 kg', '190 – 255 g', @produto_id),
    ('15 – 20 kg', '255 – 315 g', @produto_id),
    ('20 – 25 kg', '315 – 375 g', @produto_id),
    ('25 – 30 kg', '375 – 430 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('2 KG', 116.00, 179.99, 25, @produto_id),
('10.1 KG', 360.00, 554.99, 25, @produto_id);


-- Produto 000006
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000006',
    '7897348204466',
    'Ração Premier Nutrição Clínica Obesidade Gatos',
    'Premier',
    'Alimento coadjuvante indicado para gatos que necessitam de controle de peso. Possui alto teor de proteínas e níveis controlados de energia, auxiliando na redução do peso corporal e na manutenção da massa muscular. Contém fibras que contribuem para a saciedade.',
    'https://images.petz.com.br/fotos/20001330000058_1758831384421.jpg',
    'Farinha de vísceras de frango, farinha de torresmo, glúten de milho, glúten de trigo, plasma sanguíneo desidratado de suíno, celulose, ervilha moída desidratada, quirera de arroz, polpa desidratada de beterraba, gordura de frango, óleo refinado de peixe, acácia nilótica, cloreto de potássio, cloreto de sódio, cúrcuma, gelatina hidrolisada, levedura de cervejaria, ácido cítrico, bentonita, BHA, BHT, extrato de yucca, fosfatidilcolina, L-carnitina, L-triptofano, DL-metionina, hidrolisado de fígado de suíno, taurina, vitaminas A, B1, B2, B3, B5, B6, B9, B12, C, D3, E, H e K3, cloreto de colina, ferro, cobre, manganês, zinco, iodo e selênio.',
    TRUE,
    TRUE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('3 kg', '35 - 45 g', @produto_id),
    ('5 kg', '50 - 65 g', @produto_id),
    ('7 kg', '65 - 80 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('1,5 KG', 72.00, 108.00, 35, @produto_id);


-- Produto 000007
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000007',
    '7897348204459',
    'Ração Premier Nutrição Clínica Renal Estágios Iniciais Gatos',
    'Premier',
    'Alimento coadjuvante indicado para gatos com doença renal crônica em estágios iniciais. Apresenta teor reduzido de fósforo e níveis adequados de proteínas para auxiliar na manutenção da massa muscular. Contém EPA e DHA e prebióticos que contribuem para a saúde intestinal.',
    'https://images.petz.com.br/fotos/20001305000038_1758820896555.jpg',
    'Proteína hidrolisada de frango, albumina de ovo, farinha de torresmo, farinha de vísceras de frango, glúten de milho, proteína isolada de soja, quirera de arroz, fibra de cana-de-açúcar, polpa desidratada de beterraba, banha refinada, gordura de frango, óleo refinado de peixe, acácia nilótica, cloreto de potássio, cloreto de sódio, cúrcuma, levedura de cana-de-açúcar, sulfato de cálcio, ácido cítrico, bentonita, BHA, BHT, cloreto de amônio, DL-metionina, extrato de yucca, fosfatidilcolina, frutooligossacarídeos, galactooligossacarídeos, hidrolisado de fígado de suíno, L-lisina, taurina, vitaminas A, B1, B2, B3, B5, B6, B9, B12, C, D3, E, H e K3, cloreto de colina, ferro, cobre, manganês, zinco, iodo e selênio.',
    TRUE,
    TRUE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('3 kg', '40 - 50 g', @produto_id),
    ('5 kg', '55 - 70 g', @produto_id),
    ('7 kg', '70 - 85 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('1,5 KG', 73.00, 109.50, 35, @produto_id);


-- Produto 000008
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000008',
    '7897348204442',
    'Ração Premier Nutrição Clínica Urinário Gatos',
    'Premier',
    'Alimento coadjuvante indicado para gatos adultos com cálculos urinários de estruvita. Sua formulação auxilia no controle do pH urinário e na dissolução dos cálculos já formados. Apresenta níveis controlados de minerais, magnésio e proteínas, contribuindo para o manejo nutricional do trato urinário.',
    'https://images.petz.com.br/fotos/20001330000061_1758831525323.jpg',
    'Farinha de vísceras de frango, farinha de torresmo, glúten de milho, plasma sanguíneo desidratado de suíno, proteína isolada de soja, grão de milho, grão de trigo, celulose, quirera de arroz, polpa desidratada de beterraba, banha refinada, gordura de frango, óleo refinado de peixe, acácia nilótica, cloreto de potássio, cloreto de sódio, cúrcuma, levedura de cervejaria, sulfato de glicosamina, ácido cítrico, cloreto de amônio, bentonita, BHA, BHT, DL-metionina, extrato de yucca, fosfatidilcolina, hidrolisado de fígado de suíno, L-lisina, taurina, vitaminas A, B1, B2, B3, B5, B6, B9, B12, C, D3, E, H e K3, cloreto de colina, ferro, cobre, manganês, zinco, iodo e selênio.',
    TRUE,
    TRUE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('3 kg', '40 - 50 g', @produto_id),
    ('5 kg', '55 - 70 g', @produto_id),
    ('7 kg', '70 - 85 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('500 g', 32.50, 49.99, 40, @produto_id),
('1,5 KG', 68.25, 105.00, 40, @produto_id),
('7.5 KG', 247.00, 379.99, 40, @produto_id);


-- Produto 000009
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000009',
    '7897348204428',
    'Ração Nestlé Purina Pro Plan Veterinary Diets Urinary',
    'Nestlé Purina Pro Plan',
    'Alimento coadjuvante seco desenvolvido para felinos com doenças no trato urinário. Sua fórmula estimula a ingestão de água para promover a diluição da urina e reduzir a concentração de minerais irritantes.',
    'https://images.petz.com.br/fotos/1627326129071.jpg',
    'Farelo de glúten de milho*, carne mecanicamente separada de frango, farinha de subprodutos de frango, fibra de soja*, glúten de trigo, quirera de arroz, milho integral moído*, gordura suína, gordura de frango, óleo de peixe refinado, ovo em pó, cloreto de sódio (sal comum), carbonato de cálcio, cloreto de potássio, ácido fosfórico, hidrolisado de fígado de ave e suíno, L-lisina, DL-metionina, taurina, vitaminas (A, D3, E, K3, B12, mononitrato de tiamina, suplemento de riboflavina, cloridrato de piridoxina, niacina, biotina, ácido fólico, pantotenato de cálcio, cloreto de colina), minerais (sulfato de zinco, sulfato ferroso, sulfato de cobre, sulfato de manganês, iodato de cálcio, selenito de sódio), antioxidante (BHT).*Ingredientes transgênicos. Espécies doadoras do gene: Agrobacterium tumefaciens, Arabidopsis thaliana, Bacillus thuringiensis, Streptomyces viridochromogenes e Zea mays.',
    TRUE,
    TRUE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('1 a 2,5 kg', '15 - 40 g', @produto_id),
    ('2,5 a 3,5 kg', '40 - 55 g', @produto_id),
    ('3,5 a 5 kg', '55 - 80 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('1,5 KG', 111.15, 171.00, 35, @produto_id),
('7,5 KG', 300.95, 462.99, 35, @produto_id);


-- Produto 000010
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000010',
    '7896181213970',
    'Ração Seca Hills Prescription Diet para Gato k/d Adultos',
    'Hills',
    'Alimento coadjuvante desenvolvido para proteger as funções renal e cardíaca por meio do controle de fósforo e sódio. Com alta palatabilidade e a tecnologia E.A.T. para estimular o apetite, é rica em aminoácidos e L-Carnitina para evitar a perda de massa muscular.',
    'https://images.petz.com.br/fotos/1719339580353.jpg',
    'Composição Básica: Carne Mecanicamente Separada de Frango, Arroz Integral, Farelo de Glúten de Milho 60*, Gordura de Frango, Quirera de Arroz, Grão de Trigo, Proteína de Ervilha, Ovo Em Pó, Hidrolisado de Miúdos de Aves, Celulose em Pó, Óleo (Refinado, Branqueado e Desodorizado) de Peixes, Ácido Lático, Sulfato de Cálcio, Óleo de Soja Refinado**, L-Treonina, Citrato de Potássio, L-Arginina, L-Lisina, Betaína, Carbonato de Cálcio, Grão de Aveia, Cloreto de Colina, DL-Metionina, Frutooligossacarídeos, Cloreto de Potássio, Vitaminas (Acetato de DL-Alfa-Tocoferol (E), Ácido Ascórbico Polifosfato (C), Niacina (B3), Mononitrato de Tiamina (B1), Cloridrato de Piridoxina (B6), D-Pantotenato de Cálcio (B5), Riboflavina (B2), Retinol (A), Biotina (B7), Cianocobalamina (B12), Ácido Fólico (B9), Colecalciferol (D3)), Taurina, Cloreto de Sódio, Minerais (Sulfato Ferroso, Óxido de Zinco, Sulfato de Cobre, Óxido de Manganês, Iodato de Cálcio, Selenito de Sódio), L-Carnitina, L-Triptofano, Concentrado de Tocoferóis, Extrato de Chá Verde, Extrato de Alecrim, Extrato de Menta, Hortelã (Mentha spp.), Betacaroteno. ',
    TRUE,
    TRUE,
    TRUE,
    2,
    5,
    'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 4, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('3 kg', '100 - 130 g', @produto_id),
    ('5 kg', '150 - 190 g', @produto_id),
    ('10 kg', '250 - 300 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('1.8 KG', 139.09, 213.99, 50, @produto_id),
('1.8 KG', 278.19, 427.99, 50, @produto_id);

-- RAÇÕES NATURAIS

-- Produto 000011
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
           '000011',
           '1191234564511',
           'Ração Bionatural Prime para Cães Adultos Raças Médias e Grandes',
           'Bionatural Sensitive',
           'Garanta uma alimentação saudável e equilibrada para o seu cão com a Ração Seca Bionatural Prime para Cães Adultos Raças Médias e Grandes sabor Cordeiro Peixe Branco. Este alimento Super Premium Natural é especialmente formulado para atender às necessidades nutricionais de cães adultos de raças médias e grandes, oferecendo suporte ideal para peles sensíveis. Com uma combinação única de proteínas inovadoras e fontes nobres de ômegas 3 e 6, esta ração promove a integridade da barreira cutânea e a beleza da pelagem, além de ajudar na manutenção da massa corporal adequada.',
           'https://images.petz.com.br/fotos/10001305000490_1764963243131.jpg',
           'Farinha de tilápia (peixe branco), farinha de ervilha (mín. 5%), farinha de inseto (mosca soldado negra), proteína isolada de soja (não transgênica), proteína concentrada de soja (não transgênica), quirera de arroz, sorgo integral moído, biomassa de microalgas (Schizochytrium sp.)*, óleo de aves, mirtilo (blueberry mín. 0,015%), coco em flocos (mín. 0,015%), fibra de maçã, fibra de cana-de-açúcar, polpa de beterraba, levedura de cervejaria inativada desidratada, extrato de Yucca, aditivo prebiótico (parede celular de levedura mín. 0,006%), aditivos probióticos (Bifidobacterium animalis subsp. lactis (CCT 7858) e Lacticaseibacillus rhamnosus (Lactobacillus rhamnosus) (CCT 7863)), hidrolisado de carne de aves e fígado de aves, colágeno hidrolisado, sulfato de condroitina (mín. 0,03%), sulfato de glicosamina (mín. 0,05%), ácido cítrico, antioxidantes naturais (concentrado de tocoferóis, extrato de alecrim, extrato de chá verde (Camelia sinenses), extrato de menta, hortelã (Mentha spp.), zeolita, DL-metionina, cloreto de sódio, carbonato de cálcio, fosfato bicálcico, cloreto de potássio, vitamina A, vitamina D3, vitamina E, vitamina K3, vitamina B1, vitamina B2, vitamina B6, vitamina B12, vitamina C, vitamina B3, cloreto de colina, vitamina B5, vitamina B9, vitamina B7, iodato de cálcio, proteinato de cobre, proteinato de ferro, proteinato de manganês, proteinato de zinco, levedura enriquecida com selênio, ácido propiónico, sorbato de potasio, ácido sórbico, parede celular de levedura.',
           FALSE,
           FALSE,
           TRUE,
           3,
           2,
           'RACAO'
       );
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 2, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES
    (@produto_id, 4),
    (@produto_id, 5);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('2 kg', '41 g', @produto_id),
    ('3 kg', '56 g', @produto_id),
    ('4 kg', '69 g', @produto_id),
    ('5 kg', '82 g', @produto_id),
    ('6 kg', '94 g', @produto_id),
    ('7 kg', '105 g', @produto_id),
    ('8 kg', '116 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('2.5 KG', 75.27, 112.90, 50, @produto_id),
    ('15 KG', 226.34, 339.90, 50, @produto_id);

-- Produto 000012
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000012', '7897348207986',
    'Ração Golden Seleção Natural para Cães',
    'Golden',
    'Alimento completo para cães sênior, indicado para auxiliar na manutenção do peso e da massa magra durante o envelhecimento. Possui vitamina E, condroitina e glicosamina, além de ingredientes naturais sem corantes e aromatizantes artificiais.',
    'https://a-static.mlcdn.com.br/800x800/racao-golden-selecao-natural-para-caes-senior-de-porte-medio-e-grande-sabor-frango-e-arroz-12-kg-premier/petdoginbox/9263/1b34f1b467cc4fd83886509f5549290d.jpeg',
    'Farinha de vísceras de frango, glúten de milho não transgênico, grão de sorgo, complexo de vegetais (beterraba, brócolis, cenoura, espinafre e salsa), fibra de cana-de-açúcar, quirera de arroz, gordura de frango, óleo refinado de peixe, cloreto de potássio, sulfato de condroitina, sulfato de glicosamina, antioxidantes naturais, extrato de yucca, prebióticos, taurina, vitaminas A, B1, B2, B3, B5, B6, B7, B9, B12, C, D3, E e K3, além de minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('8 kg', '122 g', @produto_id), ('10 kg', '144 g', @produto_id), ('12 kg', '165 g', @produto_id),
('14 kg', '185 g', @produto_id), ('16 kg', '205 g', @produto_id), ('20 kg', '245 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('12 KG', 126.60, 189.90, 35, @produto_id);

-- Produto 000013
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000013', '7896048915221',
    'Ração Guabi Natural para Cães',
    'Guabi Natural',
    'Alimento Super Premium para cães adultos. Elaborado com carnes selecionadas, cereais integrais, vegetais e frutas. Contém fontes de ômegas 3 e 6, fibras e prebióticos que auxiliam na saúde intestinal, na qualidade da pele e da pelagem e na manutenção das articulações.',
    'https://images.petz.com.br/fotos/10002320000276_1778163363037.jpg',
    'Ingredientes de origem animal (mín. 60%), incluindo carne mecanicamente separada de frango, fígado de frango, farinha de vísceras de aves, farinha de torresmo, ovo em pó, óleo de vísceras de aves, gordura suína e óleo de peixe. Cereais integrais (mín. 35%), incluindo arroz integral, aveia, cevada e sorgo. Vegetais, frutas e ingredientes funcionais (máx. 5%), incluindo ervilha, brócolis, espinafre, cenoura, mirtilo, amora, maçã, manga, polpa de beterraba, psyllium, levedura, óleo de linhaça, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 3, 2, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('11 kg', '150 g', @produto_id), ('13 kg', '170 g', @produto_id), ('15 kg', '190 g', @produto_id),
('18 kg', '220 g', @produto_id), ('20 kg', '240 g', @produto_id), ('25 kg', '285 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('2.5 KG', 71.30, 106.99, 40, @produto_id), ('12 KG', 172.60, 258.99, 25, @produto_id),
('20 KG', 269.99, 404.99, 15, @produto_id);

-- Produto 000014
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000014', '7898948410165',
    'Ração Úmida Natural Pet Delícia Hipercalórica',
    'Pet Delícia',
    'Alimento natural úmido hipercalórico indicado para cães em recuperação ou com necessidade de maior aporte energético, conforme orientação veterinária. Preparado com cortes bovinos e legumes frescos, possui alta digestibilidade e não contém transgênicos, corantes ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/10003300000047_1752676575763.jpg',
    'Carne bovina, coração bovino, língua bovina, inhame, chuchu, cenoura, beterraba, abóbora moranga, óleo de girassol, azeite de oliva, lecitina de soja não transgênica, aveia em flocos, gergelim, semente de linhaça, levedura seca, algas, extrato de alecrim, manjericão desidratado, carbonato de cálcio, fosfato bicálcico, vitaminas, minerais, água e goma xantana.',
    FALSE, FALSE, TRUE, 2, 3, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('2 kg', '144 g', @produto_id), ('5 kg', '250 g', @produto_id), ('10 kg', '430 g', @produto_id),
('15 kg', '570 g', @produto_id), ('20 kg', '700 g', @produto_id), ('30 kg', '960 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('320 G', 19.99, 29.99, 60, @produto_id);

-- Produto 000015
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000015', '7890000000015',
    'Alimento Natural Organnact Be Nature Day by Day',
    'Organnact',
    'Alimento natural completo para cães filhotes, preparado com frango, mandioquinha, cenoura e espinafre. Desenvolvido para contribuir com o crescimento e oferecer proteínas, gorduras, vitaminas e minerais importantes durante a fase de desenvolvimento.',
    'https://images.petz.com.br/fotos/1669996787159.jpg',
    'Carne de peito de frango (6%), carne mecanicamente separada de frango (15%), fígado de frango (9%), moela de frango (8%), óleo de salmão, plasma sanguíneo desidratado, mandioquinha (20%), abóbora moranga, alecrim, cenoura (7,2%), cúrcuma, grão de ervilha, espinafre (0,6%), fécula de mandioca, celulose, óleo de girassol, óleo de linhaça, carbonato de cálcio, cloreto de sódio, fosfato bicálcico, vitaminas e minerais.',
    FALSE, FALSE, TRUE, 2, 4, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1), (@produto_id, 3);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('5 kg', '278 g', @produto_id), ('10 kg', '429 g', @produto_id), ('15 kg', '503 g', @produto_id),
('20 kg', '624 g', @produto_id), ('30 kg', '808 g', @produto_id), ('40 kg', '1003 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('300 G', 13.30, 19.99, 45, @produto_id);

-- Produto 000016
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000016', '7890000000016',
    'Ração Golden Seleção Natural para Gatos',
    'Golden',
    'Alimento completo para gatos adultos castrados. Auxilia no controle do ganho de peso e na redução do odor das fezes. Contém L-carnitina, proteínas, fibras e minerais, com ingredientes naturais e sem corantes ou aromatizantes artificiais.',
    'https://images.petz.com.br/fotos/1658426787648.jpg',
    'Farinha de vísceras de frango, farinha de torresmo, glúten de milho não transgênico, proteína isolada de soja, farinha de mandioca, quirera de arroz, complexo de vegetais (abóbora, alecrim, beterraba, cenoura, espinafre e salsa), gordura de frango, óleo refinado de peixe, cloreto de potássio, cloreto de sódio, levedura, antioxidantes naturais, bentonita, extrato de yucca, DL-metionina, L-carnitina, taurina, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1), (@produto_id, 3);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('2 kg', '30 g', @produto_id), ('3 kg', '40 g', @produto_id), ('4 kg', '49 g', @produto_id),
('5 kg', '57 g', @produto_id), ('6 kg', '65 g', @produto_id), ('7 kg', '72 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('1 KG', 21.93, 32.90, 50, @produto_id), ('3 KG', 56.66, 84.99, 35, @produto_id),
('10.1 KG', 133.26, 199.90, 20, @produto_id);

-- Produto 000017
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000017', '7898363315120',
    'Ração Fórmula Natural Fresh Meat para Gatos',
    'Fórmula Natural',
    'Alimento Super Premium para gatos sênior. Contribui para o equilíbrio do sistema urinário, auxilia na manutenção da pelagem e ajuda a reduzir o volume e o odor das fezes. Possui ômegas 3 e 6, cálcio, fósforo e extrato de yucca.',
    'https://images.petz.com.br/fotos/1695143971734.jpg',
    'Carnes selecionadas (mín. 16%, incluindo carne de frango, carne mecanicamente separada e fígado de frango), farinha de vísceras de aves, farinha e fécula de mandioca, farinha de ervilha, amido de batata, óleo de vísceras de aves, óleo de salmão, palatabilizante de vísceras, fibra de cana-de-açúcar, frutas e vegetais desidratados, polpa de beterraba, linhaça, algas, prebióticos, extrato de yucca, colágeno, condroitina, glicosamina, vitaminas, minerais, lisina, metionina e taurina.',
    FALSE, FALSE, TRUE, 3, 2, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('2 kg', '28 g', @produto_id), ('3 kg', '37 g', @produto_id), ('4 kg', '45 g', @produto_id),
('5 kg', '52 g', @produto_id), ('6 kg', '59 g', @produto_id), ('7 kg', '65 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('1 KG', 53.33, 79.99, 40, @produto_id), ('10.1 KG', 323.33, 484.99, 15, @produto_id);

-- Produto 000018
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000018', '7898604431879',
    'Ração Farmina N&D Ancestral Grain para Gatos',
    'Farmina N&D',
    'Alimento Super Premium para gatos adultos castrados. Auxilia no controle do peso e das bolas de pelo, contribui para a manutenção de um pH urinário saudável e utiliza cereais ancestrais de baixo índice glicêmico. Livre de transgênicos e conservado com antioxidantes naturais.',
    'https://images.petz.com.br/fotos/1712605191790.jpg',
    'Carne de frango mecanicamente separada, farinha de vísceras de aves, ovo desidratado, farinha de peixe, farinha de torresmo, sorgo, aveia, cevada, óleo de frango, óleo de peixe, polpa de beterraba, casca de ervilha, alfafa, lignocelulose, psyllium, levedura, cenoura, espinafre, laranja, maçã, blueberry, extrato de romã, chá verde, aloe vera, cúrcuma, prebióticos FOS e MOS, DL-metionina, taurina, L-carnitina, condroitina, glicosamina, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 3, 3, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1), (@produto_id, 10);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('2 kg', '25 g', @produto_id), ('3 kg', '33 g', @produto_id), ('4 kg', '40 g', @produto_id),
('5 kg', '47 g', @produto_id), ('6 kg', '53 g', @produto_id), ('7 kg', '59 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('400 G', 38.33, 57.50, 35, @produto_id), ('1.5 KG', 121.66, 182.50, 25, @produto_id),
('7.5 KG', 294.33, 441.50, 15, @produto_id);

-- Produto 000019
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000019', '7898948410400',
    'Ração Natural Pet Delícia para Gatos',
    'Pet Delícia',
    'Alimento natural úmido hipercalórico para gatos que precisam de suporte nutricional durante a recuperação, apresentam baixo apetite ou necessitam ganhar peso, sempre com orientação veterinária. Preparado com proteínas selecionadas, legumes e ingredientes de alta digestibilidade.',
    'https://images.petz.com.br/fotos/20003300000229_1752679531534.jpg',
    'Carne bovina, coração bovino, língua bovina, ovos, legumes frescos, óleos vegetais, aveia, algas, leveduras, taurina, vitaminas e minerais. Composição resumida conforme informações disponíveis para o alimento natural hipercalórico para gatos.',
    FALSE, FALSE, TRUE, 2, 3, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 3), (@produto_id, 4);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('2 kg', '90 g', @produto_id), ('3 kg', '125 g', @produto_id), ('4 kg', '155 g', @produto_id),
('5 kg', '180 g', @produto_id), ('6 kg', '205 g', @produto_id), ('7 kg', '230 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('320 G', 18.66, 27.99, 50, @produto_id);

-- Produto 000020
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000020', '7890000000020',
    'Ração Biofresh para Gatos Filhotes',
    'Biofresh',
    'Alimento Super Premium para gatos filhotes, formulado para apoiar o crescimento saudável e equilibrado. Contém carnes frescas, frutas, vegetais e ervas, além de nutrientes importantes para o desenvolvimento e grãos adequados à fase de crescimento.',
    'https://images.petz.com.br/fotos/1671036691592.jpg',
    'Seleção de carnes frescas (carne de frango, fígado de aves, carne mecanicamente separada de aves e carne de peixes), frutas, vegetais e ervas frescas (maçã, cenoura, beterraba e orégano), óleo de peixes, farinha de torresmo, farinha de vísceras de aves, óleo de aves, ovo em pó, extrato de mirtilo, extrato de yucca, chá verde, farinha de mandioca, polpa de beterraba, celulose, hidrolisado de fígado, ervilha, levedura, prebióticos, taurina, DL-metionina, L-lisina, vitaminas e minerais quelatados.',
    FALSE, FALSE, TRUE, 3, 4, 'RACAO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id) VALUES (@produto_id, 2, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1), (@produto_id, 4);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
('0.5 kg', '25 g', @produto_id), ('1 kg', '35 g', @produto_id), ('1.5 kg', '43 g', @produto_id),
('2 kg', '50 g', @produto_id), ('2.5 kg', '57 g', @produto_id), ('3 kg', '64 g', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
('400 G', 26.66, 39.99, 40, @produto_id), ('1.5 KG', 86.66, 129.99, 25, @produto_id);

-- RAÇÕES SECAS

-- Produto 000021
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000021',
    '7908471130369',
    'Ração Selections For Pet Cães',
    'Selections For Pets',
    'Alimento seco completo para cães sênior de porte médio e grande, sabor frango. Possui proteínas de alta digestibilidade, prebióticos e extrato de yucca, auxiliando a saúde intestinal, oral e das articulações.',
    'https://images.petz.com.br/fotos/10001305000152_1759349673793.jpg',
    'Farinha de carne e ossos de bovino, farinha de vísceras de aves, óleo de aves, óleo de salmão, grão de milho, farelo de glúten de milho 60, grão de sorgo, quirera de arroz, farelo de trigo, polpa desidratada de beterraba, biomassa de microalgas, linhaça, farelo de soja, cloreto de sódio, cloreto de potássio, sulfato de condroitina, sulfato de glicosamina, prebióticos, extrato de yucca, vitaminas A, B1, B2, B3, B5, B6, B9, B12, D3, E e K3, minerais e antioxidantes BHA e BHT.',
    TRUE,
    TRUE,
    TRUE,
    2,
    1,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('1 a 5 kg', '30 a 100 g', @produto_id),
    ('5 a 10 kg', '100 a 170 g', @produto_id),
    ('10 a 20 kg', '170 a 280 g', @produto_id),
    ('20 a 30 kg', '280 a 380 g', @produto_id),
    ('30 a 40 kg', '380 a 470 g', @produto_id),
    ('40 kg ou mais', '470 g ou mais', @produto_id);

    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('15 KG', 119.99, 179.99, 30, @produto_id);

-- Produto 000022
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000022',
    '7897348204114',
    'Ração Golden Special para Cães',
    'Golden',
    'Alimento seco completo para cães adultos. Formulado com um blend de proteínas de alto aproveitamento que garante maior rendimento e máxima satisfação ao paladar.',
    'https://images.petz.com.br/fotos/10002310000032_1780341331446.jpg',
    'Farinha de vísceras de frango, farinha de carne e ossos de bovino, grão de milho*, quirera de arroz, farelo de arroz desengordurado, polpa desidratada de beterraba, gordura de frango, cloreto de potássio, cloreto de sódio, antioxidante natural (concentrado de tocoferóis, extrato de alecrim, extrato de chá verde, extrato de menta, hortelã mín. 0,05%), bentonita, extrato de yucca (0,04%), hidrolisado de fígado de aves e suíno, vitamina A, vitamina B1, vitamina B2, vitamina B3, vitamina B5, vitamina B6, vitamina B7, vitamina B9, vitamina B12, vitamina C, cloreto de colina, vitamina D3, vitamina E, vitamina K3, iodato de cálcio, selenometionina hidroxi análoga, sulfato de cobre pentahidratado, sulfato de ferro, sulfato de manganês, sulfato de zinco monohidratado. *Contém milho transgênico (espécies doadoras de gene: Bacillus thuringiensis e/ou Agrobacterium tumefaciens e/ou Streptomyces viridochromogenes e/ou Zea mays).',
    TRUE,
    TRUE,
    TRUE,
    2,
    2,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1), (@produto_id, 2);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('1 a 5 kg', '45 a 100 g', @produto_id),
    ('5 a 10 kg', '100 a 170 g', @produto_id),
    ('10 a 20 kg', '170 a 280 g', @produto_id),
    ('20 a 30 kg', '280 a 380 g', @produto_id),
    ('30 a 40 kg', '380 a 470 g', @produto_id),
    ('40 kg ou mais', '470 g ou mais', @produto_id);
    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('15 KG', 105.00, 157.50, 25, @produto_id);

-- Produto 000023
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000023',
    '7897348204374',
    'Ração Golden Mega para Cães Filhotes',
    'Premier Pet',
    'Alimento Premium Especial formulado com ingredientes naturais e sem corantes ou aromatizantes artificiais para garantir um crescimento equilibrado.',
    'https://images.petz.com.br/fotos/10002310000087_1780341515440.jpg',
    'Farinha de vísceras de frango, glúten de milho*, proteína concentrada de soja*, grão de milho*, quirera de arroz, complexo de vegetais (farinha de mandioca, ervilha moída desidratada e polpa desidratada de beterraba), farelo de arroz desengordurado, gordura de frango, óleo refinado de peixe, cloreto de potássio, cloreto de sódio, sulfato de condroitina, sulfato de glicosamina, antioxidante natural (concentrado de tocoferóis, extrato de alecrim, extrato de chá verde, extrato de menta, hortelã mín. 0,05%), bentonita, extrato de yucca (0,04%), hexametafosfato de sódio (0,10%), hidrolisado de fígado de aves e suíno, vitamina A, vitamina B1, vitamina B2, vitamina B3, vitamina B5, vitamina B6, vitamina B7, vitamina B9, vitamina B12, vitamina C, cloreto de colina, vitamina D3, vitamina E, vitamina K3, iodato de cálcio, selenometionina hidroxi análoga, sulfato de cobre pentahidratado, sulfato de ferro, sulfato de manganês, sulfato de zinco monohidratado.',
    TRUE,
    TRUE,
    TRUE,
    3,
    3,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 3);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
(@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('10 a 20 kg', '240 a 285 g', @produto_id),
    ('20 a 30 kg', '285 a 327 g', @produto_id),
    ('30 a 40 kg', '327 a 406 g', @produto_id),
    ('40 a 50 kg', '406 a 480 g', @produto_id),
    ('50 kg ou mais', '480 g ou mais', @produto_id);
    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('15 KG', 123.49, 189.99, 20, @produto_id);

-- Produto 000024
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000024',
    '7896181219156',
    'Ração Royal Canin Medium Adult Cães',
    'Royal Canin',
    'Alimento seco completo para cães adultos de porte médio, com peso entre 11 e 25 kg. Fórmula com complexo de antioxidantes, nutrientes para saúde digestiva e suporte à pele e pelagem.',
    'https://images.petz.com.br/fotos/10001320000129_1751908637660.jpg',
    'Milho moído, farinha de vísceras de aves, quirera de arroz, farinha de trigo, farinha de torresmo, gordura suína, gordura de frango, polpa desidratada de beterraba, óleo de peixes, óleo de soja, levedura, cloreto de sódio, cloreto de potássio, mananoligossacarídeos, vitaminas A, C, D3, E e complexo B, minerais, taurina e antioxidante BHA.',
    FALSE,
    TRUE,
    TRUE,
    3,
    4,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
(@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('11 a 15 kg', '149 a 207 g', @produto_id),
    ('15 a 20 kg', '207 a 280 g', @produto_id),
    ('20 a 25 kg', '280 a 330 g', @produto_id),
    ('25 kg ou mais', '330 g ou mais', @produto_id);

    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('2.5 KG', 35.00, 52.50, 20, @produto_id),
    ('12 KG', 145.00, 217.50, 20, @produto_id),
    ('15 KG', 175.00, 262.50, 15, @produto_id);

-- Produto 000025
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
           '000025',
           '7891234567825',
           'Ração Premium Cães Adultos Frango',
           'GranPlus',
           'A Ração Seca GranPlus Choice Frango & Carne para Cães Adultos é um alimento completo e balanceado, desenvolvido especialmente para atender às necessidades nutricionais de cães adultos de todas as raças e portes. Com uma fórmula rica em proteínas de alta qualidade, provenientes do frango e da carne, essa ração oferece ao seu pet uma alimentação saudável e saborosa.',
           'https://images.petz.com.br/fotos/1689187764879.jpg',
           'Farinha de Vísceras de Aves, Farinha de Carne e Osso de Bovinos, Quirera de Arroz, Grão de Milho1, Farelo de Glúten de Milho-601, Grão de Sorgo, Feijão Bandinha2, Óleo de Aves, Farelo de Trigo, Cloreto de Sódio (Sal Comum), Cloreto de Potássio, Hidrolisado de Fígado de Aves e Suínos, Antioxidantes (BHA, BHT), Propionato de Cálcio, Sorbato de Potássio, Aditivo Adsorvente (Parede Celular de Levedura e Bentonita), Vitaminas (A, D3, E, K3, B1, B2, B6, B12, Pantotenato de Cálcio, Ácido Fólico, Ácido Nicotínico, Biotina, Cloreto de Colina), Minerais (Sulfato de Zinco, Sulfato de Ferro, Sulfato de Manganês, Iodato de Cálcio, Selenito de Sódio, Proteinato de Cobre).',
           TRUE,
           TRUE,
           TRUE,
           2,
           1,
           'RACAO'
       );
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('1 a 5 kg', '30 a 100 g', @produto_id),
    ('5 a 10 kg', '100 a 170 g', @produto_id),
    ('10 a 20 kg', '170 a 280 g', @produto_id),
    ('20 a 30 kg', '280 a 380 g', @produto_id),
    ('30 a 40 kg', '380 a 470 g', @produto_id),
    ('40 ou mais', '470g ou mais', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('10.1 KG', 67.60, 104.00, 50, @produto_id),
    ('15 KG', 92.95, 143.00, 30, @produto_id),
    ('20 KG', 123.24, 189.60, 20, @produto_id);

-- Produto 000026
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000026',
    '7898363314345',
    'Ração Origens Gatos Filhotes Frango',
    'Origens',
    'Alimento seco completo para gatos filhotes, sabor frango. Possui proteínas, taurina, ômegas 3 e 6, prebióticos e fibras para apoiar o crescimento, a digestão e o equilíbrio do pH urinário.',
    'https://images.petz.com.br/fotos/20001310000366_1766090796275.jpg',
    'Farinha de vísceras de aves, milho integral moído, proteína isolada de suíno, farinha de carne e ossos bovinos, farelo de glúten de milho, polpa de beterraba, farelo de trigo, óleo de vísceras de aves, óleo de salmão, palatabilizante, linhaça, prebióticos, extrato de yucca, vitaminas A, D3, E, K3 e complexo B, minerais, taurina, ácido fosfórico, ácido propiônico, BHA e BHT.',
    TRUE,
    TRUE,
    TRUE,
    2,
    2,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('0 a 2 kg', '20 a 45 g', @produto_id),
    ('2 a 3 kg', '45 a 55 g', @produto_id),
    ('3 a 4 kg', '55 a 65 g', @produto_id),
    ('4 a 5 kg', '65 a 75 g', @produto_id),
    ('5 kg ou mais', '75 g ou mais', @produto_id);

    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('1 KG', 18.00, 27.00, 30, @produto_id),
    ('3 KG', 48.00, 72.00, 25, @produto_id),
    ('10.1 KG', 145.00, 217.50, 15, @produto_id);

-- Produto 000027
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000027',
    '7890000000027',
    'Ração Quatree Select Gatos Castrados',
    'Quatree',
    'Alimento seco completo para gatos adultos castrados, sabor mix de carnes com arroz e batata-doce. Fórmula com proteínas, taurina, L-carnitina e fibras para auxiliar no controle do peso e na saúde urinária.',
    'https://images.petz.com.br/fotos/20001305000266_1750265213650.jpg',
    'Farinha de vísceras de frango, farinha de torresmo, farinha de peixes, arroz quebrado, milho, sorgo, farinha de batata-doce, óleo de aves, gordura suína, linhaça, farelo de glúten de milho, levedura, polpa de beterraba, celulose, prebióticos, extrato de yucca, zeólita, taurina, DL-metionina, L-carnitina, vitaminas e minerais.',
    TRUE,
    TRUE,
    TRUE,
    2,
    3,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 9);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('2 a 3 kg', '35 a 50 g', @produto_id),
    ('3 a 4 kg', '50 a 65 g', @produto_id),
    ('4 a 5 kg', '65 a 75 g', @produto_id),
    ('5 a 6 kg', '75 a 85 g', @produto_id),
    ('6 kg ou mais', '85 g ou mais', @produto_id);

    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('1 KG', 22.00, 33.00, 30, @produto_id),
    ('3 KG', 55.00, 82.50, 25, @produto_id),
    ('10.1 KG', 150.00, 225.00, 15, @produto_id);

-- Produto 000028
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000028',
    '7896181215868',
    'Ração Royal Canin Mother & Babycat',
    'Royal Canin',
    'Alimento seco completo para gatas gestantes e lactantes e gatos filhotes de 1 a 4 meses. Possui alta densidade energética, DHA e nutrientes que apoiam o desenvolvimento e a imunidade.',
    'https://images.petz.com.br/fotos/20001320000161_1795019381295.jpg',
    'Farinha de vísceras de aves, quirera de arroz, gordura de frango, milho moído, farinha de torresmo, levedura, polpa de beterraba, fibra de soja, glúten de trigo, óleo de soja, óleo de peixes, óleo de microalgas, cloreto de potássio, cloreto de sódio, fosfatos, prebióticos, vitaminas A, C, D3, E e complexo B, minerais, taurina e antioxidante BHA.',
    TRUE,
    TRUE,
    TRUE,
    3,
    4,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('0 a 0.6 kg', '25 a 35 g', @produto_id),
    ('0.8 a 1.2 kg', '40 a 50 g', @produto_id),
    ('1.4 a 2.1 kg', '50 a 65 g', @produto_id),
    ('2 kg ou mais', '65 g ou mais', @produto_id);
    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('400 G', 30.00, 45.00, 30, @produto_id),
    ('1.5 KG', 90.00, 135.00, 20, @produto_id),
    ('4 KG', 205.00, 307.50, 15, @produto_id);

-- Produto 000029
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000029',
    '7896181215516',
    'Ração Royal Canin Sterilised Gatos Castrados',
    'Royal Canin',
    'Alimento seco completo para gatos castrados a partir de 12 anos. Fórmula desenvolvida para auxiliar no controle do peso e oferecer nutrientes específicos para gatos idosos.',
    'https://images.petz.com.br/fotos/20001320000168_1795031593215.jpg',
    'Farinha de vísceras de aves, farinha de torresmo, quirera de arroz, milho moído, fibra de soja, farelo de glúten de milho, gordura de frango, polpa de chicória, óleo de peixes, óleo de soja, glúten de trigo, tomate desidratado, psyllium, prebióticos, condroitina, glicosamina, vitaminas A, C, D3, E e complexo B, minerais, taurina, DL-metionina, L-carnitina e antioxidante BHA.',
    TRUE,
    TRUE,
    TRUE,
    3,
    4,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('2 a 3 kg', '35 a 45 g', @produto_id),
    ('3 a 4 kg', '45 a 55 g', @produto_id),
    ('4 a 5 kg', '55 a 65 g', @produto_id),
    ('5 a 6 kg', '65 a 75 g', @produto_id),
    ('6 kg ou mais', '75 g ou mais', @produto_id);

    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('400 G', 35.00, 52.50, 30, @produto_id),
    ('1.5 KG', 105.00, 157.50, 20, @produto_id),
    ('4 KG', 245.00, 367.50, 15, @produto_id);

-- Produto 000030
INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000030',
    '7896029007303',
    'Ração Whiskas Gatos Filhotes Carne e Leite 500 g',
    'Whiskas',
    'Alimento seco completo para gatos filhotes de 2 a 12 meses, sabor carne e leite. Contém proteínas, taurina, vitaminas e minerais para apoiar o crescimento e o desenvolvimento saudável.',
    'https://images.petz.com.br/fotos/1694722704945.jpg',
    'Farinha de vísceras e ossos de aves, glúten de milho, milho integral, farelo de soja, farinha de carne e ossos bovinos, quirera de arroz, gordura de aves, leite em pó, óleo de peixe, cenoura, espinafre, hidrolisado de fígado de aves, mananoligossacarídeos, taurina, metionina, vitaminas A, B1, B2, B6, B12, D3, E e minerais, BHT.',
    TRUE,
    TRUE,
    TRUE,
    1,
    5,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 1, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('2 a 3 meses', '45 a 55 g', @produto_id),
    ('3 a 4 meses', '55 a 65 g', @produto_id),
    ('4 a 6 meses', '65 a 70 g', @produto_id),
    ('6 a 12 meses', '75 g', @produto_id);
    INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
    VALUES
    ('500 G', 12.00, 18.00, 40, @produto_id),
    ('1.5 KG', 35.00, 52.50, 25, @produto_id),
    ('3 KG', 65.00, 97.50, 20, @produto_id);

-- RACÕES ÚMIDAS

-- Produto 000031
-- Ração úmida Nutrifresh Carne, Arroz e Cenoura para Cães

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000031',
    '7908253604507',
    'Ração Úmida Nutrifresh para Cães',
    'Nutrifresh',
    'Alimento úmido completo para cães adultos, desenvolvido com carne, arroz e cenoura. É indicado para cães de todos os portes e auxilia na hidratação diária. Sua fórmula não contém ingredientes transgênicos, corantes ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1702058021023.jpg',
    'Umidade: 730 g/kg; Proteína Bruta: 100 g/kg; Extrato Etéreo: 45 g/kg; Matéria Fibrosa: 12 g/kg; Matéria Mineral: 15 g/kg; Cálcio mínimo: 3300 mg/kg; Cálcio máximo: 3900 mg/kg; Fósforo mínimo: 2100 mg/kg; Energia Metabolizável: 1200 kcal/kg. Composição: coração de suíno, cenoura, batata-doce, fígado de frango, peito de frango, abóbora, arroz parboilizado, ervilha, banha refinada, carbonato de cálcio, aveia, fosfato bicálcico, zeólita, sal, cúrcuma e premix vitamínico-mineral.',
    FALSE,
    FALSE,
    TRUE,
    2,
    1,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('1 a 2 kg', '80 a 130 g', @produto_id),
    ('3 a 4 kg', '170 a 210 g', @produto_id),
    ('5 a 6 kg', '250 a 300 g', @produto_id),
    ('7 a 8 kg', '330 a 360 g', @produto_id),
    ('9 a 10 kg', '400 a 430 g', @produto_id),
    ('11 a 14 kg', '460 a 550 g', @produto_id),
    ('15 a 20 kg', '570 a 720 g', @produto_id),
    ('21 a 25 kg', '750 a 850 g', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('300 G', 15.00, 23.99, 50, @produto_id);


-- Produto 000032
-- Ração úmida Nutrifresh Cordeiro, Batata Doce e Hortelã para Cães

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000032',
    '7908253604514',
    'Ração Úmida Nutrifresh para Cães',
    'Nutrifresh',
    'Alimento úmido completo para cães adultos de todos os portes. Elaborado com cordeiro, batata-doce e hortelã, oferece uma alternativa de proteína para a alimentação diária. Não contém ingredientes transgênicos, corantes ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1702059835095.jpg',
    'Umidade: 750 g/kg; Proteína Bruta: 85 g/kg; Extrato Etéreo: 40 g/kg; Matéria Fibrosa: 12 g/kg; Matéria Mineral: 15 g/kg; Cálcio mínimo: 3100 mg/kg; Cálcio máximo: 3600 mg/kg; Fósforo mínimo: 1900 mg/kg; Energia Metabolizável: 1000 kcal/kg. Composição: coração de suíno, batata-doce, cenoura, fígado de ovino, carne de ovino, abóbora, ervilha, fécula de mandioca, banha refinada, carbonato de cálcio, sementes de chia, fosfato bicálcico, zeólita, sal, hortelã desidratada e premix vitamínico-mineral.',
    FALSE,
    FALSE,
    TRUE,
    3,
    1,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('1 a 2 kg', '90 a 150 g', @produto_id),
    ('3 a 4 kg', '200 a 250 g', @produto_id),
    ('5 a 6 kg', '300 a 340 g', @produto_id),
    ('7 a 8 kg', '380 a 420 g', @produto_id),
    ('9 a 10 kg', '450 a 500 g', @produto_id),
    ('11 a 14 kg', '530 a 640 g', @produto_id),
    ('15 a 20 kg', '670 a 830 g', @produto_id),
    ('21 a 25 kg', '860 a 1000 g', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('300 G', 17.50, 27.99, 50, @produto_id);


-- Produto 000033
-- Ração úmida Pet Delícia Peixe com Legumes para Cães

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000033',
    '7898948410592',
    'Ração Úmida Natural Pet Delícia Peixe com Legumes para Cães',
    'Pet Delícia',
    'Alimento natural balanceado e completo para cães adultos. Produzido com filés de tilápia e salmão, legumes e ingredientes naturais. É uma opção de proteína alternativa, fonte de ômegas 3, 6 e 9, além de fibras, vitaminas e prebióticos. Não contém ingredientes transgênicos, conservantes artificiais ou corantes.',
    'https://images.petz.com.br/fotos/10003300000288_1753283749207.jpg',
    'Umidade máxima: 785 g/kg; Proteína Bruta mínima: 75 g/kg; Extrato Etéreo mínimo: 35 g/kg; Matéria Fibrosa máxima: 15 g/kg; Matéria Mineral máxima: 15 g/kg; Cálcio mínimo: 1300 mg/kg; Cálcio máximo: 2300 mg/kg; Fósforo mínimo: 1100 mg/kg; Energia Metabolizável: 1050 kcal/kg. Composição: filé de tilápia, filé de salmão, chuchu, abobrinha, beterraba, batata-doce, brócolis, óleo de girassol, lecitina de soja não transgênica, azeite de oliva, arroz parboilizado, arroz integral, aveia, chia, algas, alecrim, manjericão, levedo seco, cúrcuma, taurina, vitaminas e minerais.',
    FALSE,
    FALSE,
    TRUE,
    3,
    4,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES
    (@produto_id, 4),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('1 a 5,5 kg', '90 a 320 g', @produto_id),
    ('5,5 a 13,5 kg', '320 a 640 g', @produto_id),
    ('13,5 a 23,5 kg', '640 a 960 g', @produto_id),
    ('23,5 a 34 kg', '960 a 1280 g', @produto_id),
    ('34 a 47 kg', '1280 a 1600 g', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('320 G', 22.00, 35.19, 50, @produto_id);


-- Produto 000034
-- Ração úmida Nutrifresh Frango, Arroz e Cenoura para Cães

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000034',
    '7908253604538',
    'Ração Úmida Nutrifresh para Cães Sabor Frango, Arroz e Cenoura',
    'Nutrifresh',
    'Alimento úmido completo para cães de todos os portes. Desenvolvido com frango, arroz e cenoura, é indicado para a alimentação diária e contribui para a hidratação do animal. Sua fórmula não contém ingredientes transgênicos, corantes ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1702311153566.jpg',
    'Umidade: 730 g/kg; Proteína Bruta: 100 g/kg; Extrato Etéreo: 45 g/kg; Matéria Fibrosa: 12 g/kg; Matéria Mineral: 15 g/kg; Cálcio mínimo: 3300 mg/kg; Cálcio máximo: 3900 mg/kg; Fósforo mínimo: 2100 mg/kg; Energia Metabolizável: 1200 kcal/kg. Composição: coração de suíno, cenoura, batata-doce, fígado de frango, peito de frango, abóbora, arroz parboilizado, ervilha, banha refinada, carbonato de cálcio, aveia, fosfato bicálcico, zeólita, sal, cúrcuma e premix vitamínico-mineral.',
    FALSE,
    FALSE,
    TRUE,
    2,
    1,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('1 a 2 kg', '80 a 130 g', @produto_id),
    ('3 a 4 kg', '170 a 210 g', @produto_id),
    ('5 a 6 kg', '250 a 300 g', @produto_id),
    ('7 a 8 kg', '330 a 360 g', @produto_id),
    ('9 a 10 kg', '400 a 430 g', @produto_id),
    ('11 a 14 kg', '460 a 550 g', @produto_id),
    ('15 a 20 kg', '570 a 720 g', @produto_id),
    ('21 a 25 kg', '750 a 850 g', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('300 G', 15.00, 23.99, 50, @produto_id);


-- Produto 000035
-- Patê Selections For Pets sabor Carne para Cães

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000035',
    '7908253604408',
    'Patê Selections For Pets para Cães Sabor Carne',
    'Selections For Pets',
    'Alimento úmido completo indicado para cães de todos os portes e idades. Apresentado em formato de patê, possui alta digestibilidade e é enriquecido com vitaminas e minerais. Auxilia na hidratação e não contém ingredientes transgênicos, corantes, aromas ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1719333469053.jpg',
    'Umidade: 800 g/kg; Proteína Bruta: 90 g/kg; Extrato Etéreo: 40 g/kg; Matéria Fibrosa: 10 g/kg; Matéria Mineral: 13 g/kg; Cálcio mínimo: 2600 mg/kg; Cálcio máximo: 3000 mg/kg; Fósforo mínimo: 2000 mg/kg; Energia Metabolizável: 900 kcal/kg. Composição: fígado de suíno, fígado de aves, pulmão de suíno, batata-doce, cenoura, quirera de arroz, banha refinada, fécula de mandioca, plasma sanguíneo desidratado de suíno, carbonato de cálcio, fosfato bicálcico, tripolifosfato de sódio, goma guar, premix vitamínico-mineral, taurina e sal.',
    FALSE,
    FALSE,
    TRUE,
    1,
    3,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('1 a 2 kg', '83 a 130 g', @produto_id),
    ('3 a 4 kg', '170 a 210 g', @produto_id),
    ('5 a 6 kg', '240 a 270 g', @produto_id),
    ('7 a 8 kg', '300 a 330 g', @produto_id),
    ('9 a 10 kg', '360 a 390 g', @produto_id),
    ('11 a 12 kg', '410 a 440 g', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('280 G', 7.50, 11.99, 50, @produto_id);

-- Produto 000036
-- Patê Selections For Pets sabor Frango para Gatos

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000036',
    '7908253604439',
    'Patê Selections For Pets para Gatos Sabor Frango',
    'Selections For Pets',
    'Alimento úmido completo indicado para gatos de todas as idades. Apresentado em formato de patê, possui alta digestibilidade e é enriquecido com vitaminas e minerais. Auxilia na hidratação diária dos felinos e não contém ingredientes transgênicos, corantes, aromas ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1695743824542.jpg',
    'Umidade: 800 g/kg; Proteína Bruta: 90 g/kg; Extrato Etéreo: 40 g/kg; Matéria Fibrosa: 10 g/kg; Matéria Mineral: 13 g/kg; Cálcio mínimo: 2600 mg/kg; Cálcio máximo: 3000 mg/kg; Fósforo mínimo: 2000 mg/kg; Energia Metabolizável: 900 kcal/kg. Composição: carne mecanicamente separada de aves, fígado de suíno, fígado de aves, pulmão de suíno, cenoura, batata-doce, quirera de arroz, fécula de mandioca, plasma sanguíneo desidratado de suíno, carbonato de cálcio, fosfato bicálcico, tripolifosfato de sódio, goma guar, premix vitamínico-mineral e taurina.',
    FALSE,
    FALSE,
    TRUE,
    1,
    3,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('1 a 2 kg', '83 a 130 g', @produto_id),
    ('3 a 4 kg', '170 a 210 g', @produto_id),
    ('5 a 6 kg', '240 a 270 g', @produto_id),
    ('7 a 8 kg', '300 a 330 g', @produto_id),
    ('9 a 10 kg', '360 a 390 g', @produto_id),
    ('11 a 12 kg', '410 a 440 g', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('280 G', 7.50, 11.99, 50, @produto_id);


-- Produto 000037
-- Patê Selections For Pets sabor Carne para Gatos

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000037',
    '7908253604422',
    'Patê Selections For Pets para Gatos Sabor Carne',
    'Selections For Pets',
    'Alimento úmido completo para gatos de todas as idades. Possui textura de patê, alta digestibilidade e é enriquecido com vitaminas e minerais. Auxilia na hidratação dos felinos e não contém ingredientes transgênicos, corantes, aromas ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1695743199364.jpg',
    'Umidade: 800 g/kg; Proteína Bruta: 90 g/kg; Extrato Etéreo: 40 g/kg; Matéria Fibrosa: 10 g/kg; Matéria Mineral: 13 g/kg; Cálcio mínimo: 2600 mg/kg; Cálcio máximo: 3000 mg/kg; Fósforo mínimo: 2000 mg/kg; Energia Metabolizável: 900 kcal/kg. Composição: fígado de suíno, fígado de aves, pulmão de suíno, batata-doce, cenoura, quirera de arroz, banha refinada, fécula de mandioca, plasma sanguíneo desidratado de suíno, carbonato de cálcio, fosfato bicálcico, tripolifosfato de sódio, goma guar, premix vitamínico-mineral, taurina e sal.',
    FALSE,
    FALSE,
    TRUE,
    1,
    3,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('1 a 2 kg', '83 a 130 g', @produto_id),
    ('3 a 4 kg', '170 a 210 g', @produto_id),
    ('5 a 6 kg', '240 a 270 g', @produto_id),
    ('7 a 8 kg', '300 a 330 g', @produto_id),
    ('9 a 10 kg', '360 a 390 g', @produto_id),
    ('11 a 12 kg', '410 a 440 g', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('280 G', 7.50, 11.99, 50, @produto_id);


-- Produto 000038
-- Patê Selections For Pets sabor Peixe para Gatos

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000038',
    '7908253604446',
    'Patê Selections For Pets para Gatos Sabor Peixe',
    'Selections For Pets',
    'Alimento úmido completo indicado para gatos de todas as idades. Apresentado em formato de patê, possui alta digestibilidade e é enriquecido com vitaminas e minerais. Auxilia na hidratação diária e não contém ingredientes transgênicos, corantes, aromas ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1695744485544.jpg',
    'Umidade: 800 g/kg; Proteína Bruta: 90 g/kg; Extrato Etéreo: 40 g/kg; Matéria Fibrosa: 10 g/kg; Matéria Mineral: 13 g/kg; Cálcio mínimo: 2600 mg/kg; Cálcio máximo: 3000 mg/kg; Fósforo mínimo: 2000 mg/kg; Energia Metabolizável: 900 kcal/kg. Composição: carne mecanicamente separada de aves, fígado de suíno, pulmão de suíno, cenoura, batata-doce, carne de sardinha, quirera de arroz, fécula de mandioca, plasma sanguíneo desidratado de suíno, carbonato de cálcio, fosfato bicálcico, tripolifosfato de sódio, goma guar, premix vitamínico-mineral e taurina.',
    FALSE,
    FALSE,
    TRUE,
    1,
    3,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('1 a 2 kg', '83 a 130 g', @produto_id),
    ('3 a 4 kg', '170 a 210 g', @produto_id),
    ('5 a 6 kg', '240 a 270 g', @produto_id),
    ('7 a 8 kg', '300 a 330 g', @produto_id),
    ('9 a 10 kg', '360 a 390 g', @produto_id),
    ('11 a 12 kg', '410 a 440 g', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('280 G', 7.50, 11.99, 50, @produto_id);


-- Produto 000039
-- Ração úmida Royal Canin Sterilised para Gatos Adultos Castrados

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000039',
    '2990000000039',
    'Ração Úmida Royal Canin Sachê Sterilised para Gatos',
    'Royal Canin',
    'Alimento úmido completo para gatos adultos castrados. Apresentado em pedaços ao molho, foi desenvolvido para atender às necessidades nutricionais dos felinos após a castração. Sua fórmula auxilia na manutenção do peso e contribui para a ingestão de água por meio da alimentação úmida.',
    'https://images.petz.com.br/fotos/1712153934615.jpg',
    'Feita à base de água, miúdos e cortes de frango e/ou suínos, farinha de trigo/arroz, fibras (celulose), sais minerais, vitaminas e aminoácidos como taurina, metionina e L-carnitina. Nos níveis de garantia, destaca-se pela alta umidade (máx. 82,5%), proteína bruta (mín. 7%), baixa gordura (mín. 0,6%) e minerais equilibrados para ajudar na hidratação, saúde urinária e controle de peso de gatos castrados.',
    FALSE,
    TRUE,
    TRUE,
    3,
    4,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('Até 4 kg', '3 sachês', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('85 G', 6.50, 9.90, 50, @produto_id);


-- Produto 000040
-- Ração úmida Royal Canin Kitten para Gatos Filhotes

INSERT IGNORE INTO produto (
    codigo_produto,
    codigo_barras,
    nome,
    marca,
    descricao,
    imagem_url,
    composicao_nutricional,
    contem_transgenico,
    contem_gluten,
    ativo,
    grupo_precificacao_id,
    fornecedor_id,
    tipo_produto
)
VALUES (
    '000040',
    '7896181214137',
    'Ração Úmida Royal Canin Sachê Kitten para Gatos Filhotes',
    'Royal Canin',
    'Alimento úmido completo para gatos filhotes com até 12 meses de idade. Apresentado em pedaços finos ao molho, foi desenvolvido para a segunda etapa do crescimento. Possui nutrientes importantes para acompanhar o desenvolvimento dos filhotes e pode ser oferecido conforme a quantidade diária recomendada pelo fabricante.',
    'https://images.petz.com.br/fotos/1718209495111.jpg',
    'Umidade máxima: 797 g/kg; Proteína Bruta mínima: 100 g/kg; Extrato Etéreo mínimo: 20 g/kg; Matéria Fibrosa máxima: 17 g/kg; Matéria Mineral máxima: 19 g/kg; Cálcio mínimo: 1740 mg/kg; Fósforo mínimo: 1620 mg/kg; Taurina mínima: 770 mg/kg; Ômega 3 mínimo: 700 mg/kg; DHA mínimo: 100 mg/kg. Composição: água, glúten de trigo, gelatina, amido de milho, celulose, óleo de peixes, farinha de arroz, óleo de girassol, farinha de marigold, pescoço de frango, fígado de frango, vísceras de frango, fígado de suíno, rim de suíno, plasma sanguíneo desidratado de suíno, cloreto de potássio, carbonato de cálcio, vitaminas, minerais, taurina e DL-metionina.',
    FALSE,
    TRUE,
    TRUE,
    3,
    4,
    'RACAO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO racao (produto_id, tipo_racao_id, tamanho_grao_id)
VALUES (@produto_id, 3, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal,
    quantidade_recomendada,
    produto_id
)
VALUES
    ('2 meses', '02/mar', @produto_id),
    ('3 meses', '3 - 3 + 1/2', @produto_id),
    ('4 meses', '03/abr', @produto_id),
    ('6 meses', '3 - 4 + 1/2', @produto_id),
    ('Femea gestante', '3', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho,
    valor_custo,
    valor_venda,
    estoque_atual,
    produto_id
)
VALUES ('85 G', 6.50, 9.90, 50, @produto_id);

-- SUPLEMENTOS EM CÁPSULAS

-- Produto 000041
-- Avert Up Flora para Cães e Gatos - 8 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000041',
    '2990000000041',
    'Suplemento Avert Up Flora para Cães e Gatos 8 Cápsulas',
    'Avert',
    'Suplemento alimentar probiótico e prebiótico indicado para cães e gatos. Desenvolvido para auxiliar no equilíbrio da microbiota intestinal, contribuindo para a saúde digestiva dos animais. Possui cápsulas gastro resistentes e combinação de microrganismos benéficos.',
    'https://images.petz.com.br/fotos/1716298250584.jpg',
    'Bifidobacterium lactis, Lactobacillus acidophilus, galactooligossacarídeos (GOS) e zinco. Produto com concentração de 10 bilhões de microrganismos probióticos por apresentação, conforme informação da embalagem.',
    FALSE,
    FALSE,
    TRUE,
    2,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000041'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Acima de 10 kg', '1 cápsula ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('8 CÁPSULAS', 28.00, 39.90, 50, @produto_id);


-- Produto 000042
-- Avert Ograx-3 500mg - 30 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000042',
    '7898549750622',
    'Suplemento Avert Ograx-3 500mg para Cães e Gatos 30 Cápsulas',
    'Avert',
    'Suplemento alimentar à base de ácidos graxos essenciais derivados de peixes marinhos, rico em ômega-3. É indicado para cães e gatos que necessitam de aporte nutricional desses nutrientes. Pode ser administrado inteiro ou com o conteúdo misturado ao alimento, conforme orientação veterinária.',
    'https://images.petz.com.br/fotos/10007240000181_1738869719203.jpg',
    'Óleo refinado de peixe, gelatina e água. Níveis de garantia: DHA mínimo de 108 mg e EPA mínimo de 162 mg por cápsula.',
    FALSE,
    FALSE,
    TRUE,
    2,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000042'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Até 9 kg', '1 cápsula ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 CÁPSULAS', 65.00, 89.99, 50, @produto_id);


-- Produto 000043
-- Avert Ograx Derme 10 - 30 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000043',
    '7896112402251',
    'Suplemento Avert Ograx Derme 10 para Cães e Gatos 30 Cápsulas',
    'Avert',
    'Suplemento alimentar composto por ácidos graxos essenciais derivados de peixes marinhos e óleo de borragem. Indicado para cães e gatos que necessitam de suporte nutricional para a saúde da pele e da pelagem. Contém ômega-3 e ômega-6 em sua composição.',
    'https://images.petz.com.br/fotos/1586801605792.jpg',
    'Óleo refinado de peixe, óleo de borragem (Borago officinalis), acetato de DL-alfa-tocoferol, glicerina purificada (glicerol) e gelatina. Níveis de garantia: DHA mínimo de 8,6 mg; EPA mínimo de 12,9 mg; GLA mínimo de 105 mg; ácido linoleico mínimo de 190 mg.',
    FALSE,
    FALSE,
    TRUE,
    3,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000043'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Cães - a cada 10 kg', '1 cápsula ao dia', @produto_id),
    ('Gatos', '1 cápsula ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 CÁPSULAS', 95.00, 138.99, 50, @produto_id);


-- Produto 000044
-- Avert Ograx Artro 20 - 30 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000044',
    '7896112402398',
    'Suplemento Avert Ograx Artro 20 para Cães 30 Cápsulas',
    'Avert',
    'Suplemento alimentar para cães composto por nutrientes essenciais para o suporte nutricional das articulações. Sua fórmula combina ácidos graxos ômega-3 e colágeno tipo II não desnaturado, sendo indicado para animais que necessitam de aporte desses nutrientes.',
    'https://images.petz.com.br/fotos/1662670959994.jpg',
    'Colágeno de frango tipo II não desnaturado, óleo refinado de peixe, acetato de DL-alfa-tocoferol, óxido de ferro preto, óxido de ferro vermelho e dióxido de titânio. Níveis de garantia: DHA mínimo de 300 mg; EPA mínimo de 400 mg; colágeno tipo II não desnaturado mínimo de 40 mg.',
    FALSE,
    FALSE,
    TRUE,
    3,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000044'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('A cada 20 kg', '1 cápsula ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 CÁPSULAS', 220.00, 317.99, 50, @produto_id);


-- Produto 000045
-- Avert Ograx-3 1000mg - 30 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000045',
    '7898549750639',
    'Suplemento Avert Ograx-3 1000mg para Cães e Gatos 30 Cápsulas',
    'Avert',
    'Suplemento alimentar composto por ácidos graxos essenciais derivados de peixes marinhos, rico em ômega-3 e EPA. Indicado para cães e gatos que necessitam de aporte nutricional desses nutrientes. Pode ser administrado inteiro ou com o conteúdo misturado ao alimento.',
    'https://images.petz.com.br/fotos/10007240000182_1738851222298.jpg',
    'Óleo refinado de peixe, gelatina e água. Níveis de garantia: DHA mínimo de 216 mg e EPA mínimo de 324 mg por cápsula.',
    FALSE,
    FALSE,
    TRUE,
    2,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000045'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('A cada 18 kg', '1 cápsula ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 CÁPSULAS', 95.00, 153.99, 50, @produto_id);

-- Produto 000046
-- Avert Condroplex 1000 - 60 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000046',
    '2990000000046',
    'Suplemento Avert Condroplex 1000 para Cães e Gatos 60 Cápsulas',
    'Avert',
    'Suplemento alimentar composto por nutrientes importantes para a manutenção das articulações e da cartilagem. Contém condroitina, glicosamina, colágeno hidrolisado e minerais quelatados. Indicado para cães de médio porte e gatos de grande porte, conforme orientação profissional.',
    'https://images.petz.com.br/fotos/1670610468989.jpg',
    'Sulfato de condroitina, sulfato de glicosamina, colágeno hidrolisado (5%), zinco aminoácido quelato, manganês aminoácido quelato, aroma de bacon e extrato de parede de levedura. Níveis de garantia: sulfato de glicosamina mínimo de 300 mg; sulfato de condroitina mínimo de 200 mg; manganês quelatado mínimo de 10 mg; zinco quelatado mínimo de 10 mg.',
    FALSE,
    FALSE,
    TRUE,
    3,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000046'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 7);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('A cada 10 kg - suplementação inicial', '1 cápsula diariamente por 42 dias', @produto_id),
    ('A cada 10 kg - manutenção', '1 cápsula em dias alternados', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('60 CÁPSULAS', 110.00, 159.99, 50, @produto_id);


-- Produto 000047
-- Avert Condroplex 500 - 60 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000047',
    '7898112515351',
    'Suplemento Avert Condroplex 500 para Cães e Gatos 60 Cápsulas',
    'Avert',
    'Suplemento nutricional composto por nutrientes essenciais para a saúde das articulações e da cartilagem. Contém condroitina, glicosamina, colágeno hidrolisado e minerais quelatados. Indicado para cães e gatos de pequeno porte em qualquer idade.',
    'https://images.petz.com.br/fotos/1670610913061.jpg',
    'Sulfato de condroitina, sulfato de glicosamina, colágeno hidrolisado (5%), zinco aminoácido quelato, manganês aminoácido quelato, aroma de bacon e extrato de parede de levedura. Níveis de garantia: sulfato de glicosamina mínimo de 150 mg; sulfato de condroitina mínimo de 100 mg; manganês quelatado mínimo de 5 mg; zinco quelatado mínimo de 5 mg.',
    FALSE,
    FALSE,
    TRUE,
    2,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000047'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 7);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('A cada 5 kg - suplementação inicial', '1 cápsula diariamente por 42 dias', @produto_id),
    ('A cada 5 kg - manutenção', '1 cápsula em dias alternados', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('60 CÁPSULAS', 48.00, 74.99, 50, @produto_id);


-- Produto 000048
-- Agener União Procart Flex - 40 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000048',
    '7896006219804',
    'Suplemento Agener União Procart Flex para Cães e Gatos 40 Cápsulas',
    'Agener União',
    'Suplemento alimentar para cães e gatos que necessitam de suporte nutricional para as articulações. Possui colágeno tipo II não desnaturado UC-II, curcumina phospholipid, ômega-3 e minerais quelatados. Apresentado em cápsulas moles saborosas.',
    'https://images.petz.com.br/fotos/10007240000559_1744819707087.jpg',
    'Colágeno tipo II não desnaturado (UC-II) 40 mg; curcumina phospholipid (Curcuvet) 75 mg; ômega-3 (EPA + DHA) 299,75 mg; EPA 179,85 mg; DHA 119,90 mg; zinco quelatado 3,50 mg; glicinato de cobre 6,50 mg; magnésio quelatado 2 mg; selênio quelatado 0,35 mg.',
    FALSE,
    FALSE,
    TRUE,
    3,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000048'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Todos os pesos', '1 cápsula inteira ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('40 CÁPSULAS', 190.00, 289.99, 50, @produto_id);


-- Produto 000049
-- Agener União Ômega Top 3 1000mg - 40 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000049',
    '7896006219637',
    'Suplemento Alimentar Ômega para Cães e Gatos 40 Cápsulas',
    'Agener União',
    'Suplemento alimentar composto por ácidos graxos essenciais derivados de peixes marinhos. Possui proporção de EPA e DHA de 1,5 para 1 e tecnologia que reduz o cheiro de peixe. Indicado para cães e gatos que necessitam de suplementação desses nutrientes.',
    'https://images.petz.com.br/fotos/1654113075494.jpg',
    'Ácidos graxos essenciais EPA e DHA derivados de peixes marinhos. Proporção EPA:DHA de 1,5:1. Cápsulas moles saborosas.',
    FALSE,
    FALSE,
    TRUE,
    2,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000049'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Até 18 kg', '1 cápsula ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('40 CÁPSULAS', 110.00, 171.99, 50, @produto_id);


-- Produto 000050
-- Avert Ograx Gatos - 30 Cápsulas

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000050',
    '2990000000050',
    'Suplemento Alimentar Avert Ograx Gatos 30 Cápsulas',
    'Avert',
    'Suplemento alimentar desenvolvido especialmente para gatos. É composto por ácidos graxos essenciais derivados de peixes marinhos e rico em ômega-3, especialmente EPA. Indicado para felinos que necessitam de aporte nutricional desses nutrientes.',
    'https://images.petz.com.br/fotos/20007240000028_1738851340892.jpg',
    'Óleo refinado de peixe, gelatina, glicerina purificada (glicerol) e água. Níveis de garantia: DHA mínimo de 67,50 mg e EPA mínimo de 90 mg por cápsula.',
    FALSE,
    FALSE,
    TRUE,
    2,
    5,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000050'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('A cada 5 kg', '1 cápsula ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 CÁPSULAS', 75.00, 114.99, 50, @produto_id);


-- SUPLEMENTOS EM COMPRIMIDOS

-- Produto 000051
-- Avert Cistimicin Vet - 30 Comprimidos

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000051',
    '7896112402176',
    'Suplemento Alimentar Avert Cistimicin Vet para Cães e Gatos',
    'Avert Saúde Animal',
    'Suplemento alimentar composto por extrato de arando (cranberry) e aditivo prebiótico (betaglucanas de levedura), formulado para favorecer a saúde do sistema urinário de cães e gatos. Comprimidos palatáveis e bissulcados, de uso oral e contínuo, indicados para cães e gatos de qualquer idade e porte que necessitem desse aporte nutricional. Uso proibido na alimentação de ruminantes. Embalagem com 30 comprimidos.',
    'https://images.petz.com.br/fotos/1584457394227.jpg',
    'Extrato de arando (cranberry), betaglucanas (Beta 1,3/1,6 glucanos purificados de levedura), extrato de leveduras e hidrolisado de fígado suíno (palatabilizante). Apresentação: comprimidos bissulcados.',
    FALSE,
    FALSE,
    TRUE,
    2,
    2,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000051'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Cães: a cada 10 kg', '1 comprimido ao dia', @produto_id),
    ('Gatos', '1/2 comprimido ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 COMPRIMIDOS', 105.18, 141.99, 50, @produto_id);


-- Produto 000052
-- Avert Condroplex LB - 60 Comprimidos

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000052',
    '7898549750745',
    'Suplemento Avert Condroplex LB para Cães 60 Comprimidos',
    'Avert Saúde Animal',
    'Suplemento vitamínico palatável para a saúde articular de cães de portes grande e gigante, de qualquer idade. Fornece sulfato de condroitina A, sulfato de glicosamina, colágeno hidrolisado e minerais quelatados (zinco e manganês), nutrientes essenciais para as articulações. Uso oral contínuo. Uso proibido na alimentação de ruminantes. Embalagem com 60 comprimidos palatáveis.',
    'https://images.petz.com.br/fotos/1670611315098.jpg',
    'Sulfato de glicosamina (mín.) 375 g / 750 mg; sulfato de condroitina (mín.) 250 g / 500 mg; manganês quelatado (mín.) 10 g / 20 mg; zinco quelatado (mín.) 10 g / 20 mg. Composição: sulfato de condroitina, sulfato de glicosamina, colágeno hidrolisado (5%), estearato de magnésio, zinco aminoácido quelato, manganês aminoácido quelato, aroma de bacon, hidrolisado de fígado de suínos (palatabilizante) e extrato de parede de levedura.',
    FALSE,
    FALSE,
    TRUE,
    2,
    2,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000052'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 7);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Cães: a cada 25 kg (primeiros 42 dias)', '1 comprimido ao dia', @produto_id),
    ('Cães: a cada 25 kg (manutenção)', '1/2 comprimido ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('60 COMPRIMIDOS', 148.81, 200.90, 50, @produto_id);


-- Produto 000053
-- Vetnil Hepvet - 30 Comprimidos

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000053',
    '7898053585161',
    'Suplemento Hepvet Vetnil para Cães e Gatos 30 Comprimidos',
    'Vetnil',
    'Suplemento alimentar para suporte hepático de cães e gatos, formulado com extrato de alcachofra, extrato de cardo-mariano, colina, taurina, aminoácidos, vitaminas do complexo B e zinco quelatado. Auxilia na metabolização de gorduras e proteínas e contribui para a manutenção da saúde do fígado. Uso oral, conforme prescrição do médico-veterinário. Embalagem com 30 comprimidos.',
    'https://images.petz.com.br/fotos/1663336722139.jpg',
    'Arginina, cinarina, cisteína, colina, extrato de alcachofra, glicina, inositol, glutamina, selênio, extrato de cardo-mariano, taurina, vitamina B12, vitamina B2, vitamina B6, zinco quelatado. Níveis de garantia por comprimido (mín.): arginina 1,65 mg; cinarina 0,58 mg; cisteína 10,02 mg; colina 20,25 mg; extrato de alcachofra 110,5 mg; glicina 1,66 mg; inositol 15,074 mg; glutamina 1,66 mg; selênio 0,017 mg; extrato de cardo-mariano 180,4 mg; taurina 0,76 mg; vitamina B12 33,52 mcg; vitamina B2 0,99 mg; vitamina B6 0,98 mg; zinco quelatado 0,44 mg.',
    FALSE,
    FALSE,
    TRUE,
    2,
    3,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000053'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Cães e gatos (todos os pesos)', 'Conforme prescrição do veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 COMPRIMIDOS', 103.70, 139.99, 50, @produto_id);


-- Produto 000054
-- Avert Artrotabs - 30 Comprimidos

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000054',
    '7898549750271',
    'Suplemento Avert Artrotabs para Cães e Gatos 30 Comprimidos',
    'Avert Saúde Animal',
    'Suplemento alimentar palatável para a saúde articular de cães e gatos, rico em colágeno de frango tipo II não desnaturado, colágeno hidrolisado, betaglucanas (prebiótico) e vitaminas C e E. Auxilia no controle da rigidez, do inchaço e da dificuldade de locomoção associados ao desgaste articular. Uso oral contínuo. Uso proibido na alimentação de ruminantes. Embalagem com 30 comprimidos bissulcados.',
    'https://images.petz.com.br/fotos/1555529547182.jpg',
    'Colágeno de frango tipo II não desnaturado, colágeno hidrolisado (45%), aditivo prebiótico (betaglucanas), vitamina C, vitamina E, aroma de fumaça, cloreto de sódio. Apresentação: comprimidos bissulcados.',
    FALSE,
    FALSE,
    TRUE,
    2,
    2,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000054'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Cães e gatos até 10 kg', '1 comprimido ao dia', @produto_id),
    ('Manutenção (por animal)', '1 comprimido ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 COMPRIMIDOS', 160.67, 216.90, 50, @produto_id);


-- Produto 000055
-- Sanuns - 30 Comprimidos

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id,
    fornecedor_id, tipo_produto
)
VALUES (
    '000055',
    '7898549750255',
    'Suplemento Sanus 100 mg com 30 Comprimidos',
    'Avert',
    'Suplemento alimentar para cães e gatos de qualquer idade que se beneficiem do aporte desse nutriente.',
    'https://images.petz.com.br/fotos/10007240000627_1764783795220.jpg',
    'SadenosilLmetionina disulfato tosilato',
    FALSE,
    FALSE,
    TRUE,
    2,
    2,
    'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000055'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 2),
    (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES
    ('Cães e gatos até 10 kg', '1 comprimido ao dia', @produto_id),
    ('Manutenção (por animal)', '1 comprimido ao dia', @produto_id);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 COMPRIMIDOS', 160.67, 216.90, 50, @produto_id);


-- COMPRIMIDOS PARA GATOS


-- Produto 000056 - Suplemento Avert Condroplex 1000 60 Comprimidos Palatáveis

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000056', '7898549750431',
    'Suplemento Avert Condroplex 1000 60 Comprimidos', 'Avert',
    'Suplemento articular para gatos, com condroitina, glicosamina, colágeno e minerais quelatados, destinado ao suporte nutricional das articulações.',
    'https://images.petz.com.br/fotos/1670610688893.jpg',
    'Sulfato de condroitina, sulfato de glicosamina, colágeno hidrolisado (5%), estearato de magnésio, zinco aminoácido quelato, manganês aminoácido quelato, aroma de bacon, hidrolisado de fígado suíno e extrato de parede de levedura.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000056'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES (
    'Conforme espécie/peso',
    '1 comprimido para cada 10 kg.',
    @produto_id
);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('60 COMPRIMIDOS', 92.00, 131.99, 50, @produto_id);


-- Produto 000057 - Suplemento Ativi 40 mg 30 Comprimidos

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000057', '7898019869236',
    'Suplemento Ativi 40 mg 30 Comprimidos', 'Avert',
    'Suplemento alimentar com colágeno tipo II e antioxidantes, indicado para auxiliar no suporte nutricional das articulações de cães e gatos.',
    'https://images.petz.com.br/fotos/10007240000299_1754683551610.jpg',
    'Extrato de leveduras, dióxido de silício, estearato de magnésio, manganês quelato, celulose microcristalina, cobre quelato, PVP, selênio aminoácido, zinco quelato, colágeno tipo II não desnaturado, dl-alfa-tocoferol, ácido ascórbico, ácido cítrico e fígado de frango.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000057'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES (
    'Conforme espécie/peso',
    '1 comprimido ao dia.',
    @produto_id
);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 COMPRIMIDOS', 78.00, 111.99, 50, @produto_id);


-- Produto 000058 - Suplemento Avert Kalium Vet 30 Comprimidos

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000058', '7896112408055',
    'Suplemento Avert Kalium Vet 30 Comprimidos', 'Avert',
    'Suplemento para gatos à base de citrato de potássio, destinado ao aporte desse mineral na alimentação.',
    'https://images.petz.com.br/fotos/1701118286749.jpg',
    'Citrato de potássio e excipientes.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000058'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES (
    'Conforme espécie/peso',
    '1 comprimido para cada 5 kg.',
    @produto_id
);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 COMPRIMIDOS', 52.00, 74.99, 50, @produto_id);


-- Produto 000059 - Suplemento Vetnil Pelo e Dorme Gold 30 Comprimidos

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000059', '9496112408055',
    'Suplemento Vetnil Pelo e Dorme Gold 30 Comprimidos', 'Vetnil',
    'Suplemento em comprimidos para cães e gatos, apresentado comercialmente para suporte à pele, pelagem e bem-estar.',
    'https://images.petz.com.br/fotos/1636571315920.jpg',
    'Levedura seca de cervejaria, óleo de linhaça, espirulina (Spirulina platensis), celulose microcristalina, polivinilpirrolidona, amido glicolato de sódio, aroma de bacon, biotina, dióxido de silício (sílica), DL-metionina, estearato de magnésio, zinco aminoácido quelato, vitamina A e vitamina E.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);

SET @produto_id = (
    SELECT id FROM produto WHERE codigo_produto = '000059'
);

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (
    peso_animal, quantidade_recomendada, produto_id
)
VALUES (
    'Conforme espécie/peso',
    'Seguir a orientação do médico-veterinário.',
    @produto_id
);

INSERT IGNORE INTO variacao_produto (
    tamanho, valor_custo, valor_venda, estoque_atual, produto_id
)
VALUES ('30 COMPRIMIDOS', 59.00, 84.99, 50, @produto_id);


-- LÍQUIDOS

-- Produto 000060 - Suplemento Vetnil Glicopan Pet 125 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000060', '7898053580142',
    'Suplemento Vetnil Glicopan Pet 125 ml', 'Vetnil',
    'Suplemento líquido com aminoácidos, vitaminas do complexo B e glicose, indicado para complementar a nutrição de cães e outros animais.',
    'https://images.petz.com.br/fotos/1663338133435.jpg',
    'Vitaminas B1, B6 e B12, pantotenato de cálcio, betaína, colina, leucina, fenilalanina, tirosina, treonina, valina, alanina, glicina, hidroxiprolina, metionina, prolina, lisina, cisteína, L-carnitina, serina, arginina, ácido aspártico, triptofano, ácido glutâmico, histidina, isoleucina e glicose.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2), (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('125 ML', 38.00, 54.99, 50, @produto_id);


-- Produto 000061 - Suplemento Organnact Nutrifull Dog 30 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000061', '7898053580196',
    'Suplemento Organnact Nutrifull Dog 30 ml', 'Organnact',
    'Suplemento líquido vitamínico e mineral para cães, formulado para complementar a ingestão de aminoácidos, vitaminas e minerais.',
    'https://images.petz.com.br/fotos/1639591922230.jpg',
    'Cloreto de colina, L-carnitina, DL-metionina, triptofano, vitaminas B1, B2 e B6, glicina, L-lisina, treonina, ácido fólico, ácido nicotínico, sulfato de ferro, selenito de sódio, sulfato de cobre, fosfato bicálcico, vitaminas D3, E, A e B12, maltodextrina e sorbitol.',
    FALSE, FALSE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 ML', 35.00, 49.99, 50, @produto_id);


-- Produto 000062 - Suplemento Vetnil Glicopan Gold 30 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000062', '7898053580197',
    'Suplemento Vetnil Glicopan Gold 30 ml', 'Vetnil',
    'Suplemento líquido energético com aminoácidos, vitaminas do complexo B e glicose para cães e gatos.',
    'https://images.petz.com.br/fotos/1663336412478.jpg',
    'Vitaminas B1, B6 e B12, pantotenato de cálcio, betaína, colina, aminoácidos essenciais e não essenciais, L-carnitina e glicose.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2), (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', '0,5 ml por kg de peso corporal ao dia.', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 ML', 42.00, 59.99, 50, @produto_id);


-- Produto 000063 - Suplemento Vetnil Hemolitan Pet 30 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000063', '7898053580198',
    'Suplemento Vetnil Hemolitan Pet 30 ml', 'Vetnil',
    'Suplemento líquido vitamínico e mineral para cães, destinado ao aporte de nutrientes envolvidos na formação e manutenção das células sanguíneas.',
    'https://images.petz.com.br/fotos/10007230000285-1.jpg',
    'Vitaminas B1, B2, B6, B12 e K3, pantotenato de cálcio, ácido nicotínico, ácido fólico, cobre, cobalto, ferro, zinco e glicose.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2), (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 ML', 32.00, 45.99, 50, @produto_id);


-- Produto 000064 - Suplemento Organnact Artroplus Dog Premium 90 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000064', '7898053580199',
    'Suplemento Organnact Artroplus Dog Premium 90 ml', 'Organnact',
    'Suplemento líquido para cães, desenvolvido para suporte nutricional das articulações.',
    'https://images.petz.com.br/fotos/1727461152210.jpg',
    'Colágeno Tipo II não desnaturado, sulfato de glicosamina, sulfato de condroitina, vitamina C, vitamina E, manganês aminoácido quelato, complexo selênio aminoácido, cúrcuma, extrato de yucca, aroma de carne, conservantes e espessante.',
    FALSE, FALSE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('90 ML', 65.00, 92.99, 50, @produto_id);

-- Produto 000065 - Suplemento Organnact Nutrifull Cat 30 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000065', '7898053580100',
    'Suplemento Organnact Nutrifull Cat 30 ml', 'Organnact',
    'Suplemento líquido para gatos com vitaminas, minerais, taurina e aminoácidos para complementar a alimentação.',
    'https://images.petz.com.br/fotos/1639591819323.jpg',
    'Óleo de peixe, óleo de soja refinado, niacina, retinol, tiamina, riboflavina, piridoxina, colecalciferol, sulfato ferroso monohidratado, DL-metionina, L-lisina, taurina, água, sorbitol, sorbato de potássio, propilparabeno, metilparabeno, carboximetilcelulose e BHT.',
    TRUE, FALSE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 ML', 33.00, 47.99, 50, @produto_id);


-- Produto 000066 - Suplemento Organnact Promum Defense Boost Cat 3 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000066', '7898053580101',
    'Suplemento Organnact Promum Defense Boost Cat 3 ml', 'Organnact',
    'Suplemento líquido para gatos com vitaminas, óleo de peixe, leveduras e zinco, destinado ao suporte nutricional.',
    'https://images.petz.com.br/fotos/1726691545329.jpg',
    'Acetato de DL-alfa-tocoferol, levedura de cana-de-açúcar inativada, levedura de cerveja inativada, óleo de peixe, parede celular de levedura, zinco aminoácido quelato, hidrolisado de fígado de aves, ácido ascórbico, ácido cítrico, BHT, tocoferóis, metilparabeno, propilparabeno, aroma de carne e goma xantana.',
    FALSE, FALSE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('3 ML', 24.00, 34.99, 50, @produto_id);


-- Produto 000067 - Suplemento Organnact Omega 3+6+D Cat 30 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000067', '7898053580102',
    'Suplemento Organnact Omega 3+6+D Cat 30 ml', 'Organnact',
    'Suplemento líquido para gatos com óleos e ácidos graxos ômega 3 e 6, além das vitaminas D e E.',
    'https://images.petz.com.br/fotos/1686157345660.jpg',
    'Amido de milho, BHT, benzoato de sódio, bissulfito de sódio, dióxido de silício, lecitina de soja, óleo refinado de peixe, sorbato de potássio, vitamina D e vitamina E.',
    TRUE, FALSE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 ML', 42.00, 59.99, 50, @produto_id);


-- Produto 000068 - Suplemento Avert Glicopet 30 ml
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000068', '7898053580103',
    'Suplemento Avert Glicopet 30 ml', 'Avert',
    'Suplemento líquido energético com aminoácidos, taurina, vitaminas e minerais para cães e gatos.',
    'https://images.petz.com.br/fotos/10007240000614_1749495431252.jpg',
    'Glicose, maltodextrina, arginina, histidina, isoleucina, metionina, cisteína, leucina, lisina, fenilalanina, tirosina, treonina, triptofano, valina, taurina, alanina, serina, glicina, ácido aspártico, glutamina, prolina, zinco aminoácido quelato, citrato de potássio, cloreto de sódio, picolinato de cromo, vitaminas B1, B2, B3, B5, B6 e B12, hidrolisado de fígado e benzoato de sódio.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1), (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', '1 ml por kg de peso corporal', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 ML', 34.00, 48.99, 50, @produto_id);


-- Produto 000069 - Suplemento Organnact Glicol Pet
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000069', '7898053580104',
    'Suplemento Organnact Glicol Pet', 'Organnact',
    'Suplemento líquido energético para cães e gatos, com aminoácidos, vitaminas do complexo B e componentes de origem vegetal.',
    'https://images.petz.com.br/fotos/1483037617601.jpg',
    'Proteína texturizada de soja, glicose, óleo de soja refinado, ácido pantotênico, cloreto de colina, vitaminas B1, B6 e B12, arginina, betaína, glicina, lisina, metionina, L-carnitina, prolina, lecitina de soja, caramelo, goma xantana, propilparabeno, sorbato de potássio, benzoato de sódio e água.',
    TRUE, FALSE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1), (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 ML', 36.00, 51.99, 50, @produto_id);

-- PÓ

-- Produto 000070 - Suplemento Avert Sarcopen Sachê 10 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000070', '7896112402756',
    'Suplemento Avert Sarcopen Sachê 10 g', 'Avert',
    'Suplemento em pó em sachê para cães e gatos, com proposta de suporte proteico e nutricional.',
    'https://images.petz.com.br/fotos/1628266292800.jpg', -- preencher com a URL direta da imagem do produto
    'Fórmula em pó de alto teor proteico, com aminoácidos de cadeia ramificada (BCAAs) e nutrientes para suporte nutricional. Composição detalhada não informada na página consultada.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2), (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', '1 sachê ao dia diluído em 20 a 30 ml de água', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('10 G', 166.99, 256.90, 50, @produto_id);

-- Produto 000071 - Suplemento Pet Milk 100 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000071', '7896112402106',
    'Suplemento Pet Milk 100 g', 'Vetnil',
    'Substituto lácteo em pó para cães e gatos, indicado como complemento alimentar especialmente em fases iniciais da vida.',
    'https://images.petz.com.br/fotos/1715176715873.jpg', -- preencher com a URL direta da imagem do produto
    'Caseinato de cálcio e sódio, creme em pó, concentrado proteico de soro de leite, leite em pó desnatado, ovo em pó, levedura de cana-de-açúcar hidrolisada, fosfato bicálcico, carbonato de cálcio, cloreto de potássio, ácido fólico, ácido nicotínico, prebiótico e aroma de baunilha.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2), (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', '1 medida para cada 40 ml de água morna.', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('100 G', 72.14, 110.99, 50, @produto_id);

-- Produto 000072 - Suplemento Vetnil Nutralife Intensiv
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000072', '7896112402107',
    'Suplemento Vetnil Nutralife Intensiv', 'Vetnil',
    'Suplemento nutricional em pó para cães, destinado ao suporte alimentar intensivo.',
    'https://images.petz.com.br/fotos/1663337234734.jpg', -- preencher com a URL direta da imagem do produto
    'Açúcar de cana, proteína isolada de soja, concentrado proteico de soro de leite, maltodextrina, gordura vegetal hidrogenada, xarope de glucose, caseinato de cálcio, óleo de linhaça, fosfatos, cloreto de potássio, sulfato de magnésio, lecitina de soja, vitaminas (A, D3, E, K3, C e complexo B), minerais quelatados (ferro, cobre, zinco, manganês e selênio), aminoácidos (L-glutamina, L-arginina e taurina), prebióticos (FOS, MOS e beta-glucanos), colina, betaína e aroma de baunilha.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('300 G', 85.00, 121.99, 50, @produto_id);

-- Produto 000073 - Suplemento Avert Pet Protein em Pó 300 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000073', '7896112402108',
    'Suplemento Avert Pet Protein em Pó 300 g', 'Avert',
    'Suplemento proteico em pó para cães e gatos, formulado para complementar a ingestão de proteínas.',
    'https://images.petz.com.br/fotos/1660224957331.jpg', -- preencher com a URL direta da imagem do produto
    ' Albumina de ovo, proteína isolada de soja, concentrado proteico de soro de leite, L-histidina, L-arginina, DL-metionina, L-triptofano, L-isoleucina, L-leucina, L-taurina, L-valina, piridoxina (vitamina B6), maltodextrina, aroma de bacon e dióxido de silício.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2), (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('300 G', 102.00, 145.99, 50, @produto_id);

-- Produto 000074 - Suplemento Organnact Promun Cat 50 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000074', '7896112402109',
    'Suplemento Organnact Promun Cat 50 g', 'Organnact',
    'Suplemento em pó para gatos com aminoácidos, levedura, vitaminas e zinco para suporte nutricional.',
    'https://images.petz.com.br/fotos/1639594129510.jpg', -- preencher com a URL direta da imagem do produto
    'Treonina, taurina, glutamina, Saccharomyces cerevisiae, vitamina C, óxido de zinco, maltodextrina, metionina, vitamina E, parede celular de levedura, triptofano, vitamina A e L-lisina.',
    FALSE, FALSE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('50 G', 55.11, 84.79, 50, @produto_id);

-- Produto 000075 - Suplemento Organnact Rennapro Cat 60 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000075', '7896112402110',
    'Suplemento Organnact Rennapro Cat 60 g', 'Organnact',
    'Suplemento em pó para gatos, destinado ao suporte nutricional específico conforme a proposta da linha Rennapro.',
    'https://images.petz.com.br/fotos/1686160487600.jpg', -- preencher com a URL direta da imagem do produto
    'Formulado com óleo de peixe, levedura de cervejaria, vitaminas (E, C, B12, B1, B2, niacina, biotina, ácido fólico), aminoácidos e compostos funcionais como quitosana, inulina, taurina e astaxantina.',
    FALSE, FALSE, TRUE,
    3, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('60 G', 68.00, 97.99, 50, @produto_id);

-- Produto 000076 - Suplemento Spirulina Nutrisana 75 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000076', '7896112402111',
    'Suplemento Spirulina Nutrisana 75 g', 'Nutrisana / Mundo Animal',
    'Suplemento em pó à base de spirulina para cães e gatos, utilizado como complemento nutricional.',
    'https://images.petz.com.br/fotos/1562873019136.jpg', -- preencher com a URL direta da imagem do produto
    'Spirulina (Arthrospira platensis), fonte de proteínas, aminoácidos, pigmentos naturais e micronutrientes.',
    FALSE, FALSE, TRUE,
    2, 3, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário.', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('75 G', 45.50, 70.00, 50, @produto_id);

-- Produto 000077 - Suplemento Munnomax Nutrisana 80 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000077', '7896112402112',
    'Suplemento Munnomax Nutrisana 80 g', 'Nutrisana / Mundo Animal',
    'Suplemento em pó para cães e gatos com betaglucanas, MOS, glutamina, vitaminas e minerais.',
    'https://images.petz.com.br/fotos/1562869861954.jpg', -- preencher com a URL direta da imagem do produto
    'Betacaroteno, betaglucanas 1-3 e 1-6, L-glutamina, MOS, proteína bruta, selênio, vitaminas C e E e zinco.',
    FALSE, FALSE, TRUE,
    2, 3, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('80 G', 63.69, 97.99, 50, @produto_id);

-- Produto 000078 - Suplemento Vetnil Organew 100 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000078', '7896112402113',
    'Suplemento Vetnil Organew 100 g', 'Vetnil',
    'Suplemento em pó prebiótico e probiótico para cães e gatos, com vitaminas e aminoácidos.',
    'https://images.petz.com.br/fotos/10007240000027-1.jpg', -- preencher com a URL direta da imagem do produto
    'Niacina, levedura de cana-de-açúcar inativada, vitaminas B1, B2, B6 e B12, biotina, ácido fólico, cloreto de colina, L-lisina, DL-metionina, aroma de melaço, amido de milho, prebiótico, probiótico, dióxido de silício, BHT e fosfato tricálcico.',
    TRUE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('100 G', 76.04, 116.99, 50, @produto_id);

-- TABLETES MASTIGÁVEIS

-- Produto 000079 - Suplemento Happy Flora 30 Tabletes 84 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000079', '7908471130114',
    'Suplemento Happy Flora 30 Tabletes 84 g', 'Happy',
    'Suplemento mastigável para cães com probióticos, prebiótico e glutamina para auxiliar no equilíbrio da microbiota intestinal.',
    'https://images.petz.com.br/fotos/10007240000644_1776875477171.jpg', -- preencher com a URL direta da imagem do produto
    'Cinco cepas probióticas, prebiótico e glutamina.',
    FALSE, FALSE, TRUE,
    2, 3, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', '1 tablete para cada 10 kg de peso corporal', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 TABLETES', 26.83, 41.29, 50, @produto_id);

-- Produto 000080 - Suplemento Happy Bones 30 Tabletes 84 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000080', '7908471130115',
    'Suplemento Happy Bones 30 Tabletes 84 g', 'Happy',
    'Suplemento mastigável para cães com componentes destinados ao suporte nutricional das articulações.',
    'https://images.petz.com.br/fotos/10007240000640_1775751037567.jpg', -- preencher com a URL direta da imagem do produto
    'Glicosamina, colágeno tipo II e MSM (metilsulfonilmetano).',
    FALSE, FALSE, TRUE,
    2, 3, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', '1 tablete para cada 10 kg de peso corporal', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 TABLETES', 27.29, 41.99, 50, @produto_id);

-- Produto 000081 - Suplemento Happy Glow 30 Tabletes 84 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000081', '7908471130116',
    'Suplemento Happy Glow 30 Tabletes 84 g', 'Happy',
    'Suplemento mastigável para cães com nutrientes que auxiliam na manutenção da pele e da pelagem.',
    'https://images.petz.com.br/fotos/10007240000643_1773237332656.jpg', -- preencher com a URL direta da imagem do produto
    'Biotina, zinco, vitamina E, ômega 3 e colágeno.',
    FALSE, FALSE, TRUE,
    2, 3, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário.', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 TABLETES', 27.29, 41.99, 50, @produto_id);

-- Produto 000082 - Suplemento Happy Zen 30 Tabletes 84 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000082', '7908471130117',
    'Suplemento Happy Zen 30 Tabletes 84 g', 'Happy',
    'Suplemento mastigável para cães com ingredientes associados ao relaxamento e ao bem-estar.',
    'https://images.petz.com.br/fotos/10007240000641_1773231794370.jpg', -- preencher com a URL direta da imagem do produto
    'Valeriana, camomila, passiflora, triptofano e teanina.',
    FALSE, FALSE, TRUE,
    2, 3, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', '1 tablete para cada 10 kg de peso corporal', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 TABLETES', 27.16, 44.79, 50, @produto_id);

-- Produto 000083 - Suplemento Happy Days 30 Tabletes 84 g
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000083', '7908471130118',
    'Suplemento Happy Days 30 Tabletes 84 g', 'Happy',
    'Suplemento mastigável multivitamínico para cães, com vitaminas, minerais e probiótico.',
    'https://images.petz.com.br/fotos/10007240000642_1773232936999.jpg', -- preencher com a URL direta da imagem do produto
    'Vitaminas (13), minerais (9) e Lactobacillus.',
    FALSE, FALSE, TRUE,
    2, 3, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', '1 tablete para cada 10 kg de peso corporal', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 TABLETES', 28.65, 44.09, 50, @produto_id);

-- TABLETES MASTIGÁVEIS

-- Produto 000084 - Suplemento Calminvet 20 Comprimidos
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000084', '7908471130119',
    'Suplemento Calminvet 20 Comprimidos', 'Calminvet',
    'Suplemento em comprimidos para cães e gatos, com extratos vegetais, magnésio, triptofano e vitaminas para suporte ao bem-estar.',
    'https://images.petz.com.br/fotos/1656618824246.jpg', -- preencher com a URL direta da imagem do produto
    'Extrato de camomila, extrato de passiflora, tintura de valeriana, magnésio, nicotinamida (B3), triptofano e vitaminas B1 e B6.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 5 kg', '1/2 comprimido ao dia', @produto_id),
    ('6 a 10 kg', '1 comprimido ao dia', @produto_id),
    ('11 a 20 kg', '2 comprimidos ao dia', @produto_id),
    ('Acima de 20 kg', '1 comprimido para cada 10 kg', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('20 TABLETES', 36.98, 56.90, 50, @produto_id);

-- Produto 000085 - Suplemento Ourofino Condromax
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000085', '7908471130120',
    'Suplemento Ourofino Condromax', 'Ourofino',
    'Suplemento mastigável para cães e gatos, destinado ao suporte nutricional das articulações.',
    'https://images.petz.com.br/fotos/10007240000253_1775164455871.jpg', -- preencher com a URL direta da imagem do produto
    'Zinco Aminoácido Quelato, Manganês Aminoácido Quelato, Dióxido de Silício, Aditivo Aromatizante Artificial, Sulfato de Glicosamina, Sulfato de Condroitina, Aglutinante, Cobre Aminoácido Quelato, Aroma de Leite, Sacarina Sódica. Eventuais substitutivos: não há.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES ('Conforme espécie/peso', 'Consultar o médico-veterinário', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('30 TABLETES', 100.75, 154.99, 50, @produto_id);

-- Produto 000086 - Suplemento Bulvitan Silimavet
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000086', '7908471130121',
    'Suplemento Bulvitan Silimavet', 'Bulvitan',
    'Suplemento em comprimidos para cães e gatos com silimarina, aminoácidos e vitaminas do complexo B.',
    'https://images.petz.com.br/fotos/1658244117124.jpg', -- preencher com a URL direta da imagem do produto
    'Extrato de alcachofra, extrato de cardo-mariano (silimarina), cisteína, arginina, glicina, colina, ácido glutâmico, taurina, inositol, metionina e vitaminas B1, B2, B6 e B12.',
    FALSE, FALSE, TRUE,
    2, 5, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 5 kg', '1/2 comprimido ao dia', @produto_id),
    ('6 a 10 kg', '1 comprimido ao dia', @produto_id),
    ('11 a 20 kg', '2 comprimidos ao dia', @produto_id),
    ('Acima de 20 kg', '1 comprimido para cada 10 kg, conforme fabricante', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('20 TABLETES', 63.63, 97.90, 50, @produto_id);

-- Produto 000087 - Suplemento Organnact Compplet Mix A-Z Tabs 60 Tabletes
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000087', '7908471130122',
    'Suplemento Organnact Compplet Mix A-Z Tabs 60 Tabletes', 'Organnact',
    'Suplemento mastigável multivitamínico e mineral para cães e gatos, com aminoácidos e nutrientes variados.',
    'https://images.petz.com.br/fotos/1631712349191.jpg', -- preencher com a URL direta da imagem do produto
    'Óleos, minerais, vitaminas, aminoácidos, taurina, L-carnitina e L-glutamina.',
    FALSE, FALSE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1), (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 5 kg', '1 tablete', @produto_id),
    ('5 a 10 kg', '2 tabletes', @produto_id),
    ('10 a 15 kg', '3 tabletes', @produto_id),
    ('15 a 20 kg', '4 tabletes, conforme fabricante', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('60 TABLETES', 77.44, 72.99, 50, @produto_id);

-- Produto 000088 - Suplemento Nutrafases Probiótico 45 Tabletes
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000088', '7908471130123',
    'Suplemento Nutrafases Probiótico 45 Tabletes', 'Nutrafases',
    'Suplemento mastigável probiótico para gatos, com vitaminas, minerais, aminoácidos, prebióticos e microrganismos benéficos.',
    'https://images.petz.com.br/fotos/1700233293667.jpg', -- preencher com a URL direta da imagem do produto
    'Vitaminas, minerais, aminoácidos, FOS, levedura, bactérias probióticas, hidrolisado proteico animal, leite em pó integral, farelo de trigo e dextrose.',
    TRUE, TRUE, TRUE,
    2, 1, 'SUPLEMENTO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO suplemento (produto_id, forma_apresentacao_id)
VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 5 kg', '1 tablete', @produto_id),
    ('Até 10 kg', '2 tabletes', @produto_id),
    ('Até 15 kg', '3 tabletes', @produto_id),
    ('Até 20 kg', '4 tabletes, conforme fabricante', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES ('45 TABLETES', 64.34, 98.99, 50, @produto_id);

-- BIFINHOS

-- Referência: https://www.petz.com.br/produto/bifinho-selections-for-pets-strip-mini-para-caes-sabor-carne-500-g-187550
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000089', '7000124000000',
    'Selections for Pets Strip Mini sabor carne', 'Selections For Pets',
    'Selections for Pets Strip Mini sabor carne é um bifinho indicado para cães, com sabor de carne. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/1701974898933.jpg',
    'Carne mecanicamente separada de aves, pulmão e fígado suínos, zeólita, hemoglobina desidratada bovina, sacarose, cloreto de sódio, farinha de carne e ossos bovinos, farelo de arroz, fibra de colágeno, goma guar, glicerina, antioxidantes e conservantes.', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Pequeno porte', '2 bifinhos', @produto_id),
    ('Médio porte', '4 bifinhos', @produto_id),
    ('Grande porte', '6 bifinhos', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('500 G', 16.54, 33.09, 50, @produto_id);

-- Produto 000090
-- Categoria: Bifinho
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/biscoito-bio-dog-para-caes-adultos-e-filhotes-gourmet-soft-strips-100g-72512
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000090', '7000125000000',
    'Bio Dog Gourmet Soft Strips', 'Bio Dog',
    'Bio Dog Gourmet Soft Strips é um bifinho indicado para cães, com sabor de frango. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/1722955362206.jpg',
    'Carne desidratada de frango, proteína de amendoim, amido de tapioca, sal e glicerina.', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Até 5 kg', '1 unidade', @produto_id),
    ('5 kg a 10 kg', '2 unidades', @produto_id),
    ('Acima de 10 kg', '3 unidades', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('100 G', 15.95, 31.99, 50, @produto_id);

-- Produto 000091
-- Categoria: Bifinho
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/snack-biodog-gourmet-sensitive-para-caes-100-g-199733
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000091', '7000126000000',
    'BioDog Gourmet Sensitive', 'BioDog',
    'BioDog Gourmet Sensitive é um bifinho indicado para cães, com sabor de cordeiro. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/10003280001050_1750685774017.jpg',
    'Carne desidratada de pato, carne desidratada de cordeiro, proteína de soja, farelo de ervilha, amido de tapioca, sal, glicerina e corante natural carmim de cochonilha.', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 5);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Até 5 kg', '1 unidade', @produto_id),
    ('5 kg a 10 kg', '2 unidades', @produto_id),
    ('Acima de 10 kg', '3 unidades', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('100 G', 16.50, 32.99, 50, @produto_id);

-- Produto 000092
-- Categoria: Bifinho
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/snack-barkkies-chicken-filet-para-caes-100g-156579
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000092', '7000127000000',
    'Barkkies Chicken Filet', 'Barkkies',
    'Barkkies Chicken Filet é um bifinho indicado para cães, com sabor de frango. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/1596036936871.jpg',
    'Filé de frango desidratado', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Até 5 kg', '1 unidade', @produto_id),
    ('5 kg a 10 kg', '2 unidades', @produto_id),
    ('Acima de 10 kg', '3 unidades', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('100 G', 13.00, 19.50, 50, @produto_id);

-- Produto 000093
-- Categoria: Bifinho
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/snack-kadi-para-caes-sabor-banana-e-quinoa-55g-146103
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000093', '7000128000000',
    'Kadi sabor banana e quinoa', 'Kadi',
    'Kadi sabor banana e quinoa é um bifinho indicado para cães, com sabor de frutas. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/1642622857863.jpg',
    'Miúdos bovinos, carne mecanicamente separada de aves, proteína de soja, glicerina, quinoa, amido, glicose, chia, banana desidratada, sal, sorbato de potássio e antioxidante ácido cítrico.', TRUE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 10);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Até 5 kg', '1 unidade', @produto_id),
    ('5 kg a 10 kg', '2 unidades', @produto_id),
    ('Acima de 10 kg', '3 unidades', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('55 G', 2.24, 4.49, 50, @produto_id);

-- Produto 000094
-- Categoria: Bifinho
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/petisco-just-cubos-de-pato-para-caes-e-gatos-55g-169199
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000094', '7000129000000',
    'Just Cubos de Pato', 'Just',
    'Just Cubos de Pato é um bifinho indicado para gatos, com sabor de sem sabor. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/1630355815978.jpg',
    'Peito de Pato, Proteína de Soja, Amido de Milho, Glicerina Vegetal, Sorbitol e Farinha de trigo.', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Gato adulto', 'Não exceder 5%', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('55 G', 10.97, 16.46, 50, @produto_id);

-- Produto 000095
-- Categoria: Bifinho
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/snack-kelcat-stick-protein-para-gatos-sabor-carne-30-g-207958
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000095', '7000130000000',
    'Kelcat Stick Protein sabor carne', 'Kelcat',
    'Kelcat Stick Protein sabor carne é um bifinho indicado para gatos, com sabor de carne. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/20003280000228_1764706071511.jpg',
    'Carne mecanicamente separada de aves, farinha de vísceras de aves, celulose em pó, farinha de arroz, glicerina, fécula de mandioca, colágeno bovino em pó, cloreto de sódio (sal comum), taurina, ácido fosfórico, sorbato de potássio, subproduto da extração da Lcistina, glicina, metionina, dextrose, difosfato tetrassódico, óleo de girassol, fumaça líquida, antioxidante BHA e BHT, aroma de carne (mín. 0,01%) e corante caramelo', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 2);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 2);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Gato adulto', 'Não exceder 5%', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('30 G', 3.99, 7.99, 50, @produto_id);

-- Produto 000096
-- Categoria: Bifinho
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/petisco-just-steak-de-frango-cozido-para-caes-e-gatos-169201
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000096', '7000131000000',
    'Just Steak de Frango Cozido', 'Just',
    'Just Steak de Frango Cozido é um bifinho indicado para gatos, com sabor de frango. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/1630355154142.jpg',
    'Peito de Frango, Amido de Milho e Sorbito', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Gato adulto', 'Não exceder 5%', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('55 G', 10.97, 16.46, 50, @produto_id);

-- Produto 000097
-- Categoria: Bifinho
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/snack-petitos-para-gatos-sticks-sabor-salmao-30g-95164
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000097', '7000132000000',
    'Petitos Sticks sabor salmão', 'Petitos',
    'Petitos Sticks sabor salmão é um bifinho indicado para gatos, com sabor de peixe. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/20003280000056_1765278877636.jpg',
    'Carne bovina fresca, fígado de frango, farinha de peixe, cloreto de sódio, farinha de carne, goma xantana, gelatina, hemácias, hexametafosfato de sódio, premix vitamínico mineral, dextrose, aditivo antioxidante, mananoligossacarídeos, sorbato de potássio, glicerina e aroma de carne.', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 4);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Gato adulto', 'Não exceder 5%', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('30 G', 2.99, 5.99, 50, @produto_id);

-- Produto 000098
-- Categoria: Bifinho
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/petisco-brinquedo-wow-pet-food-cat-weggs-para-gatos-sabor-frango-com-catnip-15g-190907
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000098', '7000133000000',
    'Wow Pet Food Cat Weggs', 'Wow Pet Food',
    'Wow Pet Food Cat Weggs é um bifinho indicado para gatos, com sabor de frango. Pode ser oferecido como agrado ou recompensa, respeitando a quantidade diária recomendada e sem substituir a alimentação completa. Consulte a embalagem para orientações específicas de conservação e oferta.', 'https://images.petz.com.br/fotos/1721143173259.jpg',
    'Fécula de mandioca, frango e catnip', FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Gato adulto', 'Não exceder 5%', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('15 G', 9.18, 13.77, 50, @produto_id);

-- Produto 000099
-- Categoria: Biscoitos e Snacks
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000099', '7891234567134',
    'Biscoito Nutrifresh Natural Camomila, Maracujá e Ervilha',
    'Nutrifresh',
    'Biscoito crocante para cães, elaborado com farinha de trigo, ingredientes vegetais, camomila e maracujá. Possui prebióticos, vitaminas e minerais. Indicado como agrado ou recompensa durante o treinamento.',
    'https://images.petz.com.br/fotos/1701973585595.jpg',
    'Farinha de trigo, farinha de trigo integral, óleo de aves, farelo de trigo, sacarose, hidrolisado de fígado de aves, hexametafosfato de sódio, maracujá, farinha de ervilha, mannan-oligossacarídeos, fruto-oligossacarídeos, extrato de yucca, extrato de maracujá, camomila, extrato de alecrim, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 3), (@produto_id, 10);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 5 kg', '1 biscoito por dia', @produto_id),
    ('5,1 a 10 kg', '2 biscoitos por dia', @produto_id),
    ('10,1 a 20 kg', '3 biscoitos por dia', @produto_id),
    ('20,1 a 30 kg', '4 biscoitos por dia', @produto_id),
    ('30,1 a 40 kg', '5 biscoitos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('150 G', 7.00, 13.99, 50, @produto_id);


-- Produto 000100
-- Categoria: Biscoitos e Snacks
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000100', '7891234567135',
    'Biscoito Nutrifresh Natural Blueberry, Amora e Framboesa',
    'Nutrifresh',
    'Biscoito crocante para cães adultos, com frutas vermelhas, vitaminas, minerais e prebióticos. Indicado para oferecer como agrado e recompensa. Não possui adição de conservantes ou corantes artificiais.',
    'https://images.petz.com.br/fotos/1701975920638.jpg',
    'Farinha de trigo, farinha de trigo integral, óleo de aves, farelo de trigo, sacarose, hidrolisado de fígado de aves, amora, framboesa, morango, blueberry, hexametafosfato de sódio, mannan-oligossacarídeos, extrato de alecrim, aroma de frutas vermelhas, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 10);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 5 kg', '1 biscoito por dia', @produto_id),
    ('5,1 a 10 kg', '2 biscoitos por dia', @produto_id),
    ('10,1 a 20 kg', '3 biscoitos por dia', @produto_id),
    ('20,1 a 30 kg', '4 biscoitos por dia', @produto_id),
    ('30,1 a 40 kg', '5 biscoitos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('150 G', 7.00, 13.99, 50, @produto_id);


-- Produto 000101
-- Categoria: Biscoitos e Snacks
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000101', '7891234567136',
    'Biscoito Nutrifresh Natural Brócolis, Cenoura e Beterraba',
    'Nutrifresh',
    'Biscoito crocante para cães com ingredientes vegetais, desenvolvido para servir como agrado e recompensa. Possui vitaminas, minerais e prebióticos, combinando vegetais como brócolis, cenoura e beterraba.',
    'https://images.petz.com.br/fotos/1701971395926.jpg',
    'Farinha de trigo, farinha de trigo integral, óleo de aves, farelo de trigo, sacarose, hidrolisado de fígado de aves, brócolis, cenoura, beterraba, hexametafosfato de sódio, mannan-oligossacarídeos, extrato de alecrim, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 5 kg', '1 biscoito por dia', @produto_id),
    ('5,1 a 10 kg', '2 biscoitos por dia', @produto_id),
    ('10,1 a 20 kg', '3 biscoitos por dia', @produto_id),
    ('20,1 a 30 kg', '4 biscoitos por dia', @produto_id),
    ('30,1 a 40 kg', '5 biscoitos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('150 G', 7.00, 13.99, 50, @produto_id);


-- Produto 000102
-- Categoria: Biscoitos e Snacks
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000102', '7891234567137',
    'Snack Nutrifresh Crocante Carne com Mandioca',
    'Nutrifresh',
    'Snack crocante para cães adultos, elaborado com ingredientes de origem animal e mandioca. Possui textura desidratada e pode ser oferecido como recompensa, agrado ou durante atividades de treinamento.',
    'https://images.petz.com.br/fotos/10003280001055_1744659144108.jpg',
    'Carne desidratada de bovino, carne mecanicamente separada de bovino, pulmão suíno, mandioca, óleo de origem animal e ingredientes utilizados no processamento de snacks desidratados.',
    FALSE, FALSE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Pequeno porte', '20 g por dia', @produto_id),
    ('Médio porte', '30 g por dia', @produto_id),
    ('Grande porte', '40 g por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('100 G', 12.50, 24.99, 50, @produto_id);


-- Produto 000103
-- Categoria: Biscoitos e Snacks
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000103', '7891234567138',
    'Snack Nutrifresh Crocante Sabor Cordeiro',
    'Nutrifresh',
    'Snack natural crocante para cães, elaborado com ingredientes de origem animal, incluindo cordeiro. Rico em proteínas e indicado como recompensa, agrado ou mimo. Pode ser utilizado durante o treinamento.',
    'https://images.petz.com.br/fotos/1723563716472.jpg',
    'Recorte de ovino, pulmão de ovino e carne mecanicamente separada de frango.',
    FALSE, FALSE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Pequeno porte', '10 g por dia', @produto_id),
    ('Médio porte', '15 g por dia', @produto_id),
    ('Grande porte', '20 g por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('100 G', 12.50, 24.99, 50, @produto_id);


-- Produto 000104
-- Categoria: Biscoitos e Snacks
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000104', '7891234567139',
    'Nugget Cansei de Ser Gato Sabor Salmão',
    'Cansei de Ser Gato',
    'Petisco crocante para gatos com sabor de salmão. Desenvolvido para ser oferecido como agrado ou recompensa, possui formato pequeno e textura crocante. Contém proteínas de origem animal, taurina, vitaminas e minerais.',
    'https://images.petz.com.br/fotos/20003280000208_1739995793858.jpg',
    'Farinha de vísceras de aves, farinha de trigo, quirera de arroz, farelo de trigo, aroma de salmão, óleo de aves, levedura hidrolisada de cervejaria, hidrolisado de fígado de suínos, polpa desidratada de beterraba, fibra de cana-de-açúcar, amido de mandioca, goma alginato, parede celular de leveduras, bentonita, taurina, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 4 kg', 'Até 10 unidades por dia', @produto_id),
    ('Acima de 4 kg', 'Até 10 unidades por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('40 G', 4.00, 7.99, 50, @produto_id);


-- Produto 000105
-- Categoria: Biscoitos e Snacks
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000105', '7891234567140',
    'Nugget Cansei de Ser Gato Sabor Carne',
    'Cansei de Ser Gato',
    'Petisco crocante para gatos com aroma de carne. Possui formato pequeno e é indicado para agrados e recompensas diárias. Sua composição contém proteínas de origem animal, taurina, vitaminas e minerais.',
    'https://images.petz.com.br/fotos/20003280000206_1739995668854.jpg',
    'Farinha de vísceras de aves, farinha de trigo, quirera de arroz, farelo de trigo, óleo de aves, levedura hidrolisada de cervejaria, hidrolisado de fígado de suínos, polpa desidratada de beterraba, fibra de cana-de-açúcar, aroma de carne, amido de mandioca, goma alginato, parede celular de leveduras, bentonita, taurina, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 4 kg', 'Até 10 unidades por dia', @produto_id),
    ('Acima de 4 kg', 'Até 10 unidades por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('40 G', 4.00, 7.99, 50, @produto_id);


-- Produto 000106
-- Categoria: Biscoitos e Snacks
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000106', '7891234567141',
    'Nugget Cansei de Ser Gato Sabor Frango',
    'Cansei de Ser Gato',
    'Petisco crocante para gatos com sabor de frango. Apresenta formato pequeno e é indicado para oferecer como agrado ou recompensa. Contém proteínas de origem animal, taurina, vitaminas e minerais.',
    'https://images.petz.com.br/fotos/20003280000207_1739995737026.jpg',
    'Farinha de vísceras de aves, farinha de trigo, quirera de arroz, farelo de trigo, óleo de aves, levedura hidrolisada de cervejaria, hidrolisado de fígado de suínos, polpa desidratada de beterraba, fibra de cana-de-açúcar, amido de mandioca, goma alginato, parede celular de leveduras, bentonita, taurina, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 4 kg', 'Até 10 unidades por dia', @produto_id),
    ('Acima de 4 kg', 'Até 10 unidades por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('40 G', 4.00, 7.99, 50, @produto_id);


-- Produto 000107
-- Categoria: Biscoitos e Snacks
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000107', '7891234567142',
    'Nugget Cansei de Ser Gato Sabor Leite',
    'Cansei de Ser Gato',
    'Petisco crocante para gatos com aroma de leite. Indicado para oferecer como agrado ou recompensa diária. Possui formato pequeno e contém ingredientes de origem animal, taurina, vitaminas e minerais.',
    'https://images.petz.com.br/fotos/20003280000225_1766068252901.jpg',
    'Farinha de vísceras de aves, farinha de trigo, quirera de arroz, farelo de trigo, óleo de aves, levedura hidrolisada de cervejaria, hidrolisado de fígado de suínos, polpa desidratada de beterraba, fibra de cana-de-açúcar, amido de mandioca, aroma de leite, goma alginato, parede celular de leveduras, bentonita, taurina, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 4 kg', 'Até 10 unidades por dia', @produto_id),
    ('Acima de 4 kg', 'Até 10 unidades por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('40 G', 4.00, 7.99, 50, @produto_id);


-- Produto 000108
-- Categoria: Biscoitos e Snacks
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000108', '7891234567143',
    'Nugget Cansei de Ser Gato Sabor Requeijão',
    'Cansei de Ser Gato',
    'Petisco crocante para gatos com sabor de requeijão. Desenvolvido para servir como agrado ou recompensa diária. Possui formato pequeno e contém proteínas de origem animal, taurina, vitaminas e minerais.',
    'https://images.petz.com.br/fotos/20003280000230_1773263436713.jpg',
    'Farinha de vísceras de aves, farinha de trigo, quirera de arroz, farelo de trigo, óleo de aves, levedura hidrolisada de cervejaria, hidrolisado de fígado de suínos, polpa desidratada de beterraba, fibra de cana-de-açúcar, amido de mandioca, requeijão, alginato de cálcio, taurina, vitaminas e minerais.',
    FALSE, TRUE, TRUE, 2, 1, 'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 8);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Até 4 kg', 'Até 10 unidades por dia', @produto_id),
    ('Acima de 4 kg', 'Até 10 unidades por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('40 G', 4.00, 7.99, 50, @produto_id);

-- Produto 000109
-- Categoria: Molhos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/molho-zee-dog-kitchen-topper-para-caes-sabor-carne-300-g-203676
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000109', '7000144000000',
    'Zee.Dog Kitchen Topper sabor carne', 'Zee.Dog Kitchen',
    'Zee.Dog Kitchen Topper sabor carne é um molho cremoso indicado para cães de todos os portes e fases da vida, a partir dos 4 meses. Elaborado com coração suíno, batata, abóbora e arroz integral, pode ser misturado à ração seca para adicionar sabor e textura à refeição. Após aberto, deve ser mantido refrigerado e consumido em até 5 dias.',
    'https://images.petz.com.br/fotos/10001300000060_1751660395745.jpg',
    'Coração de suíno (mín. 20%), batata, abóbora, arroz integral, mandioquinha, água, manjericão desidratado, goma xantana, extrato de chá verde, extrato de hortelã, extrato de alecrim e tocoferóis.',
    FALSE, FALSE, TRUE,
    2, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada
(peso_animal, quantidade_recomendada, produto_id)
VALUES
('1 a 5 kg', '30 a 60 g (1 a 2 colheres por dia)', @produto_id),
('6 a 10 kg', '90 a 120 g (3 a 4 colheres por dia)', @produto_id),
('11 a 20 kg', '150 a 180 g (5 a 6 colheres por dia)', @produto_id),
('Acima de 20 kg', '210 g (7 colheres por dia)', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('300 G', 13.99, 20.99, 50, @produto_id);


-- Produto 000110
-- Categoria: Molhos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/molho-zee-dog-kitchen-topper-para-caes-sabor-frango-300-g-203677
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000110', '7000145000000',
    'Zee.Dog Kitchen Topper sabor frango', 'Zee.Dog Kitchen',
    'Zee.Dog Kitchen Topper sabor frango é um molho cremoso indicado para cães de todos os portes e fases da vida, a partir dos 4 meses. Possui moela de frango, batata-doce, abóbora, arroz integral e vegetais. Pode ser misturado à ração seca para deixá-la mais saborosa e proporcionar uma textura diferente à refeição. Após aberto, deve ser mantido refrigerado e consumido em até 5 dias.',
    'https://images.petz.com.br/fotos/10001300000061_1751660462764.jpg',
    'Carne de frango (moela, mín. 20%), batata-doce, abóbora, arroz integral, cenoura, mandioquinha, água, orégano desidratado, goma xantana, extrato de chá verde, extrato de hortelã, extrato de alecrim e tocoferóis.',
    FALSE, FALSE, TRUE,
    2, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada
(peso_animal, quantidade_recomendada, produto_id)
VALUES
('1 a 5 kg', '30 a 60 g (1 a 2 colheres por dia)', @produto_id),
('6 a 10 kg', '90 a 120 g (3 a 4 colheres por dia)', @produto_id),
('11 a 20 kg', '150 a 180 g (5 a 6 colheres por dia)', @produto_id),
('Acima de 20 kg', '210 g (7 colheres por dia)', @produto_id);

INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('300 G', 13.99, 20.99, 50, @produto_id);


-- Produto 000111
-- Categoria: Molhos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/molho-natural-pet-delicia-carne-para-caes-100-g-181628
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000111', '7000146000000',
    'Pet Delícia Natural sabor carne', 'Pet Delícia',
    'Pet Delícia Natural sabor carne é um molho úmido complementar indicado para cães de todas as fases da vida. Preparado com carne bovina, coração e língua bovina, além de vegetais e ingredientes naturais, pode ser misturado à ração ou oferecido como agrado. Contém colágeno e ômegas 3 e 6. Após aberto, deve ser mantido refrigerado e consumido em até 4 dias.',
    'https://images.petz.com.br/fotos/10003300000299_1752671740816.jpg',
    'Água, carne bovina, coração bovino, língua bovina, chuchu, beterraba, cenoura, ovos, brócolis, fécula de mandioca, chia, óleo de girassol, lecitina de soja não transgênica, colágeno (mín. 0,25%), goma xantana e algas em pó. Eventuais substitutos: lecitina de girassol.',
    FALSE, FALSE, TRUE,
    2, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Até 10 kg', 'Até 1 lata por dia', @produto_id),
    ('10 kg a 30 kg', 'Até 2 latas por dia', @produto_id),
    ('Acima de 30 kg', 'Até 3 latas por dia', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('100 G', 7.70, 11.55, 50, @produto_id);


-- Produto 000112
-- Categoria: Molhos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/molho-para-racao-ipet-barbecao-original-sabor-churrasco-250g-174859
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000112', '7000147000000',
    'iPet Barbecão Original sabor churrasco', 'iPet',
    'iPet Barbecão Original sabor churrasco é um molho líquido e cremoso indicado para cães. Desenvolvido para complementar a alimentação e deixar a ração mais atrativa, possui aroma de barbecue. Deve ser agitado antes de usar e pode ser misturado à ração na proporção indicada pelo fabricante.',
    'https://images.petz.com.br/fotos/1645477049044.jpg',
    'Água, hidrolisado de fígado suíno, goma xantana, cloreto de sódio, açúcar, ácido lático, ácido sórbico, BHT, propilgalato, corante caramelo e aroma de barbecue.',
    TRUE, FALSE, TRUE,
    1, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES
    (@produto_id, 2), (@produto_id, 7);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('A cada 100 g de ração', '1 colher de sopa (7 ml)', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('250 G', 6.99, 10.49, 50, @produto_id);


-- Produto 000113
-- Categoria: Molhos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/molho-para-racao-ipet-tasty-sabor-frango-para-caes-250g-174855
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000113', '7000148000000',
    'iPet Tasty sabor frango', 'iPet',
    'iPet Tasty sabor frango é um molho líquido e cremoso indicado para cães. Desenvolvido para complementar a refeição e deixar a ração mais saborosa, possui aroma de frango. O fabricante recomenda agitar antes de usar e misturar uma colher de sopa de 7 ml para cada 100 g de ração.',
    'https://images.petz.com.br/fotos/1645557639832.jpg',
    'Água, hidrolisado de fígado suíno, goma xantana, cloreto de sódio, açúcar, ácido lático, ácido sórbico, BHT, propilgalato, corante caramelo e aroma de frango.',
    TRUE, FALSE, TRUE,
    1, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('A cada 100 g de ração', '1 colher de sopa (7 ml)', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('250 G', 6.99, 10.49, 50, @produto_id);


-- Produto 000114
-- Categoria: Molhos
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/molho-natural-pet-delicia-carne-para-gatos-100-g-181631
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000114', '7000149000000',
    'Pet Delícia Natural sabor carne', 'Pet Delícia',
    'Pet Delícia Natural sabor carne é um molho úmido complementar indicado para gatos de todas as fases da vida. Preparado com carne bovina, coração e língua bovina, além de vegetais e ingredientes naturais, pode ser misturado à ração ou oferecido puro como agrado. Contém colágeno e ômegas 3 e 6. Após aberto, deve ser mantido refrigerado e consumido em até 4 dias.',
    'https://images.petz.com.br/fotos/20003300000326_1752682596261.jpg',
    'Água, carne bovina, coração bovino, língua bovina, abobrinha, chuchu, beterraba, ovos, brócolis, fécula de mandioca, chia, óleo de girassol, lecitina de soja não transgênica, colágeno, goma xantana e algas em pó. Eventuais substitutos: lecitina de girassol.',
    FALSE, FALSE, TRUE,
    2, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Até 3,5 kg', 'Até 1/2 lata por dia', @produto_id),
    ('3,5 kg a 7 kg', 'Até 1 lata por dia', @produto_id),
    ('Acima de 7 kg', 'Até 1 e 1/2 lata por dia', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('100 G', 7.70, 11.55, 50, @produto_id);


-- Produto 000115
-- Categoria: Molhos
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/molho-para-racao-ipet-tasty-sabor-carne-para-gatos-250g-174865
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000115', '7000150000000',
    'iPet Tasty sabor carne', 'iPet',
    'iPet Tasty sabor carne é um molho líquido e cremoso indicado para gatos. Desenvolvido para complementar a refeição e deixar a ração mais atrativa, possui aroma de carne. O fabricante recomenda agitar antes de usar e misturar uma colher de sopa de 7 ml para cada 100 g de ração.',
    'https://images.petz.com.br/fotos/1645555600937.jpg',
    'Água, hidrolisado de fígado suíno, goma xantana, cloreto de sódio, açúcar, ácido lático, ácido sórbico, BHT, propilgalato, corante caramelo e aroma de carne.',
    TRUE, FALSE, TRUE,
    1, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('A cada 100 g de ração', '1 colher de sopa (7 ml)', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('250 G', 6.99, 10.49, 50, @produto_id);


-- Produto 000116
-- Categoria: Molhos
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/molho-para-racao-ipet-tasty-sabor-peixe-para-gatos-250g-174861
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000116', '7000151000000',
    'iPet Tasty sabor peixe', 'iPet',
    'iPet Tasty sabor peixe é um molho líquido e cremoso indicado para gatos. Desenvolvido para complementar a alimentação e deixar a ração mais saborosa, possui aroma de peixe. Deve ser agitado antes de usar e misturado à ração na proporção recomendada pelo fabricante.',
    'https://images.petz.com.br/fotos/1645559636652.jpg',
    'Água, hidrolisado de fígado suíno, goma xantana, cloreto de sódio, açúcar, ácido lático, ácido sórbico, BHT, propilgalato e aroma de peixe.',
    TRUE, FALSE, TRUE,
    1, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 4);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('A cada 100 g de ração', '1 colher de sopa (7 ml) de molho', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('250 G', 6.99, 10.49, 50, @produto_id);


-- Produto 000117
-- Categoria: Molhos
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/molho-para-racao-ipet-tasty-sabor-carne-com-leite-para-gatos-250g-174862
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000117', '7000152000000',
    'iPet Tasty sabor carne com leite', 'iPet',
    'iPet Tasty sabor carne com leite é um molho líquido e cremoso indicado para gatos. Possui aroma característico e foi desenvolvido para complementar a refeição, tornando a ração mais atrativa. Deve ser agitado antes de usar e misturado à ração na proporção indicada pelo fabricante.',
    'https://images.petz.com.br/fotos/1645552877348.jpg',
    'Água, hidrolisado de fígado suíno, goma xantana, cloreto de sódio, açúcar, ácido lático, ácido sórbico, BHT, propilgalato, corante caramelo e aroma de barbecue, conforme composição informada na página consultada.',
    TRUE, FALSE, TRUE,
    1, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES
    (@produto_id, 2), (@produto_id, 8);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('A cada 100 g de ração', '1 colher de sopa (7 ml)', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('250 G', 6.99, 10.49, 50, @produto_id);


-- Produto 000118
-- Categoria: Molhos
-- Espécie: Gato
-- Referência: https://www.petz.com.br/produto/molho-para-racao-ipet-barbecat-original-sabor-churrasco-250g-174863
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000118', '7000153000000',
    'iPet BarbeCAT Original sabor churrasco', 'iPet',
    'iPet BarbeCAT Original sabor churrasco é um molho líquido e cremoso indicado para gatos. Desenvolvido para complementar a alimentação e deixar a ração mais atrativa, possui aroma de barbecue. Deve ser agitado antes de usar e misturado à ração na proporção indicada pelo fabricante.',
    'https://images.petz.com.br/fotos/1645534183462.jpg',
    'Água, hidrolisado de fígado suíno, goma xantana, cloreto de sódio, açúcar, ácido lático, ácido sórbico, BHT, propilgalato, corante caramelo e aroma de barbecue.',
    TRUE, FALSE, TRUE,
    1, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 3);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES
    (@produto_id, 2), (@produto_id, 7);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('A cada 100 g de ração', '1 colher de sopa (7 ml)', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('250 G', 6.99, 10.49, 50, @produto_id);
-- Produto 000119
-- Categoria: Ossos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/osso-3-traqueia-com-12-unidades-para-caes-natural-farm-166976
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000119', '7898672400562',
    'Natural Farm Traqueia', 'Natural Farm',
    'Natural Farm Traqueia é um petisco natural desidratado indicado para cães de todos os portes e fases da vida. Produzido com traqueia bovina, possui textura crocante e é uma opção para entretenimento, enriquecimento ambiental e recompensa. Contém colágeno e proteínas.',
    'https://images.petz.com.br/fotos/10003600000110_1738866690033.jpg',
    'Traqueia bovina desidratada.',
    FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 6);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Cães de pequeno porte', 'Oferecer 1 unidade por dia', @produto_id),
    ('Cães de médio porte', 'Oferecer de 1 a 2 unidades por dia', @produto_id),
    ('Cães de grande porte', 'Oferecer de 2 a 4 unidades por dia', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('12 UNIDADES', 15.59, 25.99, 50, @produto_id);


-- Produto 000120
-- Categoria: Ossos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/osso-selections-orelha-suina-desidratada-para-caes-192187
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000120', '7908253605221',
    'Selections Orelha Suína Desidratada', 'Selections For Pets',
    'Selections Orelha Suína Desidratada é um petisco natural indicado para cães de todos os portes e fases da vida. Produzido com orelha suína desidratada, é 100% digestível e possui textura crocante. Pode ser oferecido como agrado, recompensa ou atividade de enriquecimento ambiental.',
    'https://images.petz.com.br/fotos/10003600000315_1785784620017.jpg',
    'Orelha suína desidratada.',
    FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 6);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 11);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Pequeno porte (até 9 kg)', '1 unidade por dia', @produto_id),
    ('Médio porte (até 34 kg)', '2 unidades por dia', @produto_id),
    ('Grande porte (acima de 34 kg)', '3 unidades por dia', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('1 UNIDADE', 5.99, 9.99, 50, @produto_id);


-- Produto 000121
-- Categoria: Ossos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/osso-pettreats-tubinho-de-carne-para-caes-3-unidades-152889
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000121', '7898685110014',
    'PetTreats Tubinho de Carne', 'PetTreats',
    'PetTreats Tubinho de Carne é um petisco natural desidratado indicado para cães de pequeno, médio e grande porte. Produzido com esôfago bovino desidratado, possui formato tubular e textura crocante. É uma opção de agrado, recompensa e enriquecimento ambiental, além de auxiliar na higiene bucal.',
    'https://images.petz.com.br/fotos/1691516768567.jpg',
    'Esôfago bovino desidratado.',
    FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 6);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Cães de todos os portes', 'Oferecer como agrado ou recompensa', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('3 UNIDADES', 8.39, 13.99, 50, @produto_id);


-- Produto 000122
-- Categoria: Ossos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/osso-dingo-para-caes-original-mini-78165
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000122', '615650991716',
    'Dingo Original Mini', 'Dingo',
    'Dingo Original Mini é um osso mastigável indicado para cães. Possui recheio de carne de frango revestido com couro bovino natural. É rico em proteínas e possui baixo teor de gordura, sendo uma opção de agrado e recompensa para o animal.',
    'https://images.petz.com.br/fotos/1614692345885.jpg',
    'Carne de frango, proteína isolada de suíno, água, amido de milho, cloreto de sódio (sal comum), sorbato de potássio e corante vermelho allura.',
    TRUE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 6);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 1);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Cães de pequeno porte', 'Oferecer como recompensa', @produto_id),
    ('Cães de médio porte', 'Oferecer como recompensa', @produto_id),
    ('Cães de grande porte', 'Oferecer como recompensa', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('100 G', 41.99, 69.99, 50, @produto_id);


-- Produto 000123
-- Categoria: Ossos
-- Espécie: Cachorro
-- Referência: https://www.petz.com.br/produto/osso-selections-for-pets-orelha-bovina-pouch-para-caes-250-g-212888
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao, imagem_url,
    composicao_nutricional, contem_transgenico, contem_gluten, ativo,
    grupo_precificacao_id, fornecedor_id, tipo_produto
) VALUES (
    '000123', '7908471132943',
    'Selections For Pets Orelha Bovina', 'Selections For Pets',
    'Selections For Pets Orelha Bovina é um petisco natural desidratado indicado para cães de todos os portes e fases da vida. Produzido com orelha bovina desidratada, possui textura crocante e auxilia no enriquecimento ambiental, no entretenimento e na higiene bucal. Embalagem com fechamento abre e fecha.',
    'https://images.petz.com.br/fotos/10003600000412_1788893861891.jpg',
    'Orelha bovina desidratada.',
    FALSE, FALSE, TRUE,
    3, 3, 'PETISCO'
);
SET @produto_id = LAST_INSERT_ID();
INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id) VALUES (@produto_id, 6);
INSERT IGNORE INTO produto_especie (produto_id, especie_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO produto_porte (produto_id, porte_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id) VALUES
    (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);
INSERT IGNORE INTO produto_sabor (produto_id, sabor_id) VALUES (@produto_id, 2);
INSERT IGNORE INTO quantidade_recomendada (peso_animal, quantidade_recomendada, produto_id) VALUES
    ('Cães de todos os portes', 'Oferecer como recompensa', @produto_id);
INSERT IGNORE INTO variacao_produto (tamanho, valor_custo, valor_venda, estoque_atual, produto_id) VALUES
    ('250 G', 29.39, 48.99, 50, @produto_id);

-- PETISCOS CREMOSOS

-- Produto 000124
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000124',
    '0850006715398',
    'Purê Churu Dog Sabor Frango para Cães 56 g',
    'Churu',
    'Petisco cremoso para cães com sabor de frango, apresentado em quatro tubos de 14 g. Pode ser oferecido diretamente ao animal, misturado à ração ou utilizado como complemento da alimentação diária. Possui baixa quantidade de calorias e é livre de grãos, corantes e conservantes artificiais.',
    'https://images.petz.com.br/fotos/10003280001084_1750179573317.jpg',
    'Água (veículo), carne de frango, amido de mandioca, aroma de frango, goma guar, extrato de levedura, gelatina, vitamina E e extrato de chá verde.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Cão com 5 kg', '4 tubos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 16.66, 24.99, 50, @produto_id);


-- Produto 000125
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000125',
    '0850006715411',
    'Purê Churu Dog Frango com Salmão para Cães 56 g',
    'Churu',
    'Petisco cremoso para cães que combina frango e salmão. A embalagem contém quatro tubos de 14 g, que podem ser oferecidos diretamente ao animal ou utilizados como complemento da alimentação. Possui textura cremosa e é livre de grãos, corantes e conservantes artificiais.',
    'https://images.petz.com.br/fotos/10003280001086_1750179330873.jpg',
    'Água (veículo), carne de frango, amido de mandioca, carne de salmão, aroma de frango, goma guar, extrato de levedura, gelatina, vitamina E e extrato de chá verde.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Cão com 5 kg', '4 tubos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 16.66, 24.99, 50, @produto_id);


-- Produto 000126
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000126',
    '0850006715435',
    'Purê Churu Dog Frango e Vegetais para Cães 56 g',
    'Churu',
    'Petisco cremoso para cães com frango, cenoura e vagem. Possui quatro tubos de 14 g, podendo ser oferecido diretamente ao animal ou misturado à alimentação. Sua textura cremosa facilita o consumo e oferece uma opção de agrado para cães de diferentes portes e idades.',
    'https://images.petz.com.br/fotos/10003280001088_1750179392410.jpg',
    'Água (veículo), carne de frango, amido de mandioca, cenoura, feijão verde (vagem), aroma de frango, goma guar, extrato de levedura, gelatina, vitamina E e extrato de chá verde.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 3);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Cão com 5 kg', '4 tubos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 16.66, 24.99, 50, @produto_id);


-- Produto 000127
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000127',
    '0850006715404',
    'Purê Churu Dog Sabor Atum para Cães 56 g',
    'Churu',
    'Petisco cremoso para cães com sabor de atum e frango. Apresentado em quatro tubos de 14 g, pode ser oferecido diretamente ao animal, misturado à ração ou utilizado como complemento alimentar. Possui textura cremosa, baixo teor calórico e não contém grãos, corantes ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/10003280001085_1750179300089.jpg',
    'Água (veículo), carne de frango, atum, amido de mandioca, aroma de frango, goma guar, extrato de levedura, gelatina, vitamina E e extrato de chá verde.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Cão com 5 kg', '4 tubos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 16.66, 24.99, 50, @produto_id);


-- Produto 000128
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000128',
    '0850006715428',
    'Purê Churu Dog Frango com Queijo para Cães 56 g',
    'Churu',
    'Petisco cremoso para cães que combina frango e queijo. A embalagem contém quatro tubos de 14 g, que podem ser oferecidos diretamente ao animal ou utilizados como complemento da alimentação. Possui textura cremosa e é indicado para cães de diferentes portes e faixas etárias.',
    'https://images.petz.com.br/fotos/10003280001087_1750179360014.jpg',
    'Água (veículo), carne de frango, amido de mandioca, queijo desidratado, aroma de frango, goma guar, extrato de levedura, gelatina, vitamina E e extrato de chá verde.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 8);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Cão com 5 kg', '4 tubos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 16.66, 24.99, 50, @produto_id);

-- Produto 000129
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000129',
    '7908253605146',
    'Nutrifresh Creamy Treats Frango e Vitaminas para Gatos 56 g',
    'Nutrifresh',
    'Petisco cremoso para gatos com frango e vitaminas A, B2, B3, B5, D3 e E. É um alimento úmido que auxilia na hidratação e pode ser oferecido como agrado ou misturado à ração. Indicado para gatos acima de três meses, não contém transgênicos, corantes ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1716831856438.jpg',
    'Frango, amido de mandioca, taurina, vitaminas (A, B2, B3, B5, D3 e E), goma xantana e água.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Gatos com menos de 5 kg', '3 a 6 sachês por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 15.33, 22.99, 50, @produto_id);


-- Produto 000130
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000130',
    '2000000000165',
    'Nutrifresh Creamy Treats Salmão, Atum e Vitaminas para Gatos 56 g',
    'Nutrifresh',
    'Petisco cremoso para gatos com salmão, atum e vitaminas A, B2, B3, B5, D3 e E. Possui textura úmida e cremosa, podendo ser oferecido como agrado ou complemento da alimentação. Indicado para gatos acima de três meses e livre de transgênicos, corantes e conservantes artificiais.',
    'https://images.petz.com.br/fotos/1716832327512.jpg',
    'Atum, frango, salmão, amido de mandioca, taurina, vitaminas (A, B2, B3, B5, D3 e E), goma xantana e água.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Gatos com menos de 5 kg', '3 a 6 sachês por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 15.33, 22.99, 50, @produto_id);


-- Produto 000131
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000131',
    '7908253605153',
    'Nutrifresh Creamy Treats Camarão, Atum e Vitaminas para Gatos 56 g',
    'Nutrifresh',
    'Petisco cremoso para gatos com atum, frango, camarão e vitaminas. Sua textura úmida auxilia na hidratação e permite que seja oferecido diretamente ao animal ou misturado à ração. Indicado para gatos acima de três meses, é livre de transgênicos, corantes e conservantes artificiais.',
    'https://images.petz.com.br/fotos/1716577353959.jpg',
    'Atum, frango, camarão integral, amido de mandioca, taurina, vitaminas (A, B2, B3, B5, D3 e E), goma xantana e água.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Gatos com menos de 5 kg', '3 a 6 sachês por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 15.33, 22.99, 50, @produto_id);


-- Produto 000132
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000132',
    '7908253605177',
    'Nutrifresh Creamy Treats Atum, Frango e Vitaminas para Gatos 56 g',
    'Nutrifresh',
    'Petisco cremoso para gatos com atum, frango e vitaminas A, B2, B3, B5, D3 e E. É um alimento úmido que auxilia na hidratação e pode ser servido como agrado ou misturado à alimentação habitual. Indicado para gatos acima de três meses, sem transgênicos, corantes ou conservantes artificiais.',
    'https://images.petz.com.br/fotos/1716576828041.jpg',
    'Atum, frango, amido de mandioca, taurina, vitaminas (A, B2, B3, B5, D3 e E), goma xantana e água.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Gatos com menos de 5 kg', '3 a 6 sachês por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 15.33, 22.99, 50, @produto_id);


-- Produto 000133
INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000133',
    '855958006662',
    'Purê Churu Atum e Salmão para Gatos 56 g',
    'Churu',
    'Petisco cremoso para gatos com atum e salmão, enriquecido com taurina, vitamina E e extrato de chá verde. A embalagem contém quatro tubos de 14 g. Pode ser oferecido diretamente ao gato como agrado ou utilizado como complemento da alimentação. É livre de grãos, corantes e conservantes artificiais.',
    'https://images.petz.com.br/fotos/20003280000111_1740159239287.jpg',
    'Água, atum, amido de mandioca, salmão, aromas naturais, aroma natural de atum, goma guar, taurina, vitamina E e extrato de chá verde.',
    FALSE,
    FALSE,
    TRUE,
    3,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Gatos de todas as idades', '4 sachês por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('56 G', 16.66, 24.99, 50, @produto_id);

-- PETISCO NATURAL

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000169',
    '7908407400269',
    'Petisco Jack&Pup Orelha Bovina para Cães de Porte Grande 300g',
    'Jack&Pup',
    'Petisco natural desidratado produzido com orelha bovina. Possui textura crocante, é composto por carne bovina e pode ser oferecido como agrado ou recompensa durante atividades de enriquecimento e adestramento. Indicado para cães de porte grande.',
    'https://images.petz.com.br/fotos/1693408817098.jpg',
    'Orelha bovina desidratada.',
    FALSE,
    FALSE,
    1,
    2,
    5,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Porte grande', 'Até 6 snacks', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('300 G', 32.99, 65.99, 50, @produto_id);


-- Produto 000170
-- Categoria: Petisco Natural
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000170',
    '7898626402543',
    'Snack LongCare Funcional Hipersensível para Cães Adultos',
    'LongCare',
    'Petisco funcional super premium desenvolvido para cães adultos. Possui proteína hidrolisada de origem suína e textura macia. É indicado como agrado ou recompensa e apresenta formulação sem adição de cloreto de sódio, corantes artificiais e antioxidantes artificiais. Não substitui o alimento completo.',
    'https://images.petz.com.br/fotos/10003280001032_1740156709583.jpg',
    'Hidrolisado de fígado de suíno (32%), farinha de arroz, goma guar, glicerina derivada de biodiesel de óleo de soja, dióxido de silício, pirofosfato tetrassódico, concentrado de tocoferol, extrato de alecrim, extrato de chá verde (Camelia sinenses), extrato de menta, hortelã (Mentha spp.), sorbato de potássio e aroma de fumaça.',
    FALSE,
    FALSE,
    1,
    3,
    1,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 11);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Porte pequeno', '1 petisco por dia', @produto_id),
    ('Porte médio', 'Até 3 petiscos por dia', @produto_id),
    ('Porte grande', 'Até 6 petiscos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('50 G', 8.00, 15.99, 50, @produto_id),
    ('250 G', 22.00, 43.99, 50, @produto_id);


-- Produto 000171
-- Categoria: Petisco Natural
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000171',
    '7898626402529',
    'Snack LongCare Funcional Sensível Salmão e Tilápia para Cães Adultos',
    'LongCare',
    'Petisco funcional super premium de textura macia, elaborado com tilápia e salmão. Possui sódio reduzido e não contém corantes ou antioxidantes artificiais. Indicado para cães adultos de diferentes portes como agrado ou recompensa. Não substitui o alimento completo.',
    'https://images.petz.com.br/fotos/10003280001030_1740157278369.jpg',
    'Carne mecanicamente separada de tilápia (50%), farinha de salmão (22%), farinha de arroz, goma guar, glicerina derivada de biodiesel de óleo de soja, dióxido de silício, pirofosfato tetrassódico, concentrado de tocoferol, extrato de alecrim, extrato de chá verde (Camelia sinenses), extrato de menta, hortelã (Mentha spp.), sorbato de potássio e aroma de salmão.',
    FALSE,
    FALSE,
    1,
    3,
    1,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 1), (@produto_id, 2), (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Porte pequeno', '1 petisco por dia', @produto_id),
    ('Porte médio', 'Até 3 petiscos por dia', @produto_id),
    ('Porte grande', 'Até 6 petiscos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('50 G', 7.00, 13.99, 50, @produto_id),
    ('250 G', 20.50, 40.99, 50, @produto_id);


-- Produto 000172
-- Categoria: Petisco Natural
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000172',
    '7908407400597',
    'Petisco Jack&Pup Pé de Frango para Cães de Porte Grande',
    'Jack&Pup',
    'Petisco natural produzido com pé de frango desidratado. Possui textura crocante e é fonte de proteína de origem animal. Pode ser oferecido como agrado ou recompensa, sempre com supervisão durante o consumo. Indicado para cães de porte grande.',
    'https://images.petz.com.br/fotos/1729625148635.jpg',
    'Pé de frango desidratado.',
    FALSE,
    FALSE,
    1,
    2,
    5,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Porte grande', '6 snacks por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('5 UNIDADES', 8.50, 16.99, 50, @produto_id);


-- Produto 000173
-- Categoria: Petisco Natural
-- Espécie: Cachorro

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000173',
    '7898626402628',
    'Snack LongCare Funcional Zen para Cães',
    'LongCare',
    'Petisco funcional super premium de textura macia, elaborado com ingredientes de origem animal e extratos vegetais. Possui sabor de maracujá, valeriana e camomila, além de sódio reduzido e ausência de corantes e antioxidantes artificiais. Indicado como agrado ou recompensa para cães adultos. Não substitui o alimento completo.',
    'https://images.petz.com.br/fotos/10003280001040_1740157600229.jpg',
    'Carne mecanicamente separada de aves, hemoglobina desidratada de bovino, glicerina derivada de biodiesel de óleo de soja, aroma de maracujá (0,74%), extrato de maracujá (Passiflora edulis) (0,36%), extrato de valeriana (Valeriana officinalis) (0,51%), extrato de melissa (Melissa officinalis), extrato de camomila (Matricaria camomilla) (0,51%), farinha de vísceras de aves, sorbato de potássio, dióxido de silício, pirofosfato tetrassódico, concentrado de tocoferol, extrato de alecrim, extrato de chá verde (Camelia sinenses), extrato de menta, hortelã (Mentha spp.), pulmão de suíno, goma guar e fibra de colágeno.',
    FALSE,
    FALSE,
    1,
    3,
    1,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 10);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Porte pequeno', '1 petisco por dia', @produto_id),
    ('Porte médio', 'Até 3 petiscos por dia', @produto_id),
    ('Porte grande', 'Até 6 petiscos por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('50 G', 7.00, 13.99, 50, @produto_id),
    ('250 G', 20.50, 40.99, 50, @produto_id);


INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000174',
    '7898963557357',
    'Petisco WOW Pet Food Gourmet Peixe Crocante para Gatos 30g',
    'WOW Pet Food',
    'Petisco natural para gatos produzido com manjubinha desidratada. Possui textura crocante e é feito com um único ingrediente, sem adição de corantes, conservantes ou palatabilizantes artificiais. Pode ser oferecido como agrado ou recompensa e também pode ser hidratado antes de servir.',
    'https://images.petz.com.br/fotos/1641842622175.jpg',
    'Manjubinha desidratada.',
    FALSE,
    FALSE,
    1,
    3,
    5,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Todos os portes', 'Não ultrapassar 5%', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('30 G', 13.50, 26.99, 50, @produto_id);


-- Produto 000175
-- Categoria: Petisco Natural
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000175',
    '7898256303203',
    'Snack Quatree Nuggets Previne Bolas de Pelos Salmão para Gatos',
    'Quatree',
    'Petisco crocante para gatos com sabor de salmão, desenvolvido para auxiliar na prevenção da formação de bolas de pelo por meio de fibras especiais. Também contribui para a limpeza dos dentes. Indicado como agrado ou recompensa para gatos de diferentes fases da vida.',
    'https://images.petz.com.br/fotos/20003280000204_1739812118560.jpg',
    'Farinha de vísceras de aves, farinha de salmão (mín. 1%), farinha de trigo, quirera de arroz, farelo de trigo, gordura de aves, celulose (mín. 1%), fibra de ervilha (mín. 1%), fibra de cana-de-açúcar (mín. 1,5%), polpa desidratada de beterraba, levedura hidrolisada de cervejaria, hidrolisado de fígado de suíno, amido de mandioca, alginato de cálcio, parede celular de levedura, bentonita, ácido fosfórico, sorbato de potássio, ácido propiônico, ácido cítrico, caramelo I, taurina, vitaminas, minerais, BHA e BHT.',
    FALSE,
    TRUE,
    1,
    2,
    3,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Todos os portes', 'Oferecer até 10 unidades por dia', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('60 G', 4.00, 7.99, 50, @produto_id),
    ('150 G', 8.00, 15.99, 50, @produto_id);


-- Produto 000176
-- Categoria: Petisco Natural
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000176',
    '7898686670371',
    'Snack Natural Crisp Iscas de Tilápia para Gatos 20g',
    'Natural Crisp',
    'Petisco natural desidratado para gatos, produzido com carne de tilápia mecanicamente separada. É rico em proteína de origem animal e possui baixo teor de gordura. Pode ser oferecido como agrado ou recompensa para gatos.',
    'https://images.petz.com.br/fotos/1647004414167.jpg',
    'Carne mecanicamente separada de tilápia.',
    FALSE,
    FALSE,
    1,
    2,
    4,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Porte pequeno', '2 bifinhos', @produto_id),
    ('Porte médio', '4 bifinhos', @produto_id),
    ('Porte grande', '6 bifinhos', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('20 G', 3.45, 6.89, 50, @produto_id);


-- Produto 000177
-- Categoria: Petisco Natural
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000177',
    '7908407400016',
    'Petisco Jack&Cat Beef Jerky Peixe para Gatos 30g',
    'Jack&Cat',
    'Petisco macio para gatos, elaborado com peixe e indicado como agrado ou recompensa. Contém 90% de peixe, é fonte de proteína de origem animal e possui textura macia. Substitui o produto Pet Nutrition Vie Pato com Laranja da lista original, pois aquele produto é indicado para cães.',
    'https://images.petz.com.br/fotos/1729625067421.jpg',
    'Carne de peixe, farinha de peixe, glicerina vegetal, sal, conservantes sorbato de potássio e nitrito de sódio, antioxidante eritorbato de sódio e espessante goma xantana.',
    TRUE,
    FALSE,
    1,
    2,
    5,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Todos os portes', 'Agrado e recompensa', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('30 G', 2.50, 4.99, 50, @produto_id);


-- Produto 000178
-- Categoria: Petisco Natural
-- Espécie: Gato

INSERT IGNORE INTO produto (
    codigo_produto, codigo_barras, nome, marca, descricao,
    imagem_url, composicao_nutricional, contem_transgenico,
    contem_gluten, ativo, grupo_precificacao_id, fornecedor_id,
    tipo_produto
)
VALUES (
    '000178',
    '7891000409930',
    'Petisco Friskies Salmão para Gatos 80g',
    'Friskies',
    'Petisco crocante para gatos com sabor de salmão. Desenvolvido para oferecer diferentes formas, texturas e sabores, pode ser utilizado como agrado ou recompensa. Contém proteínas, vitaminas e minerais e é indicado para gatos adultos de diferentes tamanhos.',
    'https://images.petz.com.br/fotos/20003280000192_1732800452144.jpg',
    'Pedaços de salmão (mín. 2%), grão de milho, farinha de atum, farinha de camarão, farinha de vísceras de aves (frango), farelo de glúten de milho 60, quirera de arroz, óleo de aves, cloreto de sódio, cloreto de potássio, fosfato bicálcico, carbonato de cálcio, dextrose, hidrolisado de fígado de aves e suíno, glicina, taurina, DL-Metionina, L-Lisina, vitaminas, minerais, bissulfato de sódio e corante natural carmim de cochonilha. Eventuais substitutivos: farinha de carne e ossos de aves, gordura de frango, banha refinada, hidrolisado de fígado de aves e hidrolisado de fígado de suíno.',
    TRUE,
    TRUE,
    1,
    1,
    2,
    'PETISCO'
);

SET @produto_id = LAST_INSERT_ID();

INSERT IGNORE INTO petisco (produto_id, tipo_petisco_id)
VALUES (@produto_id, 5);

INSERT IGNORE INTO produto_especie (produto_id, especie_id)
VALUES (@produto_id, 1);

INSERT IGNORE INTO produto_porte (produto_id, porte_id)
VALUES
    (@produto_id, 1),
    (@produto_id, 2),
    (@produto_id, 3);

INSERT IGNORE INTO produto_faixa_etaria (produto_id, faixa_etaria_id)
VALUES (@produto_id, 2);

INSERT IGNORE INTO produto_sabor (produto_id, sabor_id)
VALUES (@produto_id, 4);

INSERT IGNORE INTO quantidade_recomendada
    (peso_animal, quantidade_recomendada, produto_id)
VALUES
    ('Todos os portes', 'Conforme orientação do fabricante', @produto_id);

INSERT IGNORE INTO variacao_produto
    (tamanho, valor_custo, valor_venda, estoque_atual, produto_id)
VALUES
    ('80 G', 6.25, 12.49, 50, @produto_id);


SET @status_entregue = (SELECT id FROM status_pedido WHERE descricao = 'Entregue');

-- ---------------------------------------------------------------
-- Pedido 01 | Cliente 1 (cães adultos porte médio) | Entrega: 16/01/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 1
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 1 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('267899', '2025-01-08 16:47:00', '2025-01-09 04:29:00', '2025-02-10 16:47:00', '2025-01-16 16:47:00',
 501.92, 15.00, 0.00, 516.92, 1, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000173' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000173 Snack LongCare Funcional Zen para Cães | 30 G | R$ 26.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000032' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000032 Ração Úmida Nutrifresh para Cães | 300 G | R$ 27.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000119' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000119 Natural Farm Traqueia | 12 UNIDADES | R$ 25.99
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000072' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000072 Suplemento Vetnil Nutralife Intensiv | 300 G | R$ 121.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (516.92, @cartao_compra_id, @pedido_id);

-- --------------------------------------------------------------
-- Novo pedido | Cliente 1 | Compra: 03/12/2026
-- ---------------------------------------------------------------

SET @status_aprovado = (
    SELECT id FROM status_pedido WHERE descricao = 'Aprovada'
);

-- Endereço de compra (só se o pedido ainda não existir)
INSERT INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 observacoes, utilizado, cliente_id, tipo_endereco_id,
 tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero,
       e.cidade, e.pais, e.observacoes, TRUE, e.cliente_id,
       e.tipo_endereco_id, e.tipo_residencia_id,
       e.tipo_logradouro_id, e.estado_id
FROM endereco e
         JOIN cliente c ON c.id = e.cliente_id
WHERE c.email = 'ana.souza01@email.com'
  AND NOT EXISTS (SELECT 1 FROM pedido p WHERE p.codigo = '903612')
ORDER BY e.id
    LIMIT 1;

SET @endereco_compra_id = LAST_INSERT_ID();

-- Cartão utilizado 
INSERT INTO cartao_compra
(numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca,
       TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
         JOIN cliente c ON c.id = ca.cliente_id
WHERE c.email = 'ana.souza01@email.com'
  AND ca.preferencial = TRUE
  AND NOT EXISTS (SELECT 1 FROM pedido p WHERE p.codigo = '903612')
    LIMIT 1;

SET @cartao_compra_id = LAST_INSERT_ID();

-- Pedido
INSERT INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id,
 endereco_compra_id, status_pedido_id)
SELECT '903612', NOW(), NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY), NULL,
       26.99, 7.00, 0.00, 33.99, c.id,
       @endereco_compra_id, @status_aprovado
FROM cliente c
WHERE c.email = 'ana.souza01@email.com'
  AND NOT EXISTS (SELECT 1 FROM pedido p WHERE p.codigo = '903612');

-- Pega o id pelo código (funciona na 1ª e nas próximas execuções)
SET @pedido_id = (SELECT id FROM pedido WHERE codigo = '903612');

-- Item do pedido
INSERT INTO item_pedido (quantidade, pedido_id, variacao_produto_id)
SELECT 1, @pedido_id, vp.id
FROM variacao_produto vp
         JOIN produto pr ON pr.id = vp.produto_id
WHERE pr.codigo_produto = '000173'
  AND NOT EXISTS (SELECT 1 FROM item_pedido ip WHERE ip.pedido_id = @pedido_id)
ORDER BY vp.id
    LIMIT 1;

-- Pagamento
INSERT INTO pagamento (valor, cartao_compra_id, pedido_id)
SELECT 33.99, @cartao_compra_id, @pedido_id
    WHERE @pedido_id IS NOT NULL
  AND @cartao_compra_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM pagamento pg WHERE pg.pedido_id = @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 02 | Cliente 5 (variado) | Entrega: 10/02/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 5
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 5 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('508260', '2025-02-02 05:12:00', '2025-02-02 15:44:00', '2025-03-07 09:12:00', '2025-02-10 09:12:00',
 33.79, 11.00, 0.00, 44.79, 5, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000039' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000039 Ração Úmida Royal Canin Sachê Sterilised para Gatos | 85 G | R$ 9.90
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000171' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000171 Snack LongCare Funcional Sensível Salmão e Tilápia para | 50 G | R$ 13.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (44.79, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 03 | Cliente 4 (variado) | Entrega: 03/03/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 4
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 4 AND ca.numero = '4000000000000036'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('815961', '2025-02-24 17:47:00', '2025-02-25 06:28:00', '2025-03-29 17:47:00', '2025-03-03 17:47:00',
 109.50, 7.00, 0.00, 116.50, 4, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000007' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000007 Ração Premier Nutrição Clínica Renal Estágios Iniciais  | 1,5 KG | R$ 109.50

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (116.50, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 04 | Cliente 9 (variado) | Entrega: 11/03/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 9
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 9 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('753622', '2025-03-01 14:47:00', '2025-03-02 02:45:00', '2025-04-08 17:47:00', '2025-03-11 17:47:00',
 663.96, 11.00, 0.00, 674.96, 9, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000121' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000121 PetTreats Tubinho de Carne | 3 UNIDADES | R$ 13.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000044' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000044 Suplemento Avert Ograx Artro 20 para Cães 30 Cápsulas | 30 CÁPSULAS | R$ 317.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (674.96, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 05 | Cliente 6 (variado) | Entrega: 04/04/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 6
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 6 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('845480', '2025-03-24 12:47:00', '2025-03-25 09:01:00', '2025-05-02 15:47:00', '2025-04-04 15:47:00',
 633.97, 11.00, 0.00, 644.97, 6, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000104' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000104 Nugget Cansei de Ser Gato Sabor Salmão | 40 G | R$ 7.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000009' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000009 Ração Nestlé Purina Pro Plan Veterinary Diets Urinary | 1,5 KG | R$ 171.00
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000051' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000051 Suplemento Alimentar Avert Cistimicin Vet para Cães e G | 30 COMPRIMIDOS | R$ 141.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (644.97, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 06 | Cliente 7 (variado) | Entrega: 13/04/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 7
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 7 AND ca.numero = '4000000000000069'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('546016', '2025-04-07 07:47:00', '2025-04-08 01:00:00', '2025-05-10 08:47:00', '2025-04-13 08:47:00',
 289.99, 7.00, 0.00, 296.99, 7, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000048' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000048 Suplemento Agener União Procart Flex para Cães e Gatos  | 40 CÁPSULAS | R$ 289.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (296.99, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 07 | Cliente 5 (variado) | Entrega: 24/04/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 5
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 5 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('586450', '2025-04-10 09:00:00', '2025-04-10 12:24:00', '2025-05-20 12:00:00', '2025-04-24 12:00:00',
 31.99, 7.00, 0.00, 38.99, 5, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000090' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000090 Bio Dog Gourmet Soft Strips | 100 G | R$ 31.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (38.99, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 08 | Cliente 10 (variado) | Entrega: 16/05/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 10
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 10 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('989056', '2025-05-03 15:38:00', '2025-05-04 02:07:00', '2025-06-12 18:38:00', '2025-05-16 18:38:00',
 68.98, 7.00, 0.00, 75.98, 10, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000170' ORDER BY vp.id LIMIT 1 OFFSET 1)), -- 000170 Snack LongCare Funcional Hipersensível para Cães Adulto | 250 G | R$ 43.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000125' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000125 Purê Churu Dog Frango com Salmão para Cães 56 g | 56 G | R$ 24.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (75.98, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 09 | Cliente 3 (variado) | Entrega: 05/06/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 3
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 3 AND ca.numero = '4000000000000028'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('887738', '2025-05-27 10:38:00', '2025-05-27 11:43:00', '2025-06-30 11:38:00', '2025-06-05 11:38:00',
 325.45, 11.00, 0.00, 336.45, 3, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000085' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000085 Suplemento Ourofino Condromax | 30 TABLETES | R$ 154.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000106' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000106 Nugget Cansei de Ser Gato Sabor Frango | 40 G | R$ 7.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000178' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000178 Petisco Friskies Salmão para Gatos 80g | 80 G | R$ 12.49
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000047' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000047 Suplemento Avert Condroplex 500 para Cães e Gatos 60 Cá | 60 CÁPSULAS | R$ 74.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (336.45, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 10 | Cliente 6 (variado) | Entrega: 15/06/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 6
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 6 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('777321', '2025-06-06 09:38:00', '2025-06-06 20:14:00', '2025-07-11 13:38:00', '2025-06-15 13:38:00',
 343.58, 15.00, 0.00, 358.58, 6, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000034' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000034 Ração Úmida Nutrifresh para Cães Sabor Frango, Arroz e  | 300 G | R$ 23.99
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000026' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000026 Ração Origens Gatos Filhotes Frango | 1 KG | R$ 27.00
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000068' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000068 Suplemento Avert Glicopet 30 ml | 30 ML | R$ 48.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000025' ORDER BY vp.id LIMIT 1 OFFSET 2)); -- 000025 Ração Premium Cães Adultos Frango | 20 KG | R$ 189.60

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (358.58, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 11 | Cliente 8 (variado) | Entrega: 13/07/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 8
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 8 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('531638', '2025-07-06 12:55:00', '2025-07-07 00:12:00', '2025-08-10 16:55:00', '2025-07-13 16:55:00',
 131.98, 7.00, 0.00, 138.98, 8, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000081' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000081 Suplemento Happy Glow 30 Tabletes 84 g | 30 TABLETES | R$ 41.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000042' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000042 Suplemento Avert Ograx-3 500mg para Cães e Gatos 30 Cáp | 30 CÁPSULAS | R$ 89.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (138.98, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 12 | Cliente 2 (gatos porte médio) | Entrega: 15/07/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 2
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 2 AND ca.numero = '4000000000000010'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('198429', '2025-07-05 10:00:00', '2025-07-05 11:03:00', '2025-08-12 13:00:00', '2025-07-15 13:00:00',
 109.50, 7.00, 0.00, 116.50, 2, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000007' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000007 Ração Premier Nutrição Clínica Renal Estágios Iniciais  | 1,5 KG | R$ 109.50

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (116.50, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 13 | Cliente 7 (variado) | Entrega: 08/08/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 7
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 7 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('492321', '2025-07-25 08:25:00', '2025-07-25 20:45:00', '2025-09-02 12:25:00', '2025-08-08 12:25:00',
 569.93, 15.00, 0.00, 584.93, 7, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000010' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000010 Ração Seca Hills Prescription Diet para Gato k/d Adulto | 1.8 KG | R$ 213.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000105' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000105 Nugget Cansei de Ser Gato Sabor Carne | 40 G | R$ 7.99
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000081' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000081 Suplemento Happy Glow 30 Tabletes 84 g | 30 TABLETES | R$ 41.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (584.93, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 14 | Cliente 3 (variado) | Entrega: 23/08/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 3
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 3 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('862447', '2025-08-09 13:55:00', '2025-08-09 23:19:00', '2025-09-18 18:55:00', '2025-08-23 18:55:00',
 30.48, 7.00, 0.00, 37.48, 3, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000015' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000015 Alimento Natural Organnact Be Nature Day by Day | 300 G | R$ 19.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000113' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000113 iPet Tasty sabor frango | 250 G | R$ 10.49

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (37.48, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 15 | Cliente 1 (cães adultos porte médio) | Entrega: 12/09/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 1
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 1 AND ca.numero = '4000000000000002'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('139131', '2025-09-05 10:00:00', '2025-09-06 00:20:00', '2025-10-10 12:00:00', '2025-09-12 12:00:00',
 158.95, 11.00, 0.00, 169.95, 1, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000091' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000091 BioDog Gourmet Sensitive | 100 G | R$ 32.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000061' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000061 Suplemento Organnact Nutrifull Dog 30 ml | 30 ML | R$ 49.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000120' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000120 Selections Orelha Suína Desidratada | 1 UNIDADE | R$ 9.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (169.95, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 16 | Cliente 5 (variado) | Entrega: 01/10/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 5
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 5 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('535471', '2025-09-23 09:25:00', '2025-09-23 22:03:00', '2025-10-27 13:25:00', '2025-10-01 13:25:00',
 20.99, 7.00, 0.00, 27.99, 5, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000110' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000110 Zee.Dog Kitchen Topper sabor frango | 300 G | R$ 20.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (27.99, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 17 | Cliente 8 (variado) | Entrega: 11/10/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 8
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 8 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('390278', '2025-09-29 06:38:00', '2025-09-29 15:27:00', '2025-11-05 09:38:00', '2025-10-11 09:38:00',
 451.14, 15.00, 0.00, 466.14, 8, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000057' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000057 Suplemento Ativi 40 mg 30 Comprimidos | 30 COMPRIMIDOS | R$ 111.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000033' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000033 Ração Úmida Natural Pet Delícia Peixe com Legumes para  | 320 G | R$ 35.19
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000047' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000047 Suplemento Avert Condroplex 500 para Cães e Gatos 60 Cá | 60 CÁPSULAS | R$ 74.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000177' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000177 Petisco Jack&Cat Beef Jerky Peixe para Gatos 30g | 30 G | R$ 4.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (466.14, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 18 | Cliente 2 (gatos porte médio) | Entrega: 03/11/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 2
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 2 AND ca.numero = '4000000000000010'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('679843', '2025-10-20 13:38:00', '2025-10-21 03:54:00', '2025-11-29 16:38:00', '2025-11-03 16:38:00',
 10.49, 7.00, 0.00, 17.49, 2, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000116' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000116 iPet Tasty sabor peixe | 250 G | R$ 10.49

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (17.49, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 19 | Cliente 4 (variado) | Entrega: 19/11/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 4
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 4 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('354601', '2025-11-13 09:47:00', '2025-11-14 03:39:00', '2025-12-15 14:47:00', '2025-11-19 14:47:00',
 176.34, 15.00, 0.00, 191.34, 4, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000171' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000171 Snack LongCare Funcional Sensível Salmão e Tilápia para | 50 G | R$ 13.99
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000082' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000082 Suplemento Happy Zen 30 Tabletes 84 g | 30 TABLETES | R$ 44.79

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (191.34, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 20 | Cliente 1 (cães adultos porte médio) | Entrega: 04/12/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 1
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 1 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('950853', '2025-11-21 17:38:00', '2025-11-22 02:21:00', '2025-12-31 17:38:00', '2025-12-04 17:38:00',
 280.94, 15.00, 0.00, 295.94, 1, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000100' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000100 Biscoito Nutrifresh Natural Blueberry, Amora e Framboes | 150 G | R$ 13.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000171' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000171 Snack LongCare Funcional Sensível Salmão e Tilápia para | 50 G | R$ 13.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000093' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000093 Kadi sabor banana e quinoa | 55 G | R$ 4.49
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000072' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000072 Suplemento Vetnil Nutralife Intensiv | 300 G | R$ 121.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (295.94, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 21 | Cliente 4 (variado) | Entrega: 14/12/2025
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 4
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 4 AND ca.numero = '4000000000000036'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('105569', '2025-12-01 11:25:00', '2025-12-02 06:44:00', '2026-01-10 16:25:00', '2025-12-14 16:25:00',
 15.98, 7.00, 0.00, 22.98, 4, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000107' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000107 Nugget Cansei de Ser Gato Sabor Leite | 40 G | R$ 7.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (22.98, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 22 | Cliente 10 (variado) | Entrega: 07/01/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 10
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 10 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('146811', '2025-12-27 13:38:00', '2025-12-28 04:28:00', '2026-02-04 17:38:00', '2026-01-07 17:38:00',
 617.44, 15.00, 0.00, 632.44, 10, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000045' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000045 Suplemento Avert Ograx-3 1000mg para Cães e Gatos 30 Cá | 30 CÁPSULAS | R$ 153.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000022' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000022 Ração Golden Special para Cães | 15 KG | R$ 157.50
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000077' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000077 Suplemento Munnomax Nutrisana 80 g | 80 G | R$ 97.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000097' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000097 Petitos Sticks sabor salmão | 30 G | R$ 5.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (632.44, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 23 | Cliente 2 (gatos porte médio) | Entrega: 18/01/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 2
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 2 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('873146', '2026-01-06 05:47:00', '2026-01-07 00:20:00', '2026-02-14 08:47:00', '2026-01-18 08:47:00',
 814.88, 11.00, 0.00, 825.88, 2, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000017' ORDER BY vp.id LIMIT 1 OFFSET 1)), -- 000017 Ração Fórmula Natural Fresh Meat para Gatos | 10.1 KG | R$ 484.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000016' ORDER BY vp.id LIMIT 1 OFFSET 2)), -- 000016 Ração Golden Seleção Natural para Gatos | 10.1 KG | R$ 199.90
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000020' ORDER BY vp.id LIMIT 1 OFFSET 1)); -- 000020 Ração Biofresh para Gatos Filhotes | 1.5 KG | R$ 129.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (825.88, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 24 | Cliente 9 (variado) | Entrega: 29/01/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 9
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 9 AND ca.numero = '4000000000000085'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('779248', '2026-01-20 09:00:00', '2026-01-20 19:18:00', '2026-02-24 10:00:00', '2026-01-29 10:00:00',
 63.95, 11.00, 0.00, 74.95, 9, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000035' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000035 Patê Selections For Pets para Cães Sabor Carne | 280 G | R$ 11.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000101' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000101 Biscoito Nutrifresh Natural Brócolis, Cenoura e Beterra | 150 G | R$ 13.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (74.95, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 25 | Cliente 9 (variado) | Entrega: 27/02/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 9
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 9 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('417350', '2026-02-14 13:55:00', '2026-02-15 02:46:00', '2026-03-26 16:55:00', '2026-02-27 16:55:00',
 267.96, 11.00, 0.00, 278.96, 9, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000170' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000170 Snack LongCare Funcional Hipersensível para Cães Adulto | 50 G | R$ 15.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000008' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000008 Ração Premier Nutrição Clínica Urinário Gatos | 500 g | R$ 49.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000046' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000046 Suplemento Avert Condroplex 1000 para Cães e Gatos 60 C | 60 CÁPSULAS | R$ 159.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000081' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000081 Suplemento Happy Glow 30 Tabletes 84 g | 30 TABLETES | R$ 41.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (278.96, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 26 | Cliente 3 (variado) | Entrega: 01/03/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 3
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 3 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('212610', '2026-02-20 13:38:00', '2026-02-20 19:16:00', '2026-03-28 17:38:00', '2026-03-01 17:38:00',
 270.00, 7.00, 0.00, 277.00, 3, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000028' ORDER BY vp.id LIMIT 1 OFFSET 1)); -- 000028 Ração Royal Canin Mother & Babycat | 1.5 KG | R$ 135.00

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (277.00, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 27 | Cliente 10 (variado) | Entrega: 23/03/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 10
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 10 AND ca.numero = '4000000000000093'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('172388', '2026-03-16 12:12:00', '2026-03-16 21:51:00', '2026-04-18 15:12:00', '2026-03-23 15:12:00',
 201.94, 15.00, 0.00, 216.94, 10, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000031' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000031 Ração Úmida Nutrifresh para Cães | 300 G | R$ 23.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000091' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000091 BioDog Gourmet Sensitive | 100 G | R$ 32.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000123' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000123 Selections For Pets Orelha Bovina | 250 G | R$ 48.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000129' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000129 Nutrifresh Creamy Treats Frango e Vitaminas para Gatos  | 56 G | R$ 22.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (216.94, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 28 | Cliente 2 (gatos porte médio) | Entrega: 15/04/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 2
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 2 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('688855', '2026-04-08 06:55:00', '2026-04-08 17:11:00', '2026-05-12 09:55:00', '2026-04-15 09:55:00',
 229.98, 7.00, 0.00, 236.98, 2, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000050' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000050 Suplemento Alimentar Avert Ograx Gatos 30 Cápsulas | 30 CÁPSULAS | R$ 114.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (236.98, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 29 | Cliente 4 (variado) | Entrega: 29/04/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 4
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 4 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('822637', '2026-04-18 16:38:00', '2026-04-19 09:03:00', '2026-05-25 18:38:00', '2026-04-29 18:38:00',
 141.99, 7.00, 0.00, 148.99, 4, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000051' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000051 Suplemento Alimentar Avert Cistimicin Vet para Cães e G | 30 COMPRIMIDOS | R$ 141.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (148.99, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 30 | Cliente 6 (variado) | Entrega: 15/05/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 6
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 6 AND ca.numero = '4000000000000051'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('694091', '2026-05-04 14:25:00', '2026-05-05 05:18:00', '2026-06-09 16:25:00', '2026-05-15 16:25:00',
 29.70, 11.00, 0.00, 40.70, 6, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000040' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000040 Ração Úmida Royal Canin Sachê Kitten para Gatos Filhote | 85 G | R$ 9.90

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (40.70, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 31 | Cliente 7 (variado) | Entrega: 29/05/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 7
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 7 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('447887', '2026-05-21 15:25:00', '2026-05-22 00:46:00', '2026-06-26 18:25:00', '2026-05-29 18:25:00',
 62.48, 7.00, 0.00, 69.48, 7, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000069' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000069 Suplemento Organnact Glicol Pet | 30 ML | R$ 51.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000115' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000115 iPet Tasty sabor carne | 250 G | R$ 10.49

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (69.48, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 32 | Cliente 7 (variado) | Entrega: 14/06/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 7
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 7 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('904419', '2026-06-06 14:47:00', '2026-06-06 19:04:00', '2026-07-10 18:47:00', '2026-06-14 18:47:00',
 409.96, 15.00, 0.00, 424.96, 7, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000119' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000119 Natural Farm Traqueia | 12 UNIDADES | R$ 25.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000104' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000104 Nugget Cansei de Ser Gato Sabor Salmão | 40 G | R$ 7.99
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000006' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000006 Ração Premier Nutrição Clínica Obesidade Gatos | 1,5 KG | R$ 108.00

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (424.96, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 33 | Cliente 3 (variado) | Entrega: 03/07/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 3
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 3 AND ca.numero = '4000000000000028'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('380027', '2026-06-20 09:38:00', '2026-06-21 04:11:00', '2026-07-30 14:38:00', '2026-07-03 14:38:00',
 193.99, 11.00, 0.00, 204.99, 3, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000092' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000092 Barkkies Chicken Filet | 100 G | R$ 19.50
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000085' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000085 Suplemento Ourofino Condromax | 30 TABLETES | R$ 154.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (204.99, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 34 | Cliente 10 (variado) | Entrega: 11/07/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 10
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 10 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('993273', '2026-06-27 07:00:00', '2026-06-27 16:08:00', '2026-08-06 12:00:00', '2026-07-11 12:00:00',
 131.95, 11.00, 0.00, 142.95, 10, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000108' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000108 Nugget Cansei de Ser Gato Sabor Requeijão | 40 G | R$ 7.99
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000123' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000123 Selections For Pets Orelha Bovina | 250 G | R$ 48.99
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000125' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000125 Purê Churu Dog Frango com Salmão para Cães 56 g | 56 G | R$ 24.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (142.95, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 35 | Cliente 5 (variado) | Entrega: 25/07/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 5
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 5 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('906290', '2026-07-15 16:47:00', '2026-07-15 18:36:00', '2026-08-21 18:47:00', '2026-07-25 18:47:00',
 287.97, 11.00, 0.00, 298.97, 5, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000133' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000133 Purê Churu Atum e Salmão para Gatos 56 g | 300 G | R$ 65.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000071' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000071 Suplemento Pet Milk 100 g | 100 G | R$ 110.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (298.97, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 36 | Cliente 9 (variado) | Entrega: 25/08/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 9
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 9 AND ca.numero = '4000000000000085'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('647147', '2026-08-19 16:38:00', '2026-08-19 21:59:00', '2026-09-21 16:38:00', '2026-08-25 16:38:00',
 1093.96, 11.00, 0.00, 1104.96, 9, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000053' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000053 Suplemento Hepvet Vetnil para Cães e Gatos 30 Comprimid | 30 COMPRIMIDOS | R$ 139.99
  (3, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000044' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000044 Suplemento Avert Ograx Artro 20 para Cães 30 Cápsulas | 30 CÁPSULAS | R$ 317.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (1104.96, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 37 | Cliente 8 (variado) | Entrega: 01/09/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 8
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 8 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('464288', '2026-08-18 10:25:00', '2026-08-18 14:26:00', '2026-09-27 11:25:00', '2026-09-01 11:25:00',
 669.79, 11.00, 0.00, 680.79, 8, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000012' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000012 Ração Golden Seleção Natural para Cães | 12 KG | R$ 189.90
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000048' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000048 Suplemento Agener União Procart Flex para Cães e Gatos  | 40 CÁPSULAS | R$ 289.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (680.79, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 38 | Cliente 1 (cães adultos porte médio) | Entrega: 23/09/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 1
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 1 AND ca.numero = '4117111111110000'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('948246', '2026-09-12 11:47:00', '2026-09-13 04:03:00', '2026-10-18 15:47:00', '2026-09-23 15:47:00',
 267.79, 11.00, 0.00, 278.79, 1, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000080' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000080 Suplemento Happy Bones 30 Tabletes 84 g | 30 TABLETES | R$ 41.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000011' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000011 Ração Bionatural Prime para Cães Adultos Raças Médias e | 2.5 KG | R$ 112.90

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (278.79, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 39 | Cliente 8 (variado) | Entrega: 10/10/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 8
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 8 AND ca.numero = '4000000000000077'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('167690', '2026-09-29 13:38:00', '2026-09-30 04:50:00', '2026-11-05 15:38:00', '2026-10-10 15:38:00',
 81.97, 11.00, 0.00, 92.97, 8, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (1, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000133' ORDER BY vp.id LIMIT 1 OFFSET 0)), -- 000133 Purê Churu Atum e Salmão para Gatos 56 g | 300 G | R$ 65.99
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000104' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000104 Nugget Cansei de Ser Gato Sabor Salmão | 40 G | R$ 7.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (92.97, @cartao_compra_id, @pedido_id);

-- ---------------------------------------------------------------
-- Pedido 40 | Cliente 6 (variado) | Entrega: 23/10/2026
-- ---------------------------------------------------------------
INSERT IGNORE INTO endereco_compra
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais, observacoes, utilizado,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT e.nome_identificacao, e.cep, e.logradouro, e.bairro, e.numero, e.cidade, e.pais, e.observacoes, TRUE,
       e.cliente_id, e.tipo_endereco_id, e.tipo_residencia_id, e.tipo_logradouro_id, e.estado_id
FROM endereco e
WHERE e.cliente_id = 6
ORDER BY e.id
    LIMIT 1;
SET @endereco_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO cartao_compra (numero, nome_impresso, codigo_seguranca, utilizado, cliente_id, bandeira_id)
SELECT ca.numero, ca.nome_impresso, ca.codigo_seguranca, TRUE, ca.cliente_id, ca.bandeira_id
FROM cartao ca
WHERE ca.cliente_id = 6 AND ca.numero = '4111111111111111'
    LIMIT 1;
SET @cartao_compra_id = LAST_INSERT_ID();

INSERT IGNORE INTO pedido
(codigo, `data`, data_aprovacao, data_previsao_entrega, data_entrega,
 subtotal, frete, desconto, total, cliente_id, endereco_compra_id, status_pedido_id)
VALUES
('433379', '2026-10-09 03:25:00', '2026-10-09 22:14:00', '2026-11-18 08:25:00', '2026-10-23 08:25:00',
 570.98, 11.00, 0.00, 581.98, 6, @endereco_compra_id, @status_entregue);
SET @pedido_id = LAST_INSERT_ID();

INSERT IGNORE INTO item_pedido (quantidade, pedido_id, variacao_produto_id) VALUES
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000024' ORDER BY vp.id LIMIT 1 OFFSET 2)), -- 000024 Ração Royal Canin Medium Adult Cães | 15 KG | R$ 262.50
  (2, @pedido_id, (SELECT vp.id FROM variacao_produto vp JOIN produto pr ON pr.id = vp.produto_id WHERE pr.codigo_produto = '000132' ORDER BY vp.id LIMIT 1 OFFSET 0)); -- 000132 Nutrifresh Creamy Treats Atum, Frango e Vitaminas para  | 56 G | R$ 22.99

INSERT IGNORE INTO pagamento (valor, cartao_compra_id, pedido_id)
VALUES (581.98, @cartao_compra_id, @pedido_id);
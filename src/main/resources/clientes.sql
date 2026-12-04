
-- CLIENTES
-- Senha de todos: PetVitta@123

-- Cliente 1 - Ana Beatriz Souza
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100001', 'Ana Beatriz Souza', '529.982.247-25', '(11) 98888-1001', '2002-03-15',
       'ana.souza01@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'ana.souza01@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100001');

-- Cliente 2 - Bruna Henrique Lima
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100002', 'Bruna Henrique Lima', '312.048.179-36', '(11) 97777-1002', '1999-07-22',
       'bruna.lima02@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'bruna.lima02@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100002');

-- Cliente 3 - Ana Beatriz Souza
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100003', 'Ana Beatriz Souza', '636.868.244-26', '(11) 96666-1003', '2001-11-08',
       'ana.souza03@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'ana.souza03@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100003');

-- Cliente 4 - Diego Ferreira Santos
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100004', 'Diego Ferreira Santos', '209.554.321-11', '(11) 95555-1004', '1998-01-30',
       'diego.santos04@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'diego.santos04@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100004');

-- Cliente 5 - Carla Mendes Oliveira
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100005', 'Carla Mendes Oliveira', '719.910.668-80', '(11) 94444-1005', '2003-05-17',
       'carla.oliveira05@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'carla.oliveira05@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100005');

-- Cliente 6 - Bruno Henrique Lima
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100006', 'Bruno Henrique Lima', '735.406.694-00', '(11) 93333-1006', '2000-09-12',
       'bruno.lima06@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'bruno.lima06@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100006');

-- Cliente 7 - Gabriela Nunes Rocha
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100007', 'Gabriela Nunes Rocha', '701.960.107-30', '(11) 92222-1007', '2002-12-03',
       'gabriela.rocha07@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'gabriela.rocha07@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100007');

-- Cliente 8 - Ana Beatriz Souza
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100008', 'Ana Beatriz Souza', '798.712.408-72', '(11) 91111-1008', '1997-06-25',
       'ana.souza08@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'ana.souza08@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100008');

-- Cliente 9 - Carla Mendes Oliveira
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100009', 'Carla Mendes Oliveira', '482.459.757-96', '(11) 90000-1009', '2004-02-19',
       'carla.oliveira09@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'carla.oliveira09@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100009');

-- Cliente 10 - João Pedro Martins
INSERT IGNORE INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100010', 'João Pedro Martins', '628.919.202-79', '(11) 98888-1010', '1996-10-11',
       'joao.martins10@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'joao.martins10@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100010');


-- ENDEREÇOS PRINCIPAIS

-- Cliente 1
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08710000', 'Rua Professor Flaviano de Melo', 'Centro',
       '100', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Rua'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'ana.souza01@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08710000');

-- Cliente 2
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08720000', 'Rua Tulipa', 'Conjunto Habitacional Brás Cubas',
       '250', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Rua'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'bruna.lima02@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08720000');

-- Cliente 3
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08730000', 'Rua Ipiranga', 'Jardim Santista',
       '350', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Rua'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'ana.souza03@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08730000');

-- Cliente 4
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08740000', 'Avenida Francisco Ferreira Lopes', 'Braz Cubas',
       '420', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Avenida'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'diego.santos04@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08740000');

-- Cliente 5
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08750000', 'Avenida Suécia', 'Jundiapeba',
       '515', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Avenida'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'carla.oliveira05@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08750000');

-- Cliente 6
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08760000', 'Rua Pastor Walter Lopes Balduino', 'Jardim Planalto',
       '630', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Rua'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'bruno.lima06@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08760000');

-- Cliente 7
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08770000', 'Rua Professora Norma Piccolomini de Vicente', 'Jardim Santa Carolina',
       '745', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Rua'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'gabriela.rocha07@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08770000');

-- Cliente 8
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08780000', 'Avenida Vereador Narciso Yague Guimarães', 'Centro Cívico',
       '850', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Avenida'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'ana.souza08@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08780000');

-- Cliente 9
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '08790000', 'Rua Doutor Aristeu Ribeiro de Rezende', 'Vila Oliveira',
       '965', 'Mogi das Cruzes', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Rua'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'carla.oliveira09@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '08790000');

-- Cliente 10
INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)
SELECT 'Casa', '01001000', 'Praça da Sé', 'Sé',
       '1070', 'São Paulo', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = 'Cobrança e Entrega'),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Outro'),
       (SELECT id FROM estado WHERE sigla = 'SP')
FROM cliente c
WHERE c.email = 'joao.martins10@email.com'
  AND NOT EXISTS (SELECT 1 FROM endereco e WHERE e.cliente_id = c.id AND e.cep = '01001000');


-- ENDEREÇOS ADICIONAIS

INSERT IGNORE INTO endereco
(nome_identificacao, cep, logradouro, bairro, numero, cidade, pais,
 cliente_id, tipo_endereco_id, tipo_residencia_id, tipo_logradouro_id, estado_id)

SELECT dados.nome_identificacao, '74003010', dados.logradouro, dados.bairro,
       '100', 'Goiânia', 'Brasil',
       c.id,
       (SELECT id FROM tipo_endereco WHERE descricao = dados.tipo_endereco),
       (SELECT id FROM tipo_residencia WHERE descricao = 'Casa'),
       (SELECT id FROM tipo_logradouro WHERE descricao = 'Rua'),
       (SELECT id FROM estado WHERE sigla = 'GO')
FROM cliente c
         JOIN (
    -- Cliente 1
    SELECT 'ana.souza01@email.com' AS email,
           'Casa do meu pai' AS nome_identificacao,
           'Rua das Palmeiras' AS logradouro,
           'Setor Central' AS bairro,
           'Entrega' AS tipo_endereco
    UNION ALL
    SELECT 'ana.souza01@email.com',
           'Casa da minha mãe', 'Avenida Goiás',
           'Setor Bueno', 'Cobrança'

    -- Cliente 2
    UNION ALL
    SELECT 'bruna.lima02@email.com',
           'Casa do meu pai', 'Rua das Acácias',
           'Jardim América', 'Entrega'
    UNION ALL
    SELECT 'bruna.lima02@email.com',
           'Casa da minha vó', 'Rua 10',
           'Setor Sul', 'Entrega'
    UNION ALL
    SELECT 'bruna.lima02@email.com',
           'Casa da minha mãe', 'Rua 15',
           'Setor Marista', 'Cobrança'

    -- Cliente 3
    UNION ALL
    SELECT 'ana.souza03@email.com',
           'Casa do meu pai', 'Rua dos Lírios',
           'Setor Aeroporto', 'Entrega'
    UNION ALL
    SELECT 'ana.souza03@email.com',
           'Casa da minha vó', 'Rua 8',
           'Setor Leste Universitário', 'Entrega'
    UNION ALL
    SELECT 'ana.souza03@email.com',
           'Casa da minha mãe', 'Avenida T-4',
           'Setor Bueno', 'Cobrança'

    -- Cliente 4
    UNION ALL
    SELECT 'diego.santos04@email.com',
           'Casa do meu pai', 'Rua das Flores',
           'Setor Campinas', 'Entrega'
    UNION ALL
    SELECT 'diego.santos04@email.com',
           'Casa da minha vó', 'Rua 20',
           'Setor Pedro Ludovico', 'Entrega'
    UNION ALL
    SELECT 'diego.santos04@email.com',
           'Casa da minha mãe', 'Rua 12',
           'Setor Oeste', 'Cobrança'

    -- Cliente 5
    UNION ALL
    SELECT 'carla.oliveira05@email.com',
           'Casa do meu pai', 'Rua do Cerrado',
           'Jardim Goiás', 'Entrega'
    UNION ALL
    SELECT 'carla.oliveira05@email.com',
           'Casa da minha vó', 'Rua 5',
           'Setor Sul', 'Entrega'
    UNION ALL
    SELECT 'carla.oliveira05@email.com',
           'Casa da minha mãe', 'Avenida 85',
           'Setor Marista', 'Cobrança'

    -- Cliente 6
    UNION ALL
    SELECT 'bruno.lima06@email.com',
           'Casa do meu pai', 'Rua das Oliveiras',
           'Setor Coimbra', 'Entrega'
    UNION ALL
    SELECT 'bruno.lima06@email.com',
           'Casa da minha vó', 'Rua 3',
           'Setor Universitário', 'Entrega'
    UNION ALL
    SELECT 'bruno.lima06@email.com',
           'Casa da minha mãe', 'Rua 9',
           'Setor Bueno', 'Cobrança'

    -- Cliente 7
    UNION ALL
    SELECT 'gabriela.rocha07@email.com',
           'Casa do meu pai', 'Rua dos Girassóis',
           'Setor Pedro Ludovico', 'Entrega'
    UNION ALL
    SELECT 'gabriela.rocha07@email.com',
           'Casa da minha vó', 'Rua 14',
           'Setor Central', 'Entrega'
    UNION ALL
    SELECT 'gabriela.rocha07@email.com',
           'Casa da minha mãe', 'Avenida T-63',
           'Jardim América', 'Cobrança'

    -- Cliente 8
    UNION ALL
    SELECT 'ana.souza08@email.com',
           'Casa do meu pai', 'Rua das Orquídeas',
           'Setor Oeste', 'Entrega'
    UNION ALL
    SELECT 'ana.souza08@email.com',
           'Casa da minha mãe', 'Rua 22',
           'Setor Sul', 'Cobrança'

    -- Cliente 9
    UNION ALL
    SELECT 'carla.oliveira09@email.com',
           'Casa do meu pai', 'Rua das Bromélias',
           'Jardim Goiás', 'Entrega'
    UNION ALL
    SELECT 'carla.oliveira09@email.com',
           'Casa da minha vó', 'Rua 16',
           'Setor Aeroporto', 'Entrega'
    UNION ALL
    SELECT 'carla.oliveira09@email.com',
           'Casa da minha mãe', 'Avenida T-9',
           'Setor Bueno', 'Cobrança'

    -- Cliente 10
    UNION ALL
    SELECT 'joao.martins10@email.com',
           'Casa do meu pai', 'Rua dos Pinheiros',
           'Setor Leste Universitário', 'Entrega'
    UNION ALL
    SELECT 'joao.martins10@email.com',
           'Casa da minha vó', 'Rua 18',
           'Setor Marista', 'Entrega'
    UNION ALL
    SELECT 'joao.martins10@email.com',
           'Casa da minha mãe', 'Avenida Anhanguera',
           'Setor Central', 'Cobrança'
) dados ON dados.email = c.email

WHERE NOT EXISTS (
    SELECT 1
    FROM endereco e
    WHERE e.cliente_id = c.id
      AND e.nome_identificacao = dados.nome_identificacao
);


-- CARTÕES
-- Todos os cartões utilizam a bandeira Visa.
-- Código de segurança: 123
-- Primeiro cartão: preferencial
-- Terceiro cartão: inválido

-- Cliente 1
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000002' AS numero,
           'ANA BEATRIZ SOUZA' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'ANA BEATRIZ SOUZA', FALSE
) v ON TRUE
WHERE c.email = 'ana.souza01@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 2
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000010' AS numero,
           'BRUNA HENRIQUE LIMA' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'BRUNA HENRIQUE LIMA', FALSE
) v ON TRUE
WHERE c.email = 'bruna.lima02@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 3
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000028' AS numero,
           'ANA BEATRIZ SOUZA' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'ANA BEATRIZ SOUZA', FALSE
) v ON TRUE
WHERE c.email = 'ana.souza03@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 4
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000036' AS numero,
           'DIEGO FERREIRA SANTOS' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'DIEGO FERREIRA SANTOS', FALSE
) v ON TRUE
WHERE c.email = 'diego.santos04@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 5
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000044' AS numero,
           'CARLA MENDES OLIVEIRA' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'CARLA MENDES OLIVEIRA', FALSE
) v ON TRUE
WHERE c.email = 'carla.oliveira05@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 6
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000051' AS numero,
           'BRUNO HENRIQUE LIMA' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'BRUNO HENRIQUE LIMA', FALSE
) v ON TRUE
WHERE c.email = 'bruno.lima06@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 7
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000069' AS numero,
           'GABRIELA NUNES ROCHA' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'GABRIELA NUNES ROCHA', FALSE
) v ON TRUE
WHERE c.email = 'gabriela.rocha07@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 8
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000077' AS numero,
           'ANA BEATRIZ SOUZA' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'ANA BEATRIZ SOUZA', FALSE
) v ON TRUE
WHERE c.email = 'ana.souza08@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 9
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000085' AS numero,
           'CARLA MENDES OLIVEIRA' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'CARLA MENDES OLIVEIRA', FALSE
) v ON TRUE
WHERE c.email = 'carla.oliveira09@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

-- Cliente 10
INSERT IGNORE INTO cartao
(numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, v.nome_impresso, '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000093' AS numero,
           'JOÃO PEDRO MARTINS' AS nome_impresso,
           TRUE AS preferencial
    UNION ALL
    SELECT '4111111111111111', 'JOÃO PEDRO MARTINS', FALSE
) v ON TRUE
WHERE c.email = 'joao.martins10@email.com'
  AND NOT EXISTS (
    SELECT 1 FROM cartao ca
    WHERE ca.cliente_id = c.id AND ca.numero = v.numero
);

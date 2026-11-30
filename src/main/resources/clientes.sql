
-- CLIENTES
-- Senha de todos: PetVitta@123

-- Ana Beatriz Souza
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100001', 'Ana Beatriz Souza', '529.982.247-25', '(11) 98888-1001', '2002-03-15',
       'ana.souza01@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'ana.souza01@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100001');

-- Bruna Henrique Lima
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100002', 'Bruna Henrique Lima', '312.048.179-36', '(11) 97777-1002', '1999-07-22',
       'bruna.lima02@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'bruna.lima02@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100002');

-- Ana Beatriz Souza
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100003', 'Ana Beatriz Souza', '636.868.244-26', '(11) 96666-1003', '2001-11-08',
       'ana.souza03@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'ana.souza03@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100003');

-- Diego Ferreira Santos
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100004', 'Diego Ferreira Santos', '209.554.321-11', '(11) 95555-1004', '1998-01-30',
       'diego.santos04@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'diego.santos04@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100004');

-- Carla Mendes Oliveira
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100005', 'Carla Mendes Oliveira', '719.910.668-80', '(11) 94444-1005', '2003-05-17',
       'carla.oliveira05@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'carla.oliveira05@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100005');

-- Bruno Henrique Lima
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100006', 'Bruno Henrique Lima', '735.406.694-00', '(11) 93333-1006', '2000-09-12',
       'bruno.lima06@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'bruno.lima06@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100006');

-- Gabriela Nunes Rocha
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100007', 'Gabriela Nunes Rocha', '701.960.107-30', '(11) 92222-1007', '2002-12-03',
       'gabriela.rocha07@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'gabriela.rocha07@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100007');

-- Ana Beatriz Souza
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100008', 'Ana Beatriz Souza', '798.712.408-72', '(11) 91111-1008', '1997-06-25',
       'ana.souza08@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'ana.souza08@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100008');

-- Carla Mendes Oliveira
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100009', 'Carla Mendes Oliveira', '482.459.757-96', '(11) 90000-1009', '2004-02-19',
       'carla.oliveira09@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'carla.oliveira09@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100009');

-- João Pedro Martins
INSERT INTO cliente
(codigo, nome, cpf, telefone, data_nascimento, email, senha, ativo, ranking, tipo_telefone_id, genero_id)
SELECT '100010', 'João Pedro Martins', '628.919.202-79', '(11) 98888-1010', '1996-10-11',
       'joao.martins10@email.com',
       '$2y$10$vNKdQ9ZquwrObb0nzGk4K.Pv0UDdZp6sQz4Zxp7HYDyrL0l..XJ.2',
       TRUE, 0,
       (SELECT id FROM tipo_telefone WHERE descricao = 'Celular'),
       (SELECT id FROM genero WHERE descricao = 'Feminino')
    WHERE NOT EXISTS (SELECT 1 FROM cliente WHERE email = 'joao.martins10@email.com')
AND NOT EXISTS (SELECT 1 FROM cliente WHERE codigo = '100010');


-- =========================================
-- ENDEREÇOS
-- =========================================

-- Cliente 1
INSERT INTO endereco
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
INSERT INTO endereco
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
INSERT INTO endereco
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
INSERT INTO endereco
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
INSERT INTO endereco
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
INSERT INTO endereco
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
INSERT INTO endereco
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
INSERT INTO endereco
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
INSERT INTO endereco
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
INSERT INTO endereco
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


-- =========================================
-- CARTÕES
-- =========================================

-- Todos os cartões utilizam a bandeira Visa.
-- Código de segurança: 123
-- Primeiro cartão: preferencial.

-- Cliente 1
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'ANA BEATRIZ SOUZA', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000002' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'ana.souza01@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 2
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'BRUNA HENRIQUE LIMA', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000010' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'bruna.lima02@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 3
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'ANA BEATRIZ SOUZA', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000028' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'ana.souza03@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 4
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'DIEGO FERREIRA SANTOS', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000036' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'diego.santos04@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 5
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'CARLA MENDES OLIVEIRA', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000044' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'carla.oliveira05@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 6
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'BRUNO HENRIQUE LIMA', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000051' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'bruno.lima06@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 7
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'GABRIELA NUNES ROCHA', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000069' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'gabriela.rocha07@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 8
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'ANA BEATRIZ SOUZA', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000077' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'ana.souza08@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 9
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'CARLA MENDES OLIVEIRA', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000085' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'carla.oliveira09@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

-- Cliente 10
INSERT INTO cartao (numero, nome_impresso, codigo_seguranca, preferencial, cliente_id, bandeira_id)
SELECT v.numero, 'JOÃO PEDRO MARTINS', '123', v.preferencial, c.id, b.id
FROM cliente c
         JOIN bandeira b ON b.descricao = 'Visa'
         JOIN (
    SELECT '4000000000000093' AS numero, TRUE AS preferencial
    UNION ALL SELECT '4111111111111111', FALSE
    UNION ALL SELECT '4117111111110000', FALSE
) v ON TRUE
WHERE c.email = 'joao.martins10@email.com'
  AND NOT EXISTS (SELECT 1 FROM cartao ca WHERE ca.cliente_id = c.id AND ca.numero = v.numero);

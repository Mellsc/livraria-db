
INSERT INTO livros (isbn, titulo, autor, preco) VALUES
    ('9788500000002', 'Memórias Póstumas de Brás Cubas', 'Machado de Assis',         42.50),
    ('9788500000003', 'Capitães da Areia',               'Jorge Amado',              45.00),
    ('9788500000004', 'A Hora da Estrela',               'Clarice Lispector',        34.90),
    ('9788500000005', 'Vidas Secas',                     'Graciliano Ramos',         36.90),
    ('9788500000006', 'Ensaio sobre a Cegueira',         'José Saramago',            55.00),
    ('9788500000007', 'O Hobbit',                        'J.R.R. Tolkien',           59.90),
    ('9788500000008', '1984',                            'George Orwell',            35.00),
    ('9788500000009', 'A Revolução dos Bichos',          'George Orwell',            29.90),
    ('9788500000010', 'O Pequeno Príncipe',              'Antoine de Saint-Exupéry', 32.90),
    ('9788500000011', 'Cem Anos de Solidão',             'Gabriel García Márquez',   62.90),
    ('9788500000012', 'Fahrenheit 451',                  'Ray Bradbury',             46.90),
    ('9788500000013', 'Duna',                            'Frank Herbert',            79.90),
    ('9788500000014', 'Orgulho e Preconceito',           'Jane Austen',              41.90),
    ('9788500000015', 'O Cortiço',                       'Aluísio Azevedo',          33.90);



    INSERT INTO venda (data_compra, modo_pagamento) VALUES
    ('2024-01-05', 'pix'),
    ('2024-01-12', 'crédito'),
    ('2024-01-20', 'pix'),
    ('2024-01-28', 'boleto'),
    ('2024-02-03', 'débito'),
    ('2024-02-10', 'pix'),
    ('2024-02-18', 'crédito'),
    ('2024-02-25', 'dinheiro'),
    ('2024-03-02', 'pix'),
    ('2024-03-09', 'crédito'),
    ('2024-03-16', 'débito'),
    ('2024-03-23', 'pix'),
    ('2024-03-30', 'boleto'),
    ('2024-04-06', 'pix'),
    ('2024-04-13', 'crédito'),
    ('2024-04-20', 'pix'),
    ('2024-04-27', 'débito'),
    ('2024-05-04', 'pix'),
    ('2024-05-11', 'crédito'),
    ('2024-05-18', 'dinheiro');
 
 INSERT INTO itens_venda (venda_id, livro_id, quantidade, preco_unitario) VALUES
    (1, 1, 1, 39.90),
    (1, 3, 2, 45.00),
    (2, 7, 1, 59.90),
    (3, 2, 1, 42.50),
    (3, 8, 1, 35.00),
    (4, 6, 1, 55.00),
    (5, 1, 3, 39.90),
    (6, 7, 2, 59.90),
    (6, 8, 1, 35.00),
    (7, 3, 1, 45.00),
    (7, 6, 1, 55.00),
    (8, 2, 2, 42.50),
    (9, 10, 1, 32.90),
    (9, 9, 2, 29.90),
    (10, 11, 1, 62.90),
    (11, 12, 1, 46.90),
    (11, 4, 1, 34.90),
    (12, 13, 1, 79.90),
    (13, 5, 2, 36.90),
    (14, 14, 1, 41.90),
    (14, 14, 1, 33.90),
    (15, 7, 1, 59.90),
    (15, 11, 1, 62.90),
    (16, 1, 1, 39.90),
    (16, 8, 2, 35.00),
    (17, 13, 1, 79.90),
    (18, 3, 1, 45.00),
    (18, 10, 1, 32.90),
    (18, 9, 1, 29.90),
    (19, 6, 1, 55.00),
    (19, 12, 1, 46.90),
    (20, 4, 2, 34.90);

INSERT INTO clientes (nome, email, telefone, cidade, estado)
VALUES
('Ana Souza', 'ana.souza@email.com', '11999990001', 'São Paulo', 'SP'),
('Bruno Lima', 'bruno.lima@email.com', '21999990002', 'Rio de Janeiro', 'RJ'),
('Carla Dias', 'carla.dias@email.com', '31999990003', 'Belo Horizonte', 'MG'),
('Diego Rocha', 'diego.rocha@email.com', '61999990004', 'Brasília', 'DF'),
('Fernanda Alves', 'fernanda.alves@email.com', '41999990005', 'Curitiba', 'PR'),
('Gabriel Costa', 'gabriel.costa@email.com', '51999990006', 'Porto Alegre', 'RS'),
('Juliana Martins', 'juliana.martins@email.com', '71999990007', 'Salvador', 'BA'),
('Lucas Ferreira', 'lucas.ferreira@email.com', '81999990008', 'Recife', 'PE'),
('Mariana Ribeiro', 'mariana.ribeiro@email.com', '85999990009', 'Fortaleza', 'CE'),
('Pedro Henrique', 'pedro.henrique@email.com', '62999990010', 'Goiânia', 'GO'),
('Camila Oliveira', 'camila.oliveira@email.com', '27999990011', 'Vitória', 'ES'),
('Rafael Mendes', 'rafael.mendes@email.com', '48999990012', 'Florianópolis', 'SC'),
('Beatriz Santos', 'beatriz.santos@email.com', '91999990013', 'Belém', 'PA'),
('Thiago Almeida', 'thiago.almeida@email.com', '92999990014', 'Manaus', 'AM'),
('Larissa Gomes', 'larissa.gomes@email.com', '84999990015', 'Natal', 'RN'),
('Felipe Carvalho', 'felipe.carvalho@email.com', '67999990016', 'Campo Grande', 'MS'),
('Isabela Nunes', 'isabela.nunes@email.com', '65999990017', 'Cuiabá', 'MT'),
('Matheus Barbosa', 'matheus.barbosa@email.com', '86999990018', 'Teresina', 'PI'),
('Renata Castro', 'renata.castro@email.com', '82999990019', 'Maceió', 'AL'),
('Eduardo Pereira', 'eduardo.pereira@email.com', '98999990020', 'São Luís', 'MA')
RETURNING id, nome, cidade, estado;


UPDATE venda AS v
SET cliente_id = dados.cliente_id
FROM (
    VALUES
        (1, 1),
        (2, 2),
        (3, 1),
        (4, 3),
        (5, 4),
        (6, 2),
        (7, 5),
        (8, 1),
        (9, 6),
        (10, 7),
        (11, 3),
        (12, 8),
        (13, 9),
        (14, 4),
        (15, 10),
        (16, 5),
        (17, 11),
        (18, 2),
        (19, 12),
        (20, 1)
) AS dados(venda_id, cliente_id)
WHERE v.id = dados.venda_id
  AND v.cliente_id IS NULL
RETURNING
    v.id AS venda_id,
    v.cliente_id;
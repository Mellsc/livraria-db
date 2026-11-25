CREATE DATABASE livraria_db;

CREATE TABLE livros (
    id     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    isbn   VARCHAR(20)   NOT NULL UNIQUE,
    titulo VARCHAR(200)  NOT NULL,
    autor  VARCHAR(150)  NOT NULL,
    preco  NUMERIC(10,2) NOT NULL CHECK (preco >= 0)
);

CREATE TABLE venda (
    id             INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    data_compra    TIMESTAMPTZ NOT NULL DEFAULT NOW(),  
    modo_pagamento VARCHAR(20) NOT NULL
        CONSTRAINT chk_pagamento
        CHECK (modo_pagamento IN ('crédito', 'débito', 'pix', 'boleto', 'dinheiro'))
);

CREATE TABLE itens_venda (
    id             INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    venda_id       INT NOT NULL REFERENCES venda(id) ON DELETE CASCADE,
    livro_id       INT NOT NULL REFERENCES livros(id) ON DELETE RESTRICT,
    quantidade     INT NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL CHECK (preco_unitario >= 0)
);

CREATE TABLE clientes (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    cidade VARCHAR(100),
    estado CHAR(2),
    data_cadastro TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE venda
ADD COLUMN cliente_id INTEGER
REFERENCES clientes(id);

CREATE INDEX idx_itens_venda_venda ON itens_venda(venda_id);
CREATE INDEX idx_itens_venda_livro ON itens_venda(livro_id);
CREATE DATABASE manutencao_industria;
USE manutencao_industria;

CREATE TABLE LOCAL_OPERACAO (
    id_local INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(150) NOT NULL,
    PRIMARY KEY (id_local)
);

CREATE TABLE FABRICANTE (
    id_fabricante INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_fabricante)
);

CREATE TABLE CATEGORIA (
    id_categoria INT NOT NULL AUTO_INCREMENT,
    descricao VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_categoria)
);

CREATE TABLE TIPO_MANUTENCAO (
    id_tipo_manutencao INT NOT NULL AUTO_INCREMENT,
    descricao VARCHAR(100) NOT NULL UNIQUE,
    PRIMARY KEY (id_tipo_manutencao)
);

CREATE TABLE FORNECEDOR (
    id_fornecedor INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20) NULL,
    email VARCHAR(100) NULL,
    PRIMARY KEY (id_fornecedor)
);

CREATE TABLE TECNICO (
    id_tecnico INT NOT NULL AUTO_INCREMENT,
    id_categoria INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NULL,
    anos_experiencia INT NOT NULL,
    PRIMARY KEY (id_tecnico)
);

CREATE TABLE EQUIPAMENTO (
    id_equipamento INT NOT NULL AUTO_INCREMENT,
    id_local INT NOT NULL,
    id_fabricante INT NOT NULL,
    id_categoria INT NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ativo',
    nome VARCHAR(100) NOT NULL,
    periodicidade_unidade VARCHAR(10) NOT NULL,
    periodicidade_qtd INT NOT NULL,
    data_aquisicao DATE NOT NULL,
    custo_aquisicao DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (id_equipamento)
);

CREATE TABLE PECA (
    id_peca INT NOT NULL AUTO_INCREMENT,
    id_fornecedor INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    custo_unitario DECIMAL(10,2) NOT NULL,
    especificacao VARCHAR(255) NOT NULL,
    qtd_estoque INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id_peca)
);

CREATE TABLE ORDEM_MANUTENCAO (
    id_om INT NOT NULL AUTO_INCREMENT,
    id_equipamento INT NOT NULL,
    id_tecnico INT NOT NULL,
    id_tipo_manutencao INT NOT NULL,
    descricao VARCHAR(255) NULL,
    data_solicitacao DATE NOT NULL,
    data_conclusao DATE NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pendente',
    custo_mao_obra DECIMAL(10,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (id_om)
);

CREATE TABLE OM_PECA (
    id_om INT NOT NULL,
    id_peca INT NOT NULL,
    quantidade INT NOT NULL,
    custo_unitario_aplicado DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_om, id_peca)
);

CREATE TABLE PECA_EQUIPAMENTO (
    id_peca INT NOT NULL,
    id_equipamento INT NOT NULL,
    PRIMARY KEY (id_peca, id_equipamento)
);
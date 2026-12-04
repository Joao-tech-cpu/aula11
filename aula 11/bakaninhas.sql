-- ==========================================
-- 1. CRIAÇÃO DO BANCO DE DADOS
-- ==========================================
DROP DATABASE IF EXISTS bakaninhas;
CREATE DATABASE bakaninhas;
USE bakaninhas;

-- ==========================================
-- 2. CRIAÇÃO DAS TABELAS
-- ==========================================

-- Tabela Clientes (9 colunas)
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(100),
    telefone VARCHAR(20),
    rua VARCHAR(150),
    numero VARCHAR(10),
    bairro VARCHAR(100),
    cep VARCHAR(9) DEFAULT '13670-000'
);

-- Tabela Produtos (8 colunas)
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    descricao VARCHAR(255),
    categoria VARCHAR(50),
    marca VARCHAR(50),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela Pedidos (10 colunas)
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 1,
    valor_unitario DECIMAL(10, 2) NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    forma_pagamento VARCHAR(50) NOT NULL,
    status_pedido VARCHAR(30) DEFAULT 'Pendente',
    observacoes VARCHAR(255),
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id_cliente),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- ==========================================
-- 3. INSERÇÃO DE DADOS (8 ITENS POR TABELA)
-- ==========================================

-- Inserindo 8 Clientes (endereços de Santa Rita do Passa Quatro)
INSERT INTO clientes (nome, cpf, email, telefone, rua, numero, bairro, cep) VALUES
('Ana Paula Souza', '111.222.333-44', 'ana.souza@email.com', '(19) 99111-1111', 'Rua Inácio Ribeiro', '120', 'Centro', '13670-000'),
('Carlos Eduardo Lima', '222.333.444-55', 'carlos.lima@email.com', '(19) 99222-2222', 'Avenida Severino Meirelles', '450', 'Centro', '13670-000'),
('Mariana Costa', '333.444.555-66', 'mariana.costa@email.com', '(19) 99333-3333', 'Rua José Bonifácio', '88', 'Vila Kennedy', '13670-000'),
('João Pedro Oliveira', '444.555.666-77', 'joao.pedro@email.com', '(19) 99444-4444', 'Rua Victor Meirelles', '310', 'Jardim Planalto', '13670-000'),
('Fernanda Almeida', '555.666.777-88', 'fernanda.a@email.com', '(19) 99555-5555', 'Rua Campos Salles', '512', 'Centro', '13670-000'),
('Lucas Mendes', '666.777.888-99', 'lucas.mendes@email.com', '(19) 99666-6666', 'Rua Duque de Caxias', '74', 'Vila Operária', '13670-000'),
('Beatriz Santos', '777.888.999-00', 'beatriz.s@email.com', '(19) 99777-7777', 'Rua Visconde do Rio Branco', '905', 'Jardim São Luiz', '13670-000'),
('Rafael Pereira', '888.999.000-11', 'rafael.p@email.com', '(19) 99888-8888', 'Avenida Padre Pio', '230', 'Cinco Lagoinhas', '13670-000');

-- Inserindo 8 Produtos
INSERT INTO produtos (nome, preco, quantidade, descricao, categoria, marca) VALUES
('Camiseta Básica Algodão', 49.90, 50, 'Camiseta 100% algodão cor preta', 'Vestuário', 'Hering'),
('Calça Jeans Slim', 129.90, 30, 'Calça jeans azul escuro corte slim', 'Vestuário', 'Levi''s'),
('Tênis Esportivo Runner', 249.90, 20, 'Tênis leve ideal para caminhada e corrida', 'Calçados', 'Olympikus'),
('Mochila Escolar Reforçada', 119.50, 15, 'Mochila preta com compartimento para notebook', 'Acessórios', 'Dell'),
('Garrafa Térmica Inox 500ml', 65.00, 40, 'Mantém líquidos gelados por até 12h', 'Utilidades', 'Pacco'),
('Fone de Ouvido Bluetooth', 89.90, 25, 'Fone sem fio com microfone integrado', 'Eletrônicos', 'JBL'),
('Relógio Digital Esportivo', 159.00, 18, 'Relógio resistente à água com cronômetro', 'Acessórios', 'Casio'),
('Boné Aba Curva', 39.90, 35, 'Boné ajustável tecido sarja azul marinho', 'Acessórios', 'Nike');

-- Inserindo 8 Pedidos (conectando clientes de 1 a 8 e produtos de 1 a 8)
INSERT INTO pedidos (cliente_id, produto_id, quantidade, valor_unitario, valor_total, forma_pagamento, status_pedido, observacoes) VALUES
(1, 1, 2, 49.90, 99.80, 'PIX', 'Concluído', 'Entregar no período da tarde'),
(2, 3, 1, 249.90, 249.90, 'Cartão de Crédito', 'Enviado', 'Tamanho 41'),
(3, 2, 1, 129.90, 129.90, 'Cartão de Débito', 'Concluído', 'Sem observações'),
(4, 6, 1, 89.90, 89.90, 'PIX', 'Pendente', 'Aguardando confirmação do pagamento'),
(5, 4, 1, 119.50, 119.50, 'Boleto', 'Concluído', 'Presente - embrulhar'),
(6, 5, 3, 65.00, 195.00, 'PIX', 'Enviado', 'Cores variadas'),
(7, 7, 1, 159.00, 159.00, 'Cartão de Crédito', 'Concluído', 'Cliente retirou na loja'),
(8, 8, 2, 39.90, 79.80, 'Dinheiro', 'Pendente', 'Troco para R$ 100,00');

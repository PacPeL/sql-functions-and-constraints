CREATE TABLE Clientes (
	Id INT PRIMARY KEY IDENTITY(1,1),
	Nome VARCHAR(100) CONSTRAINT NH_Clientes_Nome NOT NULL,
	Email VARCHAR(100) NULL,
	DataCadastro DATE CONSTRAINT NH_Clientes_DataCadastro NOT NULL
);

CREATE TABLE Funcionarios(
	Id INT PRIMARY KEY IDENTITY(1,1),
	Nome VARCHAR(100) NOT NULL,
	Idade INT CONSTRAINT CK_Funcionarios_Idade CHECK (Idade >= 18),
	Salario DECIMAL(10,2) CHECK (Salario > 0)
)

CREATE TABLE Produtos (
	Id INT PRIMARY KEY IDENTITY(1,1),
	Nome VARCHAR(100) NOT NULL,
	Preco DECIMAL(10,2) CONSTRAINT DF_Produtos_Preco DEFAULT 0.00,
	DataCadastro DATE DEFAULT GETDATE()
);

--ALTER TABLE NomeDaTabela;
--DROP CONSTRAINT	NomeDaConstraint;

DROP TABLE Produtos

CREATE TABLE Produtos (
	Id INT PRIMARY KEY IDENTITY(1,1),
	Nome VARCHAR(100) NOT NULL,
	Preco DECIMAL(10,2) CONSTRAINT DF_Produtos_Preco DEFAULT 0.00,
);


--INSERT INTO Produtos (Nome, Preco) VALUES
--('Chocolate', 17.00),
--('Cocacola', 11.00)
--INSERT INTO Produtos (Nome) VALUES
--('Idk')

SELECT * FROM Produtos

--ALTER TABLE NomeDaTabela;
--DROP CONSTRAINT NomeDaConstraint;



CREATE TABLE Clientes2(
	Id INT PRIMARY KEY IDENTITY(1,1),
	Nome VARCHAR(100) NOT NULL,
	Email VARCHAR(100) NULL,
	Cidade VARCHAR(50)
)

INSERT INTO Clientes2 (Nome, Email, Cidade) VALUES
('Carlos Silva', 'carlos.silva@email.com', 'São Paulo'),
('Mariana Souza', 'mariana.souza@email.com', 'Rio de Janeiro'),
('João Pereira', 'joao.pereira@email.com', 'São Paulo'),
('Ana Costa', 'ana.costa@email.com', 'Belo Horizonte'),
('Pedro Santos', 'pedro.santos@email.com', 'São Paulo'),
('Fernanda Lima', 'fernanda.lima@email.com', 'Rio de Janeiro'),
('Lucas Oliveira', 'lucas.oliveira@email.com', 'Curitiba'),
('Beatriz Rocha', 'beatriz.rocha@email.com', 'Belo Horizonte'),
('Rafael Gomes', 'rafael.gomes@email.com', 'Curitiba'),
('Patrícia Alves', 'patricia.alves@email.com', 'São Paulo');


CREATE OR ALTER PROCEDURE sp_ObterClientesProCidade
	@Cidade VARCHAR(50)
AS
BEGIN
	SELECT Id, Nome, Email, Cidade
	FROM Clientes2
	WHERE Cidade = @Cidade
END;

SELECT * FROM Clientes2
EXEC sp_ObterClientesProCidade 'São Paulo';


CREATE TABLE Produtos2(
	Id INT PRIMARY KEY IDENTITY(1,1),
	Nome VARCHAR(100) NOT NULL,
	Preco DECIMAL(10,2) CONSTRAINT DF_Produtos2_Preco DEFAULT 0.00,
	Tamanho VARCHAR(10) NOT NULL
)

INSERT INTO Produtos2 (Nome, Preco, Tamanho) VALUES
('Camiseta Polo', 59.90, 'M'),
('Camiseta Polo', 59.90, 'G'),
('Calça Jeans', 129.99, 'M'),
('Calça Jeans', 129.99, 'G'),
('Tênis Esportivo', 249.90, '40'),
('Tênis Esportivo', 249.90, '42'),
('Boné Aba Reta', 39.90, 'M'),
('Boné Aba Reta', 39.90, 'G'),
('Jaqueta Jeans', 199.99, 'M'),
('Jaqueta Jeans', 199.99, 'G'),
('Camisa Social', 89.90, 'M'),
('Camisa Social', 89.90, 'G'),
('Camisa Social', 89.90, 'M'),
('Meias Esportivas', 19.90, 'S'),
('Meias Esportivas', 19.90, 'M'),
('Shorts Praia', 69.90, 'M'),
('Shorts Praia', 69.90, 'G'),
('Relógio Digital', 299.90, 'M'),
('Relógio Digital', 299.90, 'G'),
('Mochila Escolar', 149.90, 'M');


CREATE FUNCTION CalcularDesconto(@Preco DECIMAL(13,2), @Porcentagem INT)
RETURNS DECIMAL(13,2)

BEGIN
	RETURN @Preco - @Preco / 100 * @Porcentagem
END

--

CREATE FUNCTION CalcularDesconto2(@Preco DECIMAL(13,2), @Porcentagem INT)
RETURNS DECIMAL(13,2)

BEGIN
	RETURN @Preco / 100 * @Porcentagem
END

--

SELECT Nome, Preco, dbo.CalcularDesconto(Preco,10) PrecoComDesconto, dbo.CalcularDesconto2(Preco,10) Desconto
FROM Produtos2 
WHERE Tamanho = 'M'

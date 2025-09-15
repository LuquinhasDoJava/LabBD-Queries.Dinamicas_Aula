CREATE DATABASE LabBD
GO
USE LabBD
GO

CREATE TABLE Produto (
codigo	INT					NOT NULL,
nome	VARCHAR(100)		NOT NULL,
valor	DECIMAL(7,2)		NOT NULL,
PRIMARY KEY (codigo)
)
GO

INSERT INTO Produto (Codigo, Nome, Valor) VALUES (1, 'Teclado USB', 50.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (2, 'Mouse Óptico', 30.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (3, 'Monitor 21 Polegadas', 750.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (4, 'Notebook Intel i5', 3200.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (5, 'HD Externo 1TB', 400.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (6, 'Pen Drive 64GB', 60.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (7, 'Impressora Multifuncional', 950.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (8, 'Cabo HDMI 2m', 25.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (9, 'Webcam Full HD', 120.00);
INSERT INTO Produto (Codigo, Nome, Valor) VALUES (10, 'Headset Gamer', 180.00);
GO

CREATE TABLE ENTRADA (
codigo_transacao	INT				NOT NULL,
codigo_produto		INT				NOT NULL,
quantidade			INT				NOT NULL,
valor_total			DECIMAL(10,2)	NOT NULL,
PRIMARY KEY (codigo_transacao),
FOREIGN KEY (codigo_produto) REFERENCES produto (codigo)
)

CREATE TABLE SAIDA (
codigo_transacao	INT				NOT NULL,
codigo_produto		INT				NOT NULL,
quantidade			INT				NOT NULL,
valor_total			DECIMAL(10,2)	NOT NULL,
PRIMARY KEY (codigo_transacao),
FOREIGN KEY (codigo_produto) REFERENCES produto (codigo)
)
GO

CREATE PROCEDURE sp_registro @tipo	CHAR(1),
							 @cod_trans	INT,
							 @cod_prod	INT,
							 @qtd		INT
AS
BEGIN
	DECLARE @valor_produto DECIMAL(10,2)
	DECLARE @valor_total   DECIMAL(10,2)

	SELECT @valor_produto = valor
	FROM Produto
	WHERE codigo = @cod_prod

	SET @valor_total = @valor_produto * @qtd

	IF @tipo = 'e'
	BEGIN
		INSERT INTO ENTRADA (codigo_transacao, codigo_produto, quantidade, valor_total)
		VALUES (@cod_trans, @cod_prod, @qtd, @valor_total)
	END
	ELSE IF @tipo = 's'
	BEGIN
		INSERT INTO SAIDA (codigo_transacao, codigo_produto, quantidade, valor_total)
		VALUES (@cod_trans, @cod_prod, @qtd, @valor_total)
	END
	ELSE
	BEGIN
		RAISERROR ('Tipo de transação invalida, Por favor use "e" para uma Entrada ou "s" para registrar uma Saida.', 16,1)
	END
END

EXEC sp_registro 'e', 1001, 1, 10;
EXEC sp_registro 's', 1002, 1, 5;
EXEC sp_registro 'x', 1003, 1, 5;

SELECT *
FROM Produto

SELECT *
FROM ENTRADA

SELECT *
FROM SAIDA


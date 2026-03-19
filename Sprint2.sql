create database sprint2;
use sprint2;

CREATE TABLE pessoa (
    idpessoa INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    cpf CHAR(11)
);

CREATE TABLE reserva (
    idReserva INT PRIMARY KEY AUTO_INCREMENT,
    dtReserva DATETIME,
    dtRetirada DATETIME,
    dtDevolucao DATETIME,
    fkPessoa INT,
    FOREIGN KEY (fkPessoa) REFERENCES pessoa(idpessoa)
);

INSERT INTO pessoa (nome, cpf) VALUES
('Matheus Jacob Duarte', '11111111111'),
('Vivian Banco', '22222222222'),
('Clara Dados', '33333333333'),
('Jacob Matheus', '44444444444'),
('Raphael Canudo', '55555555555');

INSERT INTO reserva (dtReserva, dtRetirada, dtDevolucao, fkPessoa) VALUES
('2026-03-10 10:00:00', '2026-03-11 09:00:00', '2026-03-15 18:00:00', 1),
('2026-03-11 11:00:00', '2026-03-12 08:30:00', '2026-03-16 17:00:00', 2),
('2026-03-12 12:00:00', '2026-03-13 09:15:00', '2026-03-17 19:00:00', 3),
('2026-03-13 13:00:00', '2026-03-14 10:00:00', NULL, 4),
('2026-03-14 14:00:00', '2026-03-15 11:00:00', '2026-03-20 18:00:00', 5);

SELECT * FROM pessoa;
SELECT * FROM reserva;

SELECT 
nome AS Nome,
cpf AS CPF,
dtReserva AS DataReserva,
dtRetirada AS DataRetirada,
dtDevolucao AS DataDevolucao 
FROM pessoa JOIN reserva ON idpessoa = fkPessoa;

SELECT
nome,
dtReserva,
dtDevolucao,
CASE
    WHEN dtDevolucao IS NULL THEN 'Nao devolvido'
    ELSE 'Devolvido'
END AS Status
FROM pessoa
JOIN reserva
ON idpessoa = fkPessoa;

SELECT
nome,
dtReserva,
IFNULL(dtDevolucao, 'Sem devolucao') AS Devolucao
FROM pessoa
JOIN reserva
ON idpessoa = fkPessoa;

CREATE TABLE Pessoa1 (
    idPessoa1 INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    dtNascimento DATE
);

CREATE TABLE Pessoa2 (
    idPessoa2 INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    dtNascimento DATE,
    fkPessoa1 INT,
    FOREIGN KEY (fkPessoa1) REFERENCES Pessoa1(idPessoa1)
);

INSERT INTO Pessoa1 (nome, dtNascimento) VALUES
('Matheus Jacob', '2008-02-17'),
('Vivian Banco', '1999-03-22'),
('Clara Dados', '2003-07-15'),
('Jacob Matheus', '2017-02-28'),
('Raphael Canudo', '1950-01-05');

INSERT INTO Pessoa2 (nome, dtNascimento, fkPessoa1) VALUES
('Matheus', '2008-02-17', 1),
('Vitor', '2007-06-20', 2),
('Lucas', '2007-09-15', 3),
('Nicole', '2008-12-01', 4),
('Pedro', '2006-02-18', 5);

SELECT * FROM Pessoa1;
SELECT * FROM Pessoa2;

SELECT
nome AS Nome,
dtNascimento AS Nascimento FROM Pessoa1;

SELECT
nome,
CASE
    WHEN dtNascimento < '2012-01-01' THEN 'Mais velho'
    ELSE 'Mais novo'
END AS Categoria FROM Pessoa2;

SELECT
nome,
IFNULL(fkPessoa1, 'Sem relacao') AS Relacao FROM Pessoa2;

CREATE TABLE Candidato (
    idCandidato INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    categoria CHAR(1)
);

CREATE TABLE Habilitacao (
    idHabilitacao INT PRIMARY KEY AUTO_INCREMENT,
    validade INT,
    fkCandidato INT UNIQUE,
    FOREIGN KEY (fkCandidato) REFERENCES Candidato(idCandidato)
);

INSERT INTO Candidato (nome, categoria) VALUES
('Matheus Jacob', 'A'),
('Vivian Banco', 'B'),
('Clara Dados', 'A'),
('Raphael Canudo', 'B'),
('Jacob Matheus', 'A');

INSERT INTO Habilitacao (validade, fkCandidato) VALUES
(1,1),
(1,2),
(1,3),
(1,4),
(1,5);

SELECT * FROM Candidato;
SELECT * FROM Habilitacao;

SELECT
nome AS Nome,
categoria AS Categoria,
validade AS Validade_Anos
FROM Candidato
JOIN Habilitacao ON idCandidato = fkCandidato;

SELECT
nome,
CASE
    WHEN categoria = 'A' THEN 'Moto'
    WHEN categoria = 'B' THEN 'Carro'
END AS Tipo FROM Candidato;

SELECT
nome,
IFNULL(categoria, 'Sem categoria') AS Categoria FROM Candidato;

CREATE TABLE Farmacia (
	idFarmacia INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(50)
);

CREATE TABLE Endereco (
	idEndereco INT PRIMARY KEY AUTO_INCREMENT,
	rua VARCHAR(50),
	cidade VARCHAR(50),
	fkFarmacia INT UNIQUE,
	FOREIGN KEY (fkFarmacia) REFERENCES Farmacia(idFarmacia)
);

CREATE TABLE Farmaceutico (
	idFarmaceutico INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(50),
	categoria CHAR(1),
	fkFarmacia INT,
	FOREIGN KEY (fkFarmacia) REFERENCES Farmacia(idFarmacia)
);


INSERT INTO Farmacia (nome) VALUES
('Drogasil'),
('Raia Drogasil'),
('Drogal'),
('Extrafarma'),
('Pague Menos');


INSERT INTO Endereco (rua, cidade, fkFarmacia) VALUES
('Rua A', 'Sao Paulo', 1),
('Rua B', 'Campinas', 2),
('Rua C', 'Santos', 3),
('Rua D', 'Osasco', 4),
('Rua E', 'Guarulhos', 5);


INSERT INTO Farmaceutico (nome, categoria, fkFarmacia) VALUES
('Matheus Jacob', 'A', 1),
('Vivian Banco', 'B', 2),
('Clara Dados', 'A', 3),
('Raphael Canudo', 'B', 4),
('Jacob Matheus', 'A', 5);


SELECT * FROM Farmacia;
SELECT * FROM Endereco;
SELECT * FROM Farmaceutico;

SELECT nome, rua, cidade
FROM Farmacia
JOIN Endereco
ON idFarmacia = fkFarmacia;

SELECT nome AS NomeFarmaceutico, categoria AS Categoria
FROM Farmaceutico;

SELECT nome,
CASE
WHEN categoria = 'A' THEN 'Responsavel'
WHEN categoria = 'B' THEN 'Assistente'
END AS Cargo FROM Farmaceutico;


SELECT nome,
IFNULL(categoria, 'Sem categoria') AS Categoria FROM Farmaceutico;
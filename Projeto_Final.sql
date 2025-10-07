CREATE DATABASE clinica_veterinaria;
USE clinica_veterinaria;

CREATE TABLE Dono (
    id_dono INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    morada VARCHAR(200)
);

CREATE TABLE Animal (
    id_animal INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    raca VARCHAR(50),
    data_nascimento DATE,
    sexo CHAR(1) CHECK (sexo IN ('M','F')),
    id_dono INT NOT NULL,
    FOREIGN KEY (id_dono) REFERENCES Dono(id_dono)
);

CREATE TABLE Veterinario (
    id_vet INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Consulta (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    data_consulta DATE NOT NULL,
    motivo VARCHAR(200),
    id_animal INT NOT NULL,
    id_vet INT NOT NULL,
    FOREIGN KEY (id_animal) REFERENCES Animal(id_animal),
    FOREIGN KEY (id_vet) REFERENCES Veterinario(id_vet)
);

CREATE TABLE Tratamento (
    id_trat INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(200) NOT NULL,
    duracao VARCHAR(50),
    custo DECIMAL(10,2) CHECK (custo >= 0),
    id_consulta INT NOT NULL,
    FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta)
);

INSERT INTO Dono (nome, telefone, email, morada) VALUES
('Tiago Policarpo', '912-456-234', 'tiago.policarpo@gmail.com', 'Torres Vedras'),
('Catia fernandes', '913-456-789', 'catia.fernandes@gmail.com', 'Torres Vedras'),
('Carlos Santos', '983-587-111', 'carlos.santos@gmail.com', 'Faro'),
('Ana Costa', '934-999-922', 'ana.costa@gmail.com', 'Coimbra'),
('Luis Rocha', '916-789-012', 'Luis.rocha@gmail.com', 'Braga');

INSERT INTO Animal (nome, especie, raca, data_nascimento, sexo, id_dono) VALUES
('Duque', 'Cão', 'Labrador', '2000-05-12', 'M', 1),
('Mimi', 'Égua', 'Lusitana', '2019-03-20', 'F', 2),
('Rex', 'Cavalo', 'Puro-Sangue', '2016-11-01', 'M', 3),
('Luna', 'Gato', 'Europeu', '2021-01-15', 'F', 4),
('Max', 'Cão', 'Bulldog', '2019-09-09', 'M', 5);

INSERT INTO Veterinario (nome, telefone, email) VALUES
('Dr. João Almeida', '912-333-444', 'joao.almeida@vetgmail.com'),
('Dra. Sofia Martins', '934-222-555', 'sofia.martins@vetgmail.com'),
('Dr. Pedro Lopes', '965-111-888', 'pedro.lopes@vetgmail.com'),
('Dra. Carla Neves', '933-777-999', 'carla.neves@vetgmail.com'),
('Dr. Rui Ferreira', '922-555-444', 'rui.ferreira@vetgmail.com');

INSERT INTO Consulta (data_consulta, motivo, id_animal, id_vet) VALUES
('2023-01-11', 'Vacinação', 1, 1),
('2023-05-19', 'Consulta de rotina', 2, 2),
('2023-07-05', 'Doença respiratória', 3, 3),
('2023-02-25', 'Problema digestivo', 4, 4),
('2023-09-17', 'Vacinação', 5, 5);

INSERT INTO Tratamento (descricao, duracao, custo, id_consulta) VALUES
('Vacina antirrábica', '1 dia', 40.00, 1),
('Exame geral', '30 minutos', 25.00, 2),
('Antibióticos', '7 dias', 70.00, 3),
('Tratamento digestivo', '5 dias', 60.00, 4),
('Vacina polivalente', '1 dia', 45.00, 5);

SELECT * FROM Animal;

SELECT * FROM Dono WHERE morada = 'Torres Vedras';


SELECT a.nome AS Animal, d.nome AS Dono
FROM Animal a
JOIN Dono d ON a.id_dono = d.id_dono;

SELECT COUNT(*) AS Total_Animais FROM Animal;

SELECT AVG(YEAR(CURDATE()) - YEAR(data_nascimento)) AS Idade_Media FROM Animal;

SELECT SUM(custo) AS Total_Tratamentos FROM Tratamento;


UPDATE Dono
SET morada = 'Lisboa'
WHERE id_dono = 3;


UPDATE Animal
SET data_nascimento = DATE_SUB(data_nascimento, INTERVAL 1 YEAR)
WHERE id_animal = 2;

DELETE FROM Tratamento WHERE id_trat = 5;
DELETE FROM Consulta WHERE id_consulta = 5;
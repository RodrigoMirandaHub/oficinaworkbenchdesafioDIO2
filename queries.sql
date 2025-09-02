DELETE FROM Os_Peca;
DELETE FROM Os_Serviços;
DELETE FROM Ordem_servico;
DELETE FROM Peca;
DELETE FROM Servicos;
DELETE FROM Equipe;
DELETE FROM Mecanicos;
DELETE FROM Veiculo;
DELETE FROM Clientes;
INSERT INTO Clientes (idCliente, nome, endereco, telefone) VALUES
(1, 'João Silva', 'Rua das Laranjeiras, 123', '6199991001'),
(2, 'Maria Oliveira', 'Av. Central, 456', '6199991002'),
(3, 'Carlos Souza', 'Rua do Sol, 789', '6199991003'),
(4, 'Ana Costa', 'Travessa Azul, 321', '6199991004'),
(5, 'Pedro Lima', 'Rua Verde, 654', '6199991005');

INSERT INTO Veiculo (modelo, placa, ano, idCliente) VALUES
('Civic', 'ABC1234', '2020', 1),
('Gol', 'XYZ5678', '2018', 2),
('Corolla', 'DEF9012', '2021', 3),
('Fiesta', 'GHI3456', '2017', 4),
('Onix', 'JKL7890', '2022', 5);

INSERT INTO Mecanicos (nome, especializacao, endereco, codigo) VALUES
('Carlos Mendes', 'Suspensão', 'Rua Técnica, 100', 'M001'),
('Fernanda Rocha', 'Motor', 'Av. Mecânica, 200', 'M002');

INSERT INTO Equipe (nome, idMecanico) VALUES
('Equipe Alfa', 1),
('Equipe Beta', 2);

INSERT INTO Servicos (idServico, valor, descricao) VALUES
(1, '150.00', 'Troca de óleo'),
(2, '300.00', 'Alinhamento e balanceamento');

INSERT INTO Peca (idPeca, descricao, valor) VALUES
(1, 'Filtro de óleo', '50.00'),
(2, 'Pastilha de freio', '120.00');

INSERT INTO Ordem_servico (data_conclusao, valor, data_emissao, idEquipe, status, idVeiculo) VALUES
('2025-09-01', 200.00, '2025-08-30', 1, 'Concluído', 1),
('2025-09-02', 420.00, '2025-08-31', 2, 'Em andamento', 2);

INSERT INTO Os_Servicos (idOrdem_servico, idServico, quantidade, valor_unitario, subtotal) VALUES
(1, 1, '1', '150.00', '150.00'),
(2, 2, '1', '300.00', '300.00');

INSERT INTO Os_Peca (idOrdem_servico, idPeca, quantidade, valor_unitario, subtotal) VALUES
(1, 1, '1', '50.00', '50.00'),
(2, 2, '1', '120.00', '120.00');

-- Quais os clientes cadastrados ?
SELECT nome, endereco, telefone FROM Clientes;

-- Quem sao os clientes e quais sao seus veiculos?
SELECT Veiculo.modelo, Veiculo.placa, Clientes.nome AS cliente
FROM Veiculo
JOIN Clientes ON Veiculo.idCliente = Clientes.idCliente;

-- Ordem de serviços com status "em andamento" 
SELECT idOrdem_servico, status, data_emissao
FROM Ordem_servico
WHERE status = 'Em andamento';

-- Peças com valor acima de 100 reais 
SELECT descricao, valor
FROM Peca
WHERE CAST(valor AS DECIMAL(10,2)) > 100;

-- Valor de cada ordem de serviço 
SELECT 
  os.idOrdem_servico,
  SUM(CAST(os.subtotal AS DECIMAL(10,2))) + 
  COALESCE(SUM(CAST(op.subtotal AS DECIMAL(10,2))), 0) AS valor_total
FROM Os_Servicos os
LEFT JOIN Os_Peca op ON os.idOrdem_servico = op.idOrdem_servico
GROUP BY os.idOrdem_servico;

-- Clientes com mais de um veiculo 

SELECT Clientes.nome, COUNT(Veiculo.idVeiculo) AS total_veiculos
FROM Clientes
JOIN Veiculo ON Clientes.idCliente = Veiculo.idCliente
GROUP BY Clientes.nome
HAVING COUNT(Veiculo.idVeiculo) > 1;

-- Ordens de serviço com nome do cliente, veículo e equipe responsável

SELECT 
  Ordem_servico.idOrdem_servico,
  Clientes.nome AS cliente,
  Veiculo.modelo,
  Equipe.nome AS equipe,
  Ordem_servico.status
FROM Ordem_servico
JOIN Veiculo ON Ordem_servico.idVeiculo = Veiculo.idVeiculo
JOIN Clientes ON Veiculo.idCliente = Clientes.idCliente
JOIN Equipe ON Ordem_servico.idEquipe = Equipe.idEquipe;
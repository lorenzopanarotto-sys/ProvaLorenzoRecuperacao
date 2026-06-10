create database Empresa;
use Empresa;
create table Colaboradores (
    id_colaborador int primary key auto_increment,
    nome_colaborador varchar(100),
    cpf varchar(100) ,
    email varchar(100),
    cargo varchar(100),
    data_adimisao date
);
create table Departamento (
    identificador int primary key auto_increment,
    nome_depart varchar(100),
    localizacao varchar(100)
);
create table Equipamentos (
    id_equipamento int primary key auto_increment,
    equipamento varchar(100),
    patrimonio int,
    descricao varchar(1000),
    fabricante varchar(100),
    modelo varchar(100),
    data_aquisicao date,
    status_equipamento varchar(100),
    categoria varchar(100)
);
create table Fornecedor (
    id_fornecedor int primary key auto_increment,
    razao_social varchar(100),
    cnpj varchar(100),
    telefone varchar(11),
    cidade varchar(100)
);
create table Suporte_Tecnico (
    numero_chamado int primary key auto_increment,
    data_abertura date,
    problema varchar(100),
    prioridade varchar(100),
    status_emergencia varchar(100),
    data_encerramento date
);

create table Manutencao (
    codigo_manutencao int primary key auto_increment,
    data_manutencao date,
    descricao_servico varchar(100),
    tempo_gasto varchar(100),
    custo_manutencao varchar(100)
);

insert into Colaboradores (nome_colaborador, cpf, email, cargo, data_adimisao)values
('Valentim', '123456789', 'valentim@email', 'Diretor', '2025-04-30'),
('Roberto', '234567891', 'roberto@email', 'Cordenador', '2025-03-07'),
('Lucas', '345678912', 'lucas@email','Tecnico','2025-09-12');
-- id_exemplo primary key auto_increment
insert into Departamento (nome_depart, localizacao)values
('Produção', 'R. General Jokyz'),
('Engenharia', 'R. Presidente Ghost'),
('Qualidade', 'Av. Geladas'),
('Logística', 'Av. Bahnana'),
('Tecnologia e Informação', 'Av. do Chá' );

insert into Fornecedor (razao_social, cnpj, telefone, cidade)values
('Renata Tecnologias', '987654321', '11111111111', 'Florianópilis'),
('Du Computadores', '876543219', '22222222222', 'Curitiba'),
('Demas', '765432198', '33333333333', 'Chapecó');




insert into Equipamentos (equipamento, patrimonio, descricao, fabricante, modelo, data_aquisicao, status_equipamento, categoria)values
('Computador', 5000, 'Computador DELL potente', 'Du Computadores', 'PRO 3', '2026-02-03', 'Novo', 'Computação'),
('Notebook', 4500, 'Notebook HP para escritório', 'Renata Tecnologias', 'SUPERLIGHT', '2025-12-06', 'Bom', 'Computação'),
('Switches', 1000, 'Switches Aderencia', 'Demas', 'Vermelho', '2026-01-30', 'Novo', 'Mobilidade'),
('Impressora', 2000, 'Impressora colorida', 'Renata Tecnologias', 'HP master', '2024-08-25', 'Bom', 'Impressão');

insert into Suporte_Tecnico (data_abertura, problema, prioridade, status_emergencia, data_encerramento)values
('2026-06-09', 'PC não liga', 'Urgente', 'Novo', '2026-06-09'),
('2024-08-24', 'Impressora não imprime cores', 'Necessário', 'Antigo', '2024-08-25');

insert into Manutencao (data_manutencao, descricao_servico, tempo_gasto, custo_manutencao)values
('2026-06-09', 'Trocou a placa de mãe', '3h', 'R$100');

--1 Liste todos os departamentos cadastrados na empresa.
select * from Departamento;
--2 Liste o nome, cargo e e-mail corporativo de todos os colaboradores.
select nome_colaborador, cargo, email from Colaboradores;
--3 Exiba o patrimônio, descrição e fabricante de todos os equipamentos cadastrados.
select patrimonio, descricao, fabricante from Equipamentos;
--4 Exiba apenas a descrição e o status dos equipamentos.
select descricao, status_equipamento from Equipamentos;
--5 Liste os colaboradores admitidos após uma determinada data informada pelo professor.
select * from Colaboradores where data_adimisao > 2025-04-01;
--6 Exiba todos os equipamentos cuja data de aquisição seja posterior a uma data informada pelo professor.
select * from Equipamentos where data_aquisicao > 2026-01-01;
--7 Liste todos os fornecedores localizados em uma cidade específica.
select * from Fornecedor where cidade = 'Chapecó';
--8 Exiba os equipamentos pertencentes a uma categoria informada pelo professor.
select * from Equipamentos where categoria = 'Computação';
--9 Liste os colaboradores que ocupam um cargo informado pelo professor.
select * from Colaboradores where cargo = 'Diretor';
--10 Exiba os fornecedores que possuem telefone cadastrado.
select * from Fornecedor where telefone > 0;
--11 Liste os equipamentos cuja descrição contenha uma palavra ou trecho informado pelo professor.
select * from Equipamentos where descricao like '%HP%';
--12 Exiba os chamados com status "Fechado".
select * from Suporte_Tecnico where status_emergencia = 'Antigo';
--13 Liste os chamados com prioridade "Alta".
select * from Suporte_Tecnico where prioridade = 'Urgente';
--14 Exiba todos os equipamentos ordenados pela descrição em ordem alfabética.
select * from Equipamentos order by alfabetic  ;
--15 Liste os equipamentos ordenados pela data de aquisição da mais recente para a mais antiga.
select * from Equipamentos order by desc;
--16 Exiba a quantidade total de colaboradores cadastrados na empresa.
select * from Colaboradores Count(nome_colaborador);
--17 Apresente a quantidade total de equipamentos cadastrados.
select * from Equipamentos Count(equipamento);
--18 Exiba a data mais antiga de admissão entre todos os colaboradores.
select * from Colaboradores where min(data_adimisao);
--19 Apresente a quantidade de equipamentos cadastrados em cada categoria.
select * from Equipamentos count(categoria) where = 'Computação';
--20 Exiba a quantidade de equipamentos cadastrados por fornecedor.

--21 Liste o nome dos colaboradores e o nome dos departamentos aos quais pertencem.

--22 Exiba a descrição dos equipamentos juntamente com o nome de suas respectivas categorias.
select descricao, categoria from Equipamentos;
--23 Liste a descrição do equipamento, a razão social do fornecedor e o status do equipamento.
select Equipamentos.fabricante, Fornecedor,razao_social join
from status equipamento
razao_social.Fornecedor = fabricante.Equipamentos;
--24 Exiba o(s) equipamento(s) com a data de aquisição mais recente cadastrada no sistema.
select * from Equipamentos where min(data_aquisicao);
--25 Liste os colaboradores cuja data de admissão seja superior à data média de admissão dos colaboradores cadastrados.


-- Sobre coisas que eu aprendi mas não lembrei aqui é a questão de juntar tabelas, que eu lembro que começa fazendo "tabela.coluna, tabela2,coluna" usa um join, aí tem outro comando e no final escreve mais uma vez a tabela e coluna que vão se conectar (ser a mesma) só que agora com um sinal de =
-- Além disso lembro que count usa  para ir somando itens de uma tabela, min para receber o valor mínimo e max para o máximo. 
-- Para organizar eu lembro que usa se eu não me engano o "order by" e a forma que você quer organizar. Se eu não me engano desc, é para decrescente e crescente eu não lembro.
-- Algumas questões estão com o código errado, mas deixei a resposta do jeito mais parecido que eu lembrava.

/*
select * from Departamento;
select * from Professor;

drop table Cursa;
drop table Aluno_PosGraduacao;
drop table Aluno_Graduacao;
drop table Telefones_Aluno;
drop table Aluno;
drop table Pre_Requisito;
drop table Disciplina;
drop table Professor;
drop table Departamento;

update Professor set nome='Adriam Almeida' where NumCadastro = 1;
delete from Professor where NumCadastro = 1;

select p.nome, d.nome from Professor p
join Departamento d on (p.codDepto = d.codigo);
*/

create table Departamento(
	codigo serial primary key not null,
	nome varchar (50) not null
);

create table Professor(
	NumCadastro serial primary key not null,
	nome varchar (50) not null,
	fk_CodDepto integer not null,
	Foreign key (fk_CodDepto)references Departamento (codigo)
);

create table Disciplina(
	codigo serial primary key not null,
	nome varchar (50) not null,
	ementa varchar(100) not null,
	numCreditos integer,
	fk_CodDepto integer not null,
	fk_CodProfessor integer not null,
	Foreign key (fk_CodDepto) references Departamento (codigo),
	Foreign key (fk_CodProfessor) references Professor (NumCadastro)
);

create table Pre_Requisito(
	fk_Cod_Disciplina integer not null,
	Cod_PreRequisito serial primary key not null,
	Foreign key (fk_Cod_Disciplina) references Disciplina (codigo)
);

create table Aluno(
	codigo serial primary key not null,
	nome varchar (50) not null,
	endereco varchar (200) not null
);

create table Telefones_Aluno(
	codigo serial primary key not null,
	numero varchar (100) not null,
	fk_CodAluno integer not null,
	Foreign key (fk_CodAluno) references Aluno(codigo)
);

create table Aluno_Graduacao(
	codigo serial primary key not null,
	ano_ingresso smallint not null
);

create table Aluno_PosGraduacao(
	codigo serial primary key not null,
	formacao varchar(100) not null,
	fk_CodProfessor integer not null,
	Foreign key (fk_CodProfessor) references Professor (NumCadastro)
);

create table Cursa(
	media float not null,
	frequencia varchar(100) not null,
	fk_CodDisciplina integer not null,
	fk_CodAluno integer not null,
	Foreign key (fk_CodDisciplina) references Disciplina (codigo),
	Foreign key (fk_CodAluno) references Aluno (codigo)
);



insert into Departamento (nome)
values ('Computação');


insert into Professor (nome, fk_CodDepto)
values ('Alan dos Santos', 1);
insert into Professor (nome, fk_CodDepto)
values ('Paula de Souza', 1);
insert into Professor (nome, fk_CodDepto)
values ('Camila Ferreira', 1);
insert into Professor (nome, fk_CodDepto)
values ('Sérgio Lima', 1);


insert into Disciplina (nome, ementa, fk_CodDepto, fk_CodProfessor)
values ('Programação I', 'Variáveis, expressões, condicionais e laço de repetição', 1, 1);
insert into Disciplina (nome, ementa, fk_CodDepto, fk_CodProfessor)
values ('Programação II', 'Algoritmos de busca e ordenação', 1, 2);
insert into Disciplina (nome, ementa, fk_CodDepto, fk_CodProfessor)
values ('Introdução à Administração', 'Conceitos iniciais de ADM', 2, 3);


insert into Aluno (nome, endereco)
values ('João dos Santos', 'Rua da Lapa');
insert into Aluno (nome, endereco)
values ('Rosane Silva', 'Avenida JK, 1590');
insert into Aluno (nome, endereco)
values ('Aline Camargo', 'Rua 2, 20');


insert into Aluno_Graduacao values (1, 2021);
insert into Aluno_Graduacao values (2, 2019);

insert into Aluno_PosGraduacao
values (3, 'Ciência da Computação', 1);

-- Desafio: banco de dados de uma escola (curso SQLite online - conhecendo instruções SQL, Alura)
-- Estrutura das tabelas criadas por mim no SQLite Online.

CREATE TABLE Alunos (
	ID INT PRIMARY KEY,
  	Nome_do_Aluno VARCHAR (250),
  	Data_de_Nascimento DATE,
  	Genero VARCHAR (250),
  	Endereco VARCHAR (250),
  	Telefone_de_Contato VARCHAR (250),
 	E_mail VARCHAR (250)
);

CREATE TABLE Professores (
	ID INT PRIMARY KEY,
  	Nome_do_Professor VARCHAR (250),
  	Data_de_Nascimento DATE,
  	Genero VARCHAR (250),
  	Telefone_de_Contato VARCHAR (250),
 	E_mail VARCHAR (250)
);

CREATE TABLE Disciplinas (
	ID INT PRIMARY KEY,
  	Nome_da_Disciplina VARCHAR (250),
	Descricao VARCHAR (250),
  	Carga_Horaria INT,
  	ID_Professor INT,
  	CONSTRAINT FK_Disciplinas_Professores
        FOREIGN KEY (ID_Professor)
        REFERENCES Professores(ID)
);

CREATE TABLE Turmas (
	ID INT PRIMARY KEY,
  	Nome_da_Turma VARCHAR (250),
	Ano Letivo INT,
  	ID_Professor INT,
  	CONSTRAINT FK_Disciplinas_Professores
        FOREIGN KEY (ID_Professor)
        REFERENCES Professores(ID)
);

CREATE TABLE Turma_Disciplinas (
	ID_Turma INT,
  	ID_Disciplinas INT,
  	CONSTRAINT FK_ID_Turma
  		FOREIGN KEY (ID_Turma)
  		REFERENCES Turmas(id),
  	CONSTRAINT FK_ID_Disciplinas
  		FOREIGN KEY (ID_Disciplinas)
  		REFERENCES Disciplinas(id),
  	PRIMARY KEY (ID_Turma,ID_Disciplinas)
 );

CREATE TABLE Turma_Alunos (
	ID_Turma INT,
  	ID_Alunos INT,
  	CONSTRAINT FK_ID_Turma
  		FOREIGN KEY (ID_Turma)
  		REFERENCES Turmas(id),
  	CONSTRAINT FK_ID_Alunos
  		FOREIGN KEY (ID_Alunos)
  		REFERENCES Alunos(id),
  	PRIMARY KEY (ID_Turma,ID_Alunos)
 );

CREATE TABLE Notas (
	ID INT PRIMARY KEY,
	ID_Aluno INT,
  	ID_Disciplina,
  	Nota FLOAT,
  	Data_da_Avaliacao DATE,
  	CONSTRAINT FK_ID_Aluno
  		FOREIGN KEY (ID_Aluno)
  		REFERENCES Alunos(ID),
	CONSTRAINT FK_ID_Disciplina
  		FOREIGN KEY (id_disciplina)
  		REFERENCES Disciplinas(ID)
);

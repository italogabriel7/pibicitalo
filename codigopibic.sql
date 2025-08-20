CREATE TABLE tb01_usuario (
    email VARCHAR(100) PRIMARY KEY,
    senha VARCHAR(100) NOT NULL
);


CREATE TABLE tb02_conta_usuario (
    id_conta SERIAL PRIMARY KEY,
    email VARCHAR(100) NOT NULL,
    nome_completo VARCHAR(150),
    cargo VARCHAR(100),
    endereco VARCHAR(150),
    estado VARCHAR(50),
    cidade VARCHAR(100),
    cep VARCHAR(20),
    FOREIGN KEY (email) REFERENCES tb01_usuario(email)
);


CREATE TABLE tb03_professor (
    id_prof SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha VARCHAR(100) NOT NULL,
    usuario_email VARCHAR(100),
    FOREIGN KEY (usuario_email) REFERENCES tb01_usuario(email)
);


CREATE TABLE tb05_turma (
    id_turma SERIAL PRIMARY KEY,
    periodo VARCHAR(50),
    turno VARCHAR(50),
    curso VARCHAR(100),
    id_professor INT,
    FOREIGN KEY (id_professor) REFERENCES tb03_professor(id_prof)
);


CREATE TABLE tb04_casos (
    id_caso SERIAL PRIMARY KEY,
    area VARCHAR(100),
    data DATE,
    descricao TEXT,
    perguntas TEXT,
    parametros TEXT,
    id_turma INT,
    id_professor INT,
    FOREIGN KEY (id_turma) REFERENCES tb05_turma(id_turma),
    FOREIGN KEY (id_professor) REFERENCES tb03_professor(id_prof)
);

CREATE TABLE tb06_aluno (
    id_estudante SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    matricula INT UNIQUE,
    senha VARCHAR(100),
    id_turma INT,
    FOREIGN KEY (id_turma) REFERENCES tb05_turma(id_turma)
);


CREATE TABLE tb07_pergunta (
    id_pergunta SERIAL PRIMARY KEY,
    tipo INT,
    id_caso INT,
    FOREIGN KEY (id_caso) REFERENCES tb04_casos(id_caso)
);


CREATE TABLE tb08_resposta (
    id_resposta SERIAL PRIMARY KEY,
    id_pergunta INT,
    id_aluno INT,
    FOREIGN KEY (id_pergunta) REFERENCES tb07_pergunta(id_pergunta),
    FOREIGN KEY (id_aluno) REFERENCES tb06_aluno(id_estudante)
);

CREATE TABLE tb09_feedback (
    id_feedback SERIAL PRIMARY KEY,
    comentario TEXT,
    pontuacao DECIMAL(5,2),
    sugestao VARCHAR(250),
    id_resposta INT,
    FOREIGN KEY (id_resposta) REFERENCES tb08_resposta(id_resposta)
);


CREATE TABLE tb10_relatorio_desempenho (
    id_relatorio SERIAL PRIMARY KEY,
    id_aluno INT,
    data_geracao DATE,
    id_resposta INT,
    FOREIGN KEY (id_aluno) REFERENCES tb06_aluno(id_estudante)
);
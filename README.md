# ⛪ Gestão Congregacional

**Sistema Web para Gerenciamento de Informações de uma Congregação**

O Gestão Congregacional é uma aplicação web desenvolvida com o objetivo de facilitar e organizar a administração de uma congregação, centralizando informações sobre membros, alunos da Escola Bíblica Dominical (EBD), turmas e patrimônio em um único sistema.

O projeto foi desenvolvido como trabalho acadêmico, aplicando conceitos de desenvolvimento web com Java, programação orientada a objetos, arquitetura DAO, integração com banco de dados e operações CRUD.

---

## 📌 Sobre o Projeto

A administração de uma congregação envolve diversas informações que precisam ser organizadas e atualizadas constantemente.

Pensando nisso, o Gestão Congregacional foi desenvolvido para oferecer uma solução simples, intuitiva e eficiente, permitindo que os responsáveis tenham maior controle sobre os registros e as atividades da congregação.

O sistema possui autenticação de usuários, painel principal com indicadores e módulos específicos para o gerenciamento das informações.

## 🎯 Objetivos

- Centralizar as informações da congregação.
- Facilitar o cadastro e a consulta de membros.
- Organizar os alunos e as turmas da Escola Bíblica Dominical.
- Gerenciar os bens e patrimônios da congregação.
- Reduzir o uso de registros manuais.
- Tornar a administração mais prática e organizada.

---

## 🚀 Funcionalidades

### 🔐 Autenticação e acesso
- Tela de login para acesso ao sistema.
- Validação das credenciais do usuário.
- Controle de sessão utilizando `HttpSession`.
- Proteção das páginas internas contra acessos não autenticados.
- Encerramento da sessão (logout).

### 📊 Dashboard
- Painel inicial com visão geral do sistema.
- Exibição da quantidade total de membros cadastrados.
- Indicador de membros ativos.
- Acesso rápido aos módulos através do menu lateral.

### 👥 Gerenciamento de Membros
- Cadastro de novos membros.
- Listagem de membros cadastrados.
- Consulta de informações individuais.
- Edição de dados cadastrais.
- Exclusão de registros.
- Pesquisa de membros pelo nome.
- Controle da situação do membro.

**Informações cadastradas:**
- Nome completo;
- CPF e RG;
- Data de nascimento;
- Sexo;
- Telefone e e-mail;
- Endereço, número, bairro e cidade;
- Estado civil;
- Data de entrada na congregação;
- Situação do membro.

### 📚 Gerenciamento de Alunos (EBD)
- Cadastro de alunos da Escola Bíblica Dominical.
- Listagem dos alunos cadastrados.
- Visualização dos dados individuais.
- Edição de informações.
- Exclusão de alunos.
- Pesquisa por nome.
- Associação de alunos às turmas.
- Possibilidade de cadastrar alunos sem uma turma definida.
- Registro dos dados dos responsáveis.

**Informações cadastradas:**
- Nome completo;
- CPF;
- Data de nascimento;
- Telefone e e-mail;
- Endereço completo;
- Nome e telefone do responsável;
- Data de matrícula;
- Situação do aluno;
- Turma vinculada.

### 🏫 Gerenciamento de Turmas
- Cadastro de turmas da Escola Bíblica Dominical.
- Listagem das turmas existentes.
- Consulta de informações das turmas.
- Associação de professores às turmas.
- Definição de faixa etária.
- Organização dos dias e horários das aulas.
- Definição de sala e capacidade de alunos.
- Controle de turmas ativas e inativas.

**Informações cadastradas:**
- Nome da turma;
- Descrição;
- Faixa etária;
- Professor responsável;
- Dia da aula;
- Horário de início e término;
- Sala;
- Capacidade;
- Data de início;
- Situação da turma.

### 🏛️ Gerenciamento de Patrimônio
- Cadastro dos bens da congregação.
- Listagem dos patrimônios registrados.
- Consulta de informações dos bens.
- Edição de registros.
- Exclusão de patrimônios.
- Organização por categoria.
- Controle da quantidade e dos valores.
- Registro do estado de conservação e localização.

**Informações cadastradas:**
- Nome do patrimônio;
- Categoria;
- Descrição;
- Marca e modelo;
- Número de série;
- Quantidade;
- Valor unitário;
- Data de aquisição;
- Fornecedor;
- Estado de conservação;
- Localização;
- Observações.

---

## 🛠️ Tecnologias Utilizadas

O projeto foi desenvolvido utilizando as seguintes tecnologias:

| Tecnologia | Utilização |
|---|---|
| Java | Linguagem principal e regras de negócio |
| JSP | Desenvolvimento das páginas dinâmicas |
| JDBC | Comunicação com o banco de dados |
| MySQL | Armazenamento das informações |
| Apache Tomcat | Servidor de aplicação web |
| HTML5 | Estrutura das páginas |
| CSS3 | Estilização e personalização |
| Bootstrap 5.3.3 | Layout responsivo e componentes visuais |
| Bootstrap Icons 1.11.3 | Ícones da interface |
| JavaScript | Interações e funcionalidades da interface |
| XAMPP | Gerenciamento do ambiente MySQL |
| NetBeans | Ambiente de desenvolvimento integrado (IDE) |
| Git e GitHub | Controle de versão e hospedagem do código |

---

## 🏗️ Arquitetura e Organização

O sistema utiliza uma organização baseada no padrão MVC (Model-View-Controller), com separação entre as responsabilidades da aplicação.

Também utiliza o padrão DAO (Data Access Object), responsável por centralizar as operações de acesso ao banco de dados.

**Principais camadas:**

- **Model:** representa as entidades do sistema e seus atributos.
- **DAO:** concentra as operações de inserção, consulta, atualização e exclusão de dados no banco.
- **View:** páginas JSP responsáveis pela apresentação das informações e interação com o usuário.
- **Connection:** classe responsável por estabelecer a conexão com o banco de dados.

### Organização do projeto

```text
GestaoCongregacional/
│
├── src/java/
│   ├── connection/
│   │   └── ConectaBanco.java
│   │
│   ├── DAO/
│   │   ├── UsuarioDAO.java
│   │   ├── MembroDAO.java
│   │   ├── AlunoDAO.java
│   │   ├── TurmaDAO.java
│   │   └── PatrimonioDAO.java
│   │
│   └── model/
│       ├── Usuario.java
│       ├── Membro.java
│       ├── Aluno.java
│       ├── Turma.java
│       └── Patrimonio.java
│
├── web/
│   ├── index.jsp
│   ├── dashboard.jsp
│   │
│   ├── membros/
│   ├── alunos/
│   ├── turmas/
│   ├── patrimonio/
│   ├── styles/
│   │
│   └── WEB-INF/
│       └── jspf/
│           └── menu.jspf
│
└── README.md
```

*Observação: estrutura simplificada para representar a organização principal do projeto.*

---

## 🗄️ Banco de Dados

O sistema utiliza o MySQL para armazenar e gerenciar os dados.

**Nome do banco de dados:**

`gestao_congregacional`

**Principais tabelas:**

| Tabela | Descrição |
|---|---|
| usuario | Armazena os dados de acesso ao sistema |
| membro | Armazena os registros dos membros |
| aluno | Armazena os registros dos alunos da EBD |
| turma | Armazena as informações das turmas |
| patrimonio | Armazena os bens e patrimônios da congregação |
| historico_matricula | Registra informações relacionadas ao histórico de matrículas |

As entidades possuem campos específicos para armazenar suas informações, mantendo os dados organizados e relacionados conforme as necessidades do sistema.

---

## ⚙️ Como executar o projeto

### 1. Pré-requisitos

Antes de executar o projeto, é necessário ter instalado:

- JDK (Java Development Kit);
- Apache NetBeans;
- Apache Tomcat;
- XAMPP;
- MySQL;
- Conector JDBC do MySQL.

### 2. Configuração do banco de dados

1. Inicie o Apache e o MySQL pelo XAMPP.
2. Acesse o phpMyAdmin.
3. Crie um banco de dados chamado `gestao_congregacional`.
4. Importe o script SQL do projeto, caso esteja disponível no repositório.

### 3. Configuração da conexão

Configure a classe `ConectaBanco.java` com os dados de acesso ao MySQL.

Exemplo de configuração utilizada durante o desenvolvimento:

```java
String url = "jdbc:mysql://localhost:3307/gestao_congregacional";
String usuario = "root";
String senha = "";
```

**Importante:** ajuste a porta, o usuário e a senha conforme a configuração do seu ambiente.

### 4. Executando pelo NetBeans

1. Abra o Apache NetBeans.
2. Selecione **File > Open Project**.
3. Escolha a pasta do projeto Gestão Congregacional.
4. Configure o servidor Apache Tomcat.
5. Verifique a conexão com o banco de dados.
6. Execute o projeto utilizando a opção **Run Project**.

Após a inicialização do servidor, o sistema estará disponível no navegador através do endereço local configurado pelo Tomcat.

---

## 🎨 Interface do Sistema

A interface foi desenvolvida utilizando Bootstrap, CSS e Bootstrap Icons, buscando proporcionar uma experiência simples, organizada e intuitiva.

Entre os elementos visuais estão:

- Menu lateral reutilizável entre as páginas.
- Painel principal com indicadores.
- Tabelas para visualização dos registros.
- Formulários de cadastro e edição.
- Botões de ação com ícones.
- Modais de confirmação para exclusões.
- Mensagens de sucesso e retorno das operações.
- Layout organizado e adaptável a diferentes tamanhos de tela.

---

## 📖 Conceitos Aplicados

Durante o desenvolvimento, foram trabalhados conceitos importantes da programação e do desenvolvimento de sistemas:

- Programação Orientada a Objetos (POO).
- Arquitetura MVC.
- Padrão DAO.
- Operações CRUD (Create, Read, Update e Delete).
- Conexão com banco de dados utilizando JDBC.
- Consultas SQL e relacionamentos entre tabelas.
- Desenvolvimento de aplicações web com Java e JSP.
- Gerenciamento de sessões.
- Reutilização de componentes JSP.
- Validação e tratamento de dados.
- Controle de versão com Git e GitHub.

---

## 👩‍💻 Desenvolvedoras

Projeto desenvolvido por:

- **Chandilene**
- **Mellissa**

Trabalho acadêmico desenvolvido com o propósito de aplicar conhecimentos de programação Java, desenvolvimento web e gerenciamento de banco de dados na construção de uma solução prática para a administração congregacional.

---

## 📌 Considerações finais

O Gestão Congregacional representa a aplicação prática dos conhecimentos adquiridos durante a formação acadêmica, unindo diferentes tecnologias para desenvolver um sistema funcional e organizado.

Mais do que um projeto acadêmico, a proposta é demonstrar como a tecnologia pode contribuir para facilitar processos administrativos, melhorar a organização das informações e auxiliar no gerenciamento de uma congregação.

**Gestão Congregacional — Organização, praticidade e tecnologia a serviço da congregação.** ⛪

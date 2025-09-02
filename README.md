## 🛠️ Projeto: Sistema de Gestão de Oficina Mecânica

### 📌 Descrição

Este projeto tem como objetivo desenvolver um sistema de banco de dados relacional para gerenciar as operações de uma oficina mecânica. 
A estrutura foi modelada com base em um esquema conceitual (modelo ER) e implementada em MySQL utilizando o modelo lógico relacional. 
O sistema permite o controle de clientes, veículos, mecânicos, equipes, ordens de serviço, serviços prestados e peças utilizadas.

---

### 🧱 Estrutura do Banco de Dados

O banco foi modelado com as seguintes entidades:

- **Clientes**: dados pessoais e contato
- **Veículos**: modelo, placa, ano e vínculo com cliente
- **Mecânicos**: especialização e dados cadastrais
- **Equipe**: grupo de mecânicos responsáveis por ordens
- **Serviços**: descrição e valor de serviços oferecidos
- **Peças**: descrição e valor de peças utilizadas
- **Ordem_servico**: registro de serviços realizados em veículos
- **Os_Servicos**: associação entre ordens e serviços
- **Os_Peca**: associação entre ordens e peças

---

### 🧪 Testes com Dados Fictícios

O projeto inclui comandos `INSERT` para popular o banco com dados simulados, permitindo testes e validações das consultas.

---

### 🚀 Tecnologias Utilizadas

- MySQL 8+
- MySQL Workbench
- GitHub

---

### 👨‍💻 Autor

**Rodrigo Miranda**  

---

Se quiser, posso te ajudar a criar os arquivos `.sql` correspondentes ou montar a estrutura inicial do repositório. Seu projeto está pronto pra ser publicado com excelência! 👊

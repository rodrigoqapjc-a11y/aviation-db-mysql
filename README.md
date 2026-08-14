 Aviation Database

 Sobre o projeto

O Aviation Database é um projeto de banco de dados desenvolvido em MySQL, com o objetivo de modelar e organizar informações relacionadas à operação de uma companhia aérea.

O projeto contempla o gerenciamento de aeroportos, cidades, aeronaves, funcionários, pilotos, comissários, voos, passageiros, reservas, bilhetes, assentos, bagagens, manutenção e pagamentos**.

   Objetivo

Desenvolver uma estrutura de banco de dados relacional capaz de representar diferentes processos envolvidos em uma operação aérea, utilizando relacionamentos entre entidades e integridade referencial.

   Estrutura do banco

O banco de dados `aviation_db` possui as seguintes principais entidades:

* CIDADES — informações das cidades e países.
* AEROPORTOS — dados dos aeroportos e seus códigos IATA.
* AERONAVES — modelos, fabricantes, capacidade e registros das aeronaves.
* PASSAGEIROS — dados cadastrais dos passageiros.
* FUNCIONARIOS — informações dos funcionários e suas bases operacionais.
* COMPANHIAS_AEREAS — dados das companhias aéreas.
* MANUTENCAO — registros de manutenção das aeronaves.
* PILOTOS — informações de licenças e horas de voo.
* COMISSARIOS — registros dos comissários.
* VOOS — informações sobre origem, destino, aeronave, piloto e horários.
* ASSENTOS — controle dos assentos das aeronaves.
* RESERVAS — reservas realizadas pelos passageiros.
* BILHETES — emissão e controle dos bilhetes.
* BAGAGENS — controle das bagagens associadas aos bilhetes.
* PAGAMENTOS — registros financeiros das reservas.

    Relacionamentos

O projeto utiliza **chaves primárias e estrangeiras (PK/FK)** para estabelecer os relacionamentos entre as tabelas.

Entre os principais relacionamentos estão:

* Aeroportos → Cidades
* Manutenção → Aeronaves
* Pilotos → Funcionários
* Comissários → Funcionários
* Voos → Aeronaves
* Voos → Pilotos
* Voos → Aeroportos
* Reservas → Passageiros
* Reservas → Voos
* Bilhetes → Reservas
* Bilhetes → Assentos
* Bagagens → Bilhetes
* Pagamentos → Reservas

    Tecnologias utilizadas

* MySQL
* MySQL Workbench
* SQL
* Modelagem de Banco de Dados Relacional

   Arquivos

```text
Aviation/
├── script_aviation.sql
├── aviationeer.pdf
└── README.md
```

   Conhecimentos aplicados

Este projeto foi desenvolvido para praticar conceitos de:

* Modelagem de banco de dados
* Modelo relacional
* Criação de tabelas
* Chaves primárias
* Chaves estrangeiras
* Relacionamentos entre entidades
* Integridade referencial
* Tipos de dados SQL
* `CREATE SCHEMA`
* `CREATE TABLE`
* `INDEX`
* `CONSTRAINT`
* SQL com MySQL

   Autor

Rodrigo José Calheiros Alves

Projeto desenvolvido como parte dos estudos em  Análise e Desenvolvimento de Sistemas, com foco em Banco de Dados e SQL.

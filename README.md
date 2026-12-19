# Controle de Almoxarifado de Obra (SQL / MySQL)

Projeto prático de modelagem relacional e análise de dados em SQL inspirado na operação real de almoxarifado na construção civil.

## Objetivo do Projeto
Estruturar um banco de dados capaz de rastrear:
- Empréstimo e devolução de ferramentas e máquinas manuais por colaborador;
- Checklists diários de inspeção e manutenção preventiva;
- Recebimento e saldo de insumos (brita, areia e BGS) por entrega.

## Estrutura do Banco (Em desenvolvimento)
- `funcionarios`: cadastro de colaboradores e funções na obra.
- `ferramentas`: inventário de equipamentos, status e histórico de avarias.
- `requisicoes`: controle de retirada e devolução diária.
- `checklists`: registros diários de conferência operacional.
- `recebimento_materiais`: entrada de caminhões, volumes e fornecedores.

## Tecnologias Utilizadas
- MySQL / MySQL Workbench
- Modelagem Relacional (DER, Chaves Primárias e Estrangeiras)

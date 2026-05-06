# Desafio DIO - Implementando sua Primeira Stack com CloudFormation

Repositório destinado ao desafio de projeto da DIO para automação de infraestrutura na AWS.

## Tecnologias Utilizadas
- AWS CloudFormation (IaC)
- Amazon EC2
- YAML
- AWS CLI

## Estrutura de Pastas
- /templates: Arquivos YAML de provisionamento.
- /scripts: Comandos úteis para execução via terminal.
- /images: Prints de evidência da Stack rodando.

## Como executar
1. Valide o template:
   aws cloudformation validate-template --template-body file://templates/setup-ec2.yaml

2. Crie a stack:
   aws cloudformation create-stack --stack-name stack-dio-infra --template-body file://templates/setup-ec2.yaml

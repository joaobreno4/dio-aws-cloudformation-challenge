#!/bin/bash

STACK_NAME="stack-dio-infra"
# Removido o .. porque vamos rodar o script da raiz do projeto
TEMPLATE_FILE="templates/setup-ec2.yaml"
REGION="us-east-1"

echo "Iniciando validacao do template..."
aws cloudformation validate-template --template-body file://$TEMPLATE_FILE --region $REGION

if [ $? -eq 0 ]; then
    echo "Template valido! Criando a stack: $STACK_NAME"
    aws cloudformation create-stack \
        --stack-name $STACK_NAME \
        --template-body file://$TEMPLATE_FILE \
        --region $REGION
else
    echo "Erro na validacao do template. Verifique o arquivo YAML."
fi

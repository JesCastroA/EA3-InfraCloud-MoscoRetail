#!/bin/bash

# Creación del Target Group para MoscoRetail aplicando el algoritmo correspondiente
aws elbv2 create-target-group \
    --name tg-moscoretail-web \
    --protocol HTTP \
    --port 80 \
    --vpc-id vpc-0123456789abcdef0 \
    --target-type instance \
    --health-check-protocol HTTP \
    --health-check-path /

# Creación del Balanceador de Carga orientado a Internet
aws elbv2 create-load-balancer \
    --name alb-moscoretail \
    --subnets subnet-01234567subnetA subnet-89abcdefsubnetB \
    --security-groups sg-0123456789abcdef0 \
    --scheme internet-facing \
    --type application

# Enlace del Listener con el Target Group
aws elbv2 create-listener \
    --load-balancer-arn arn:aws:elasticloadbalancing:us-east-1:123456789012:loadbalancer/app/alb-moscoretail/50dc6c495c0c9188 \
    --protocol HTTP \
    --port 80 \
    --default-actions Type=forward,TargetGroupArn=arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/tg-moscoretail-web/73e2d6bc24d4a067

# Modificar el algoritmo del Target Group a Least Outstanding Requests
aws elbv2 modify-target-group-attributes \
  --target-group-arn arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/tg-moscoretail-web/73e2d6bc24d4a067 \
  --attributes Key=load_balancing.algorithm.type,Value=least_outstanding_requests
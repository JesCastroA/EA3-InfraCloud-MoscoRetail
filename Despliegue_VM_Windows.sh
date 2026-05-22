#!/bin/bash
# Despliegue de instancia Windows Server para MoscoRetail
# Se utiliza el parámetro de Security Group para asegurar la conectividad por RDP y HTTP.

aws ec2 run-instances \
    --image-id ami-0fedcba9876543210 \
    --count 1 \
    --instance-type t2.micro \
    --key-name ClaveMoscoRetail \
    --security-group-ids sg-0123456789abcdef0 \
    --subnet-id subnet-89abcdef \
    --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=MoscoRetail-App-Windows},{Key=Rol,Value=Backend}]'
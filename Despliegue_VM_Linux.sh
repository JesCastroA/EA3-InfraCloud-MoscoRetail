#!/bin/bash
# Despliegue de instancia Linux para MoscoRetail
# Se utiliza t2.micro o t3.micro para eficiencia de costos.

aws ec2 run-instances \
    --image-id ami-0abcdef1234567890 \
    --count 1 \
    --instance-type t2.micro \
    --key-name ClaveMoscoRetail \
    --security-group-ids sg-0123456789abcdef0 \
    --subnet-id subnet-01234567 \
    --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=MoscoRetail-Web-Linux},{Key=Rol,Value=Frontend}]' \
    --user-data file://config_linux.sh
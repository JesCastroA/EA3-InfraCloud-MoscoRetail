#!/bin/bash
# Script de automatización de respaldos y migración para MoscoRetail
# Variables iniciales (Reemplazar con los IDs reales de tus máquinas)
REGION_ORIGEN="us-east-1"
REGION_DESTINO="sa-east-1"
INSTANCIA_LINUX_ID="i-0abcdef1234567890"
INSTANCIA_WINDOWS_ID="i-0fedcba9876543210"
FECHA=$(date +%Y-%m-%d)

echo "Iniciando proceso automatizado de generación de imágenes..."

# 1. Crear imagen de la máquina Linux
echo "Creando AMI de la instancia Linux ($INSTANCIA_LINUX_ID)..."
AMI_LINUX_ID=$(aws ec2 create-image \
    --region $REGION_ORIGEN \
    --instance-id $INSTANCIA_LINUX_ID \
    --name "MoscoRetail-Linux-Backup-$FECHA" \
    --description "Respaldo automatizado Linux" \
    --no-reboot \
    --query 'ImageId' --output text)

# 2. Crear imagen de la máquina Windows
echo "Creando AMI de la instancia Windows ($INSTANCIA_WINDOWS_ID)..."
AMI_WINDOWS_ID=$(aws ec2 create-image \
    --region $REGION_ORIGEN \
    --instance-id $INSTANCIA_WINDOWS_ID \
    --name "MoscoRetail-Windows-Backup-$FECHA" \
    --description "Respaldo automatizado Windows" \
    --no-reboot \
    --query 'ImageId' --output text)

echo "Imágenes creadas en $REGION_ORIGEN: Linux ($AMI_LINUX_ID), Windows ($AMI_WINDOWS_ID)."
echo "Esperando a que las imágenes estén disponibles para la migración (esto puede tomar unos minutos)..."

aws ec2 wait image-available --region $REGION_ORIGEN --image-ids $AMI_LINUX_ID $AMI_WINDOWS_ID
echo "¡Las imágenes están listas!"

# 3. Migrar (copiar) imágenes a la segunda región
echo "Iniciando migración de imágenes hacia la región $REGION_DESTINO..."

aws ec2 copy-image \
    --source-region $REGION_ORIGEN \
    --source-image-id $AMI_LINUX_ID \
    --region $REGION_DESTINO \
    --name "MoscoRetail-Linux-Migrated-$FECHA" \
    --description "Copia de respaldo Linux en segunda región"

aws ec2 copy-image \
    --source-region $REGION_ORIGEN \
    --source-image-id $AMI_WINDOWS_ID \
    --region $REGION_DESTINO \
    --name "MoscoRetail-Windows-Migrated-$FECHA" \
    --description "Copia de respaldo Windows en segunda región"

echo "¡Migración iniciada exitosamente! El respaldo en la segunda región garantiza la continuidad del negocio."
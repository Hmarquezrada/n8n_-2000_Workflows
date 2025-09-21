#!/bin/bash

# Script de instalación automática para N8N Workflows
# Uso: ./install.sh

set -e

echo "🚀 Instalando N8N Workflows Documentation System..."
echo "=================================================="

# Verificar que Docker esté instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado. Por favor instala Docker primero."
    echo "💡 Visita: https://docs.docker.com/get-docker/"
    exit 1
fi

# Verificar que Docker esté corriendo
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker no está corriendo. Por favor inicia Docker primero."
    exit 1
fi

echo "✅ Docker verificado"

# Verificar si el contenedor ya existe
if docker ps -a --format "table {{.Names}}" | grep -q "n8n-workflows"; then
    echo "⚠️  El contenedor 'n8n-workflows' ya existe."
    read -p "¿Deseas eliminarlo y crear uno nuevo? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "🔄 Eliminando contenedor existente..."
        docker stop n8n-workflows 2>/dev/null || true
        docker rm n8n-workflows 2>/dev/null || true
    else
        echo "❌ Instalación cancelada."
        exit 1
    fi
fi

# Descargar imagen
echo "📥 Descargando imagen desde Docker Hub..."
docker pull mrmarquez93/n8n-workflows:latest

# Ejecutar contenedor
echo "🚀 Iniciando contenedor..."
docker run -d -p 8000:8000 --name n8n-workflows mrmarquez93/n8n-workflows:latest

# Esperar a que inicie
echo "⏳ Esperando a que la aplicación inicie..."
sleep 10

# Verificar funcionamiento
echo "🔍 Verificando funcionamiento..."
if curl -f http://localhost:8000/health > /dev/null 2>&1; then
    echo "✅ ¡Instalación exitosa!"
    echo ""
    echo "🌐 La aplicación está disponible en:"
    echo "   http://localhost:8000"
    echo ""
    echo "📊 Estadísticas:"
    echo "   http://localhost:8000/api/stats"
    echo ""
    echo "📚 Documentación:"
    echo "   http://localhost:8000/docs"
    echo ""
    echo "🛠️  Comandos útiles:"
    echo "   Ver logs: docker logs n8n-workflows"
    echo "   Detener:  docker stop n8n-workflows"
    echo "   Reiniciar: docker restart n8n-workflows"
else
    echo "❌ Error: La aplicación no responde correctamente."
    echo "🔍 Verificando logs..."
    docker logs n8n-workflows
    exit 1
fi

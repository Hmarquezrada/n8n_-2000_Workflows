# 🚀 N8N Workflows Documentation System

Sistema completo de documentación y búsqueda para workflows de N8N con más de 2000 ejemplos incluidos.

## ⚡ Instalación Rápida

```bash
docker pull mrmarquez93/n8n-workflows:latest && docker run -d -p 8000:8000 --name n8n-workflows mrmarquez93/n8n-workflows:latest
```

**¡Listo!** La aplicación estará disponible en http://localhost:8000

## ✨ Características

- **2056+ workflows** pre-indexados
- **365 integraciones únicas**
- **Búsqueda ultra rápida**
- **API REST completa**
- **Interfaz web moderna**
- **Inicio ultra rápido** (< 5 segundos)

## 🌐 Acceso

- **Aplicación Web**: http://localhost:8000
- **API REST**: http://localhost:8000/api/
- **Documentación**: http://localhost:8000/docs
- **Health Check**: http://localhost:8000/health

## 🔍 Ejemplos de Uso

```bash
# Buscar workflows de Slack
curl "http://localhost:8000/api/workflows?q=slack"

# Ver estadísticas
curl "http://localhost:8000/api/stats"
```

## 🛠️ Gestión

```bash
# Ver logs
docker logs n8n-workflows

# Detener
docker stop n8n-workflows

# Reiniciar
docker restart n8n-workflows
```

## 📊 Datos Incluidos

- **2056 workflows** pre-indexados
- **365 integraciones únicas**
- **29,522 nodos totales**
- **Búsqueda instantánea**

---

**Docker Hub**: https://hub.docker.com/r/mrmarquez93/n8n-workflows
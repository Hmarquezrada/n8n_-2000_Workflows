# 🚀 N8N Workflows: Documentation, Build, and Docker Deployment

Sistema completo de documentación y búsqueda avanzada para workflows de N8N con más de 2000 ejemplos incluidos.

## ✨ Características

- **2056+ workflows** de ejemplo pre-indexados
- **365 integraciones únicas** (Slack, Telegram, Google, etc.)
- **Búsqueda ultra rápida** con filtros avanzados
- **API REST completa** para integración
- **Interfaz web moderna** con visualización
- **Inicio ultra rápido** (< 5 segundos)
- **Sin configuración adicional** necesaria

## 🐳 Instalación con Docker

### Opción 1: Comando Único (Recomendado)

```bash
docker pull mrmarquez93/n8n-workflows:latest && docker run -d -p 8000:8000 --name n8n-workflows mrmarquez93/n8n-workflows:latest
```

### Opción 2: Comandos Separados

```bash
# Descargar imagen desde Docker Hub
docker pull mrmarquez93/n8n-workflows:latest

# Ejecutar contenedor
docker run -d -p 8000:8000 --name n8n-workflows mrmarquez93/n8n-workflows:latest
```

### Opción 3: Con Reinicio Automático

```bash
docker run -d -p 8000:8000 --name n8n-workflows --restart unless-stopped mrmarquez93/n8n-workflows:latest
```

## 🌐 Acceso a la Aplicación

Una vez ejecutado el comando, la aplicación estará disponible en:

- **Aplicación Web**: http://localhost:8000
- **API REST**: http://localhost:8000/api/
- **Documentación**: http://localhost:8000/docs
- **Health Check**: http://localhost:8000/health
- **Estadísticas**: http://localhost:8000/api/stats

## 📊 Datos Incluidos

- **Total**: 2056 workflows
- **Activos**: 215 workflows
- **Integraciones**: 365 únicas
- **Nodos totales**: 29,522
- **Triggers**: Manual, Webhook, Scheduled, Complex

## 🔍 Ejemplos de Uso

### Búsqueda de Workflows

```bash
# Buscar workflows de Slack
curl "http://localhost:8000/api/workflows?q=slack"

# Filtrar por complejidad
curl "http://localhost:8000/api/workflows?complexity=low"

# Buscar por trigger
curl "http://localhost:8000/api/workflows?trigger=Webhook"

# Combinar filtros
curl "http://localhost:8000/api/workflows?q=telegram&complexity=medium&trigger=Webhook"
```

### Estadísticas

```bash
# Ver estadísticas generales
curl "http://localhost:8000/api/stats"
```

## 🛠️ Gestión del Contenedor

### Comandos Básicos

```bash
# Ver logs
docker logs n8n-workflows

# Ver logs en tiempo real
docker logs -f n8n-workflows

# Verificar estado
docker ps | grep n8n-workflows

# Verificar puerto
docker port n8n-workflows

# Detener contenedor
docker stop n8n-workflows

# Reiniciar contenedor
docker restart n8n-workflows

# Eliminar contenedor
docker rm n8n-workflows
```

### Verificación de Funcionamiento

```bash
# Health check
curl http://localhost:8000/health

# Verificar estadísticas
curl http://localhost:8000/api/stats

# Verificar que el puerto está expuesto
docker port n8n-workflows
```

## 🔧 Configuraciones Adicionales

### Con Puerto Personalizado

```bash
docker run -d -p 3000:8000 --name n8n-workflows mrmarquez93/n8n-workflows:latest
# Accesible en: http://localhost:3000
```

### Con Límites de Recursos

```bash
docker run -d -p 8000:8000 --name n8n-workflows --memory="512m" --cpus="1.0" mrmarquez93/n8n-workflows:latest
```

### Con Variables de Entorno

```bash
docker run -d -p 8000:8000 --name n8n-workflows -e NODE_ENV=production mrmarquez93/n8n-workflows:latest
```

## 🚨 Solución de Problemas

### Puerto en Uso

```bash
# Cambiar puerto
docker run -d -p 8001:8000 --name n8n-workflows mrmarquez93/n8n-workflows:latest
```

### Contenedor No Inicia

```bash
# Ver logs de error
docker logs n8n-workflows

# Verificar que Docker esté corriendo
docker info
```

### No Se Puede Conectar

```bash
# Verificar firewall
sudo ufw allow 8000

# Verificar que el contenedor está corriendo
docker ps

# Verificar puerto
docker port n8n-workflows
```

### Limpiar Sistema

```bash
# Eliminar contenedor
docker rm n8n-workflows

# Eliminar imagen
docker rmi mrmarquez93/n8n-workflows:latest

# Limpieza completa
docker system prune -a
```

## 📋 Requisitos del Sistema

### Docker

- Docker Engine 20.10+
- Docker Compose 2.0+ (opcional)
- Al menos 1GB de RAM libre
- Puerto 8000 disponible

### Sistema Operativo

- Linux (Ubuntu, CentOS, Debian)
- macOS (Docker Desktop)
- Windows (Docker Desktop)

## 🎯 Casos de Uso

### Desarrolladores

- Encontrar workflows específicos rápidamente
- Explorar patrones de integración
- Documentar automatizaciones

### Equipos

- Compartir workflows entre miembros
- Crear catálogos de automatizaciones
- Estándares de desarrollo

### Análisis

- Entender patrones de uso
- Analizar complejidad de workflows
- Estadísticas de integraciones

## 🔗 Enlaces Útiles

- **Docker Hub**: https://hub.docker.com/r/mrmarquez93/n8n-workflows
- **N8N**: https://n8n.io/
- **Documentación API**: http://localhost:8000/docs (después de ejecutar)

## 📝 Notas Importantes

- La imagen incluye todos los workflows y se inicializa automáticamente
- El puerto 8000 se expone automáticamente
- No requiere configuración adicional
- Los datos persisten durante la ejecución del contenedor
- Compatible con Docker en cualquier plataforma

## 🚀 Inicio Rápido Completo

```bash
# 1. Descargar y ejecutar
docker pull mrmarquez93/n8n-workflows:latest && docker run -d -p 8000:8000 --name n8n-workflows mrmarquez93/n8n-workflows:latest

# 2. Esperar unos segundos para que inicie
sleep 10

# 3. Verificar funcionamiento
curl http://localhost:8000/health

# 4. Abrir navegador en: http://localhost:8000
```

## 📄 Licencia

MIT License - Libre para uso personal y comercial

---


**¿Necesitas ayuda?** La aplicación incluye documentación completa en http://localhost:8000/docs

# ⚡ Inicio Rápido - N8N Workflows

## 🚀 Instalación en 1 Comando

```bash
docker pull mrmarquez93/n8n-workflows:latest && docker run -d -p 8000:8000 --name n8n-workflows mrmarquez93/n8n-workflows:latest
```

## 🌐 Acceso Inmediato

- **Aplicación**: http://localhost:8000
- **API**: http://localhost:8000/api/
- **Docs**: http://localhost:8000/docs

## 🔍 Comandos Útiles

```bash
# Ver logs
docker logs n8n-workflows

# Verificar salud
curl http://localhost:8000/health

# Ver estadísticas
curl http://localhost:8000/api/stats

# Detener
docker stop n8n-workflows

# Reiniciar
docker restart n8n-workflows
```

## 📊 Datos Incluidos

- **2056 workflows** pre-indexados
- **365 integraciones únicas**
- **Búsqueda instantánea**

---

**¡Listo para usar!** 🎉

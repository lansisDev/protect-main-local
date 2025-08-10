# 🛡️ Protect Main - Protección Completa de Rama Principal

Script para configurar protección robusta de la rama `main`, bloqueando commits, pushes y **merges directos**.

## ✨ Características

- 🚫 **Bloquea commits directos** en rama main
- 🚫 **Bloquea push directo** a rama main  
- 🚫 **Bloquea merges directos** en rama main (NUEVO)
- 🔒 **Hooks automáticos** de Git (pre-commit, pre-push, pre-merge-commit)
- 🛠️ **Alias seguros** para operaciones Git
- 💡 **Mensajes informativos** con flujos alternativos
- ✅ **Fuerza uso de Pull Requests** para cambios en main

## 🚀 Instalación y Uso

### Instalación global
```bash
# Hacer ejecutable y crear enlace global
chmod +x protect-main.sh
sudo ln -sf $(pwd)/protect-main.sh /usr/local/bin/protect-main

# Usar desde cualquier repositorio
protect-main
```

### Uso directo
```bash
# Ejecutar desde el directorio del proyecto
./protect-main.sh
```

## 🔒 Protecciones Implementadas

### 1. 🚫 Hook Pre-commit
Bloquea commits directos en main:
```bash
$ git commit -m "cambio en main"
🚫 COMMIT BLOQUEADO: No puedes hacer commits directos en la rama 'main'
💡 Usa ramas de feature para tus cambios
🔄 Cambia a una rama de feature: git checkout -b feature/mi-cambio
🚀 O usa jira-pr: jira-pr LAN-123
```

### 2. 🚫 Hook Pre-push  
Bloquea push directo a main:
```bash
$ git push origin main
🚫 PUSH BLOQUEADO: No puedes hacer push directo a la rama 'main'
💡 Usa Pull Requests para cambios en main
```

### 3. 🚫 Hook Pre-merge-commit (NUEVO)
Bloquea merges directos en main:
```bash
$ git merge feature/mi-rama
🚫 MERGE BLOQUEADO: No puedes hacer merge directo en la rama 'main'
💡 Los merges a main deben hacerse vía Pull Request
🔄 Workflow correcto:
   1. Crear feature branch: git checkout -b feature/mi-cambio
   2. Hacer cambios y commits en la feature branch  
   3. Push de la feature branch: git push origin feature/mi-cambio
   4. Crear Pull Request en GitHub
```

## 🛠️ Alias Seguros Creados

### Comandos básicos seguros:
```bash
git safe-commit -m "mensaje"    # Commit seguro (no en main)
git safe-push                   # Push seguro (no desde main)
git safe-merge feature-branch   # Merge seguro (no en main)
git safe-pull                   # Pull seguro (restringido en main)
```

### Comandos de gestión:
```bash
git check-branch                # Ver rama actual
git new-feature mi-funcionalidad # Nueva rama desde main actualizado
git quick-branch mi-rama        # Nueva rama rápida
git update-main                 # Actualizar main de forma segura
```

## 💡 Flujos de Trabajo Recomendados  

### 🎯 Flujo manual completo:
```bash
# 1. Actualizar main de forma segura
git update-main

# 2. Crear nueva feature branch
git new-feature mi-nueva-funcionalidad

# 3. Hacer cambios y commits
git safe-commit -m "feat: implementar nueva funcionalidad"

# 4. Push de la feature branch
git safe-push

# 5. Crear Pull Request en GitHub web
```

### 🚀 Flujo automatizado con jira-pr:
```bash
# Automatiza todo el proceso desde un ticket de Jira
jira-pr LAN-123
```

## 🔧 Casos de Uso y Ejemplos

### ✅ Operaciones permitidas:
```bash
# En cualquier rama que NO sea main
git checkout feature/mi-rama
git commit -m "cambios"         # ✅ Permitido
git push                        # ✅ Permitido  
git merge otra-feature          # ✅ Permitido
git pull                        # ✅ Permitido
```

### ❌ Operaciones bloqueadas:
```bash
# En rama main
git checkout main
git commit -m "cambio"          # ❌ Bloqueado por pre-commit
git push                        # ❌ Bloqueado por pre-push
git merge feature/algo          # ❌ Bloqueado por pre-merge-commit
git pull origin main           # ❌ Restringido por safe-pull
```

## 🐛 Troubleshooting

### Problema: "Hook no se ejecuta"
```bash
# Verificar que los hooks existen y son ejecutables
ls -la .git/hooks/pre-*
chmod +x .git/hooks/pre-commit .git/hooks/pre-push .git/hooks/pre-merge-commit
```

### Problema: "Quiero deshabilitar temporalmente"
```bash
# Renombrar hooks temporalmente
mv .git/hooks/pre-commit .git/hooks/pre-commit.disabled
mv .git/hooks/pre-push .git/hooks/pre-push.disabled  
mv .git/hooks/pre-merge-commit .git/hooks/pre-merge-commit.disabled

# Rehabilitar después
mv .git/hooks/pre-commit.disabled .git/hooks/pre-commit
mv .git/hooks/pre-push.disabled .git/hooks/pre-push
mv .git/hooks/pre-merge-commit.disabled .git/hooks/pre-merge-commit
```

### Problema: "Necesito mergear urgentemente"
```bash
# Opción 1: Usar GitHub Web (RECOMENDADO)
# - Crear PR y mergear desde interfaz web

# Opción 2: Bypass temporal (SOLO EMERGENCIAS)
git merge --no-verify feature/mi-rama  # Omite hooks
```

## ⚠️ Consideraciones Importantes

### 🎯 **Objetivo Principal**
Forzar que **TODOS** los cambios a main pasen por Pull Request, garantizando:
- 👥 **Code Review obligatorio**
- 🧪 **CI/CD automático** 
- 📚 **Historial limpio** y trazable
- 🛡️ **Protección contra errores** humanos

### 🔄 **Actualización de Main**  
- ✅ **Correcto**: `git update-main` (solo fetch)
- ❌ **Incorrecto**: `git pull` en main (puede hacer merge)
- 💡 **Razón**: Main debe actualizarse solo via Pull Request

### 🚀 **Integración con Herramientas**
- Compatible con `jira-pr LAN-123`
- Funciona con cualquier flujo de CI/CD
- Respeta configuraciones de branch protection de GitHub

## 📈 Beneficios

### Para el equipo:
- 🛡️ **Rama main siempre estable**
- 👥 **Code review obligatorio**
- 📊 **Historial Git limpio**
- 🚫 **Previene accidentes**

### Para el proyecto:
- 🧪 **CI/CD siempre ejecuta**
- 📚 **Documentación automática** via PRs
- 🔍 **Trazabilidad completa** de cambios
- ⚡ **Despliegues más seguros**

## 🔗 Ver También

- [jira-pr](../create-pr-from-jira.sh) - Automatización completa de PR desde Jira
- [GitHub Branch Protection](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/defining-the-mergeability-of-pull-requests/about-protected-branches) - Protección a nivel servidor

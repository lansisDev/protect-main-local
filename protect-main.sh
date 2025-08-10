#!/bin/bash

# Script para configurar protección completa de rama main
echo "🛡️  Configurando protección completa para la rama main..."

# Configurar Git para bloquear push directo a main
git config branch.main.pushRemote ""
git config push.default current

# Crear hook pre-commit para bloquear commits en main
echo "📝 Creando hook pre-commit..."
cat > .git/hooks/pre-commit << 'EOF'
#!/bin/bash

# Hook pre-commit para bloquear commits directos en main
protected_branch='main'
current_branch=$(git symbolic-ref HEAD | sed -e 's,.*/\(.*\),\1,')

if [ $protected_branch = $current_branch ]; then
    echo "🚫 COMMIT BLOQUEADO: No puedes hacer commits directos en la rama 'main'"
    echo "💡 Usa ramas de feature para tus cambios"
    echo "🔄 Cambia a una rama de feature: git checkout -b feature/mi-cambio"
    echo "🚀 O usa jira-pr: jira-pr LAN-123"
    exit 1
fi

exit 0
EOF

# Hacer el hook ejecutable
chmod +x .git/hooks/pre-commit

# Actualizar hook pre-push existente
echo "⬆️  Actualizando hook pre-push..."
cat > .git/hooks/pre-push << 'EOF'
#!/bin/bash

# Hook pre-push para bloquear push directo a main
protected_branch='main'
current_branch=$(git symbolic-ref HEAD | sed -e 's,.*/\(.*\),\1,')

if [ $protected_branch = $current_branch ]; then
    echo "🚫 PUSH BLOQUEADO: No puedes hacer push directo a la rama 'main'"
    echo "💡 Usa Pull Requests para cambios en main"
    echo "🔄 Cambia a una rama de feature: git checkout -b feature/mi-cambio"
    echo "🚀 O usa jira-pr: jira-pr LAN-123"
    exit 1
fi

exit 0
EOF

# Hacer el hook ejecutable
chmod +x .git/hooks/pre-push

# Crear hook pre-merge-commit para bloquear merges en main
echo "🔀 Creando hook pre-merge-commit..."
cat > .git/hooks/pre-merge-commit << 'EOF'
#!/bin/bash

# Hook pre-merge-commit para bloquear merges directos en main
protected_branch='main'
current_branch=$(git symbolic-ref HEAD | sed -e 's,.*/\(.*\),\1,')

if [ $protected_branch = $current_branch ]; then
    echo "🚫 MERGE BLOQUEADO: No puedes hacer merge directo en la rama 'main'"
    echo "💡 Los merges a main deben hacerse vía Pull Request"
    echo "🔄 Workflow correcto:"
    echo "   1. Crear feature branch: git checkout -b feature/mi-cambio"
    echo "   2. Hacer cambios y commits en la feature branch"
    echo "   3. Push de la feature branch: git push origin feature/mi-cambio"
    echo "   4. Crear Pull Request en GitHub"
    echo "🚀 O usa jira-pr para automatizar: jira-pr LAN-123"
    exit 1
fi

exit 0
EOF

# Hacer el hook ejecutable
chmod +x .git/hooks/pre-merge-commit

# Crear hook pre-auto-gc para interceptar fast-forward merges
echo "⚡ Creando hook post-merge para detectar fast-forward merges..."
cat > .git/hooks/post-merge << 'EOF'
#!/bin/bash

# Hook post-merge para detectar y revertir fast-forward merges en main
protected_branch='main'
current_branch=$(git symbolic-ref HEAD | sed -e 's,.*/\(.*\),\1,')

if [ $protected_branch = $current_branch ]; then
    # Verificar si fue un fast-forward merge
    if [ "$1" = "1" ]; then
        echo "🚫 FAST-FORWARD MERGE DETECTADO Y REVERTIDO en rama 'main'"
        echo "💡 Los fast-forward merges a main también están bloqueados"
        echo "🔄 Workflow correcto:"
        echo "   1. Crear feature branch: git checkout -b feature/mi-cambio" 
        echo "   2. Hacer cambios y commits en la feature branch"
        echo "   3. Push de la feature branch: git push origin feature/mi-cambio"
        echo "   4. Crear Pull Request en GitHub"
        echo "🚀 O usa jira-pr para automatizar: jira-pr LAN-123"
        
        # Revertir el fast-forward merge
        git reset --hard HEAD~1
        exit 1
    fi
fi

exit 0
EOF

# Hacer el hook ejecutable
chmod +x .git/hooks/post-merge

# También vamos a crear un wrapper para el comando merge
echo "🔀 Creando protección adicional contra fast-forward..."
cat > .git/hooks/pre-merge << 'EOF'
#!/bin/bash

# Hook personalizado para bloquear todos los tipos de merge en main
protected_branch='main'
current_branch=$(git symbolic-ref HEAD | sed -e 's,.*/\(.*\),\1,')

if [ $protected_branch = $current_branch ]; then
    echo "🚫 MERGE BLOQUEADO: No puedes hacer ningún tipo de merge en la rama 'main'"
    echo "💡 Esto incluye fast-forward y non-fast-forward merges"
    echo "🔄 Workflow correcto:"
    echo "   1. Crear feature branch: git checkout -b feature/mi-cambio"
    echo "   2. Hacer cambios y commits en la feature branch"
    echo "   3. Push de la feature branch: git push origin feature/mi-cambio"
    echo "   4. Crear Pull Request en GitHub"
    echo "🚀 O usa jira-pr para automatizar: jira-pr LAN-123"
    exit 1
fi
EOF

# Hacer el hook ejecutable  
chmod +x .git/hooks/pre-merge

# Crear alias útiles mejorados
git config alias.safe-push '!f() { if [ "$(git branch --show-current)" = "main" ]; then echo "🚫 No puedes hacer push directo a main"; exit 1; else git push "$@"; fi; }; f'
git config alias.safe-commit '!f() { if [ "$(git branch --show-current)" = "main" ]; then echo "🚫 No puedes hacer commits directos en main"; exit 1; else git commit "$@"; fi; }; f'
git config alias.safe-merge '!f() { if [ "$(git branch --show-current)" = "main" ]; then echo "🚫 No puedes hacer ningún tipo de merge en main - usa Pull Requests"; exit 1; else git merge "$@"; fi; }; f'
git config alias.safe-pull '!f() { if [ "$(git branch --show-current)" = "main" ]; then echo "🚫 Pull en main restringido - usa git fetch + Pull Request"; exit 1; else git pull "$@"; fi; }; f'

# Configurar merge.ff para evitar fast-forward por defecto en main
git config branch.main.mergeoptions "--no-ff"

git config alias.check-branch '!git branch --show-current'
git config alias.new-feature '!f() { git checkout main && git fetch origin && git reset --hard origin/main && git checkout -b "feature/$1"; }; f'
git config alias.quick-branch '!f() { git checkout -b "$1"; }; f'
git config alias.update-main '!git fetch origin && git reset --hard origin/main && echo "✅ Main actualizado sin merge. Crea feature branch: git new-feature <nombre>"'

# Crear función para recordar al usuario usar safe-merge
git config alias.merge '!echo "⚠️  RECORDATORIO: Estás usando git merge directamente"; echo "💡 Para mayor seguridad usa: git safe-merge"; echo "🔄 Presiona Ctrl+C para cancelar o Enter para continuar"; read -r; git merge'

echo "✅ Protección configurada contra merges no autorizados:"
echo "   - ❌ Commits directos en main bloqueados (hook pre-commit)"
echo "   - ❌ Push directo a main bloqueado (hook pre-push)"
echo "   - ❌ Merge con commit bloqueado (hook pre-merge-commit)"
echo "   - ⚠️  Fast-forward merges: protegidos por hooks (limitaciones de Git)"
echo "   - 🔒 Configuración branch.main.mergeoptions = --no-ff"
echo "   - 🛠️  Alias seguros creados:"
echo "     • git safe-push      - Push seguro"
echo "     • git safe-commit    - Commit seguro" 
echo "     • git safe-merge     - Merge seguro (recomendado)"
echo "     • git safe-pull      - Pull seguro"
echo "     • git merge          - Con recordatorio de seguridad"
echo "     • git check-branch   - Ver rama actual"
echo "     • git new-feature <nombre> - Nueva rama desde main"
echo "     • git quick-branch <nombre> - Nueva rama rápida"
echo "     • git update-main    - Actualizar main sin merge"

echo ""
echo "💡 Flujo recomendado:"
echo "   1. git update-main"
echo "   2. git new-feature mi-funcionalidad"
echo "   3. # Hacer cambios"
echo "   4. git safe-commit -m 'feat: mi cambio'"
echo "   5. git safe-push"
echo "   6. # Crear PR en GitHub"
echo ""
echo "🚀 O usa jira-pr para automatizar:"
echo "   jira-pr LAN-123"
echo ""
echo "⚠️  IMPORTANTE: Protección contra merges directos"
echo "   - Non-fast-forward merges: ❌ Completamente bloqueados por hooks"
echo "   - Fast-forward merges: ⚠️  Limitaciones técnicas de Git (hooks no siempre activos)"
echo "   - 💡 RECOMENDACIÓN: Usa siempre git safe-merge en lugar de git merge"
echo "   - 🔒 Configuración --no-ff fuerza merge commits (activa hooks)"
echo "   - Para actualizar main: git update-main (fetch + reset, sin merge)"
echo "   - Para mergear cambios: crea PR en GitHub"

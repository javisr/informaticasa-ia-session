# Claude Code para Desarrolladores Laravel

Guía completa para usar Claude Code en proyectos Laravel, desde cero hasta workflows profesionales.

## Tabla de Contenidos

1. [Introducción](#1-introducción)
2. [Instalación y Configuración](#2-instalación-y-configuración)
3. [Primeros Pasos: Explorando Código](#3-primeros-pasos-explorando-código)
4. [Editando Código con Claude Code](#4-editando-código-con-claude-code)
5. [Ejecutando Comandos](#5-ejecutando-comandos)
6. [CLAUDE.md: El Cerebro del Proyecto](#6-claudemd-el-cerebro-del-proyecto)
7. [Laravel Boost: Tu Superpoder](#7-laravel-boost-tu-superpoder)
8. [Plan Mode: Planifica Antes de Ejecutar](#8-plan-mode-planifica-antes-de-ejecutar)
9. [Workflows Profesionales](#9-workflows-profesionales)
10. [Tips y Mejores Prácticas](#10-tips-y-mejores-prácticas)

---

## 1. Introducción

### ¿Qué es Claude Code?

Claude Code es una herramienta de línea de comandos (CLI) que integra la inteligencia artificial de Claude directamente en tu flujo de trabajo de desarrollo. A diferencia de usar Claude en el navegador, Claude Code:

- **Tiene acceso a tu código**: Lee, busca y modifica archivos directamente
- **Ejecuta comandos**: Corre `php artisan`, `npm`, `git`, tests, etc.
- **Entiende el contexto**: Conoce la estructura de tu proyecto automáticamente
- **Se integra con VS Code**: Trabaja desde tu editor favorito

### ¿Por qué Claude Code para Laravel?

Laravel es un framework con muchas convenciones y patrones. Claude Code:

- Conoce Laravel 12, Inertia, Pest, Tailwind y el ecosistema completo
- Genera código que sigue las convenciones de tu proyecto
- Ejecuta comandos artisan y verifica que funcionen
- Con Laravel Boost, accede a documentación específica de versión

### Prerrequisitos

- VS Code instalado
- Un proyecto Laravel existente (o puedes crear uno nuevo)
- Cuenta de Anthropic con acceso a Claude Code
- Node.js 18+ y PHP 8.2+

---

## 2. Instalación y Configuración

### Paso 1: Instalar Claude Code

```bash
# Instalar globalmente con npm
npm install -g @anthropic-ai/claude-code

# Verificar la instalación
claude --version
```

### Paso 2: Autenticación

La primera vez que ejecutes Claude Code, te pedirá autenticarte:

```bash
# En tu terminal, dentro de cualquier directorio
claude

# Se abrirá el navegador para autenticarte con tu cuenta de Anthropic
```

### Paso 3: Integración con VS Code

1. Abre VS Code
2. Instala la extensión "Claude Code" desde el marketplace
3. Abre la paleta de comandos (`Cmd+Shift+P` / `Ctrl+Shift+P`)
4. Ejecuta: `Claude Code: Start`

**Alternativa: Usar desde terminal integrada**

También puedes usar Claude Code directamente desde la terminal de VS Code:

```bash
# Navega a tu proyecto Laravel
cd ~/Projects/mi-proyecto-laravel

# Inicia Claude Code
claude
```

### Paso 4: Verificar que funciona

Una vez dentro de Claude Code, prueba:

```
> ¿Qué archivos hay en este proyecto?
```

Claude debería listar la estructura de tu proyecto Laravel.

---

## 3. Primeros Pasos: Explorando Código

El primer paso para trabajar con IA es aprender a **preguntar**. Claude Code puede explorar tu código y responder preguntas.

### 3.1 Preguntas Básicas

**Entender un archivo:**
```
> ¿Qué hace el archivo app/Http/Controllers/UserController.php?
```

**Buscar funcionalidad:**
```
> ¿Dónde se manejan las notificaciones en este proyecto?
```

**Entender relaciones:**
```
> ¿Qué relaciones tiene el modelo User?
```

### 3.2 Explorar la Estructura

**Ver rutas disponibles:**
```
> Lista todas las rutas del proyecto
```

**Entender la base de datos:**
```
> ¿Qué tablas tiene la base de datos y cómo se relacionan?
```

**Buscar patrones:**
```
> ¿Cómo se maneja la autenticación en este proyecto?
```

### 3.3 Lo que Claude Code Hace Internamente

Cuando preguntas, Claude Code usa herramientas internas:

| Herramienta | Qué hace |
|-------------|----------|
| `Read` | Lee contenido de archivos |
| `Glob` | Busca archivos por patrón (`*.php`, `routes/*.php`) |
| `Grep` | Busca texto dentro de archivos |
| `Bash` | Ejecuta comandos de terminal |

No necesitas conocer estas herramientas, pero es útil saber que existen.

### Ejercicio Práctico 1

Abre tu proyecto Laravel con Claude Code y responde estas preguntas:

1. ¿Cuántos modelos tiene el proyecto?
2. ¿Qué middleware personalizados existen?
3. ¿Cómo está configurada la autenticación?

```
> ¿Cuántos modelos tiene este proyecto y cuáles son?
```

---

## 4. Editando Código con Claude Code

Aquí es donde Claude Code demuestra su poder: puede modificar tu código directamente.

### 4.1 Cambios Simples

**Añadir un campo a un modelo:**
```
> Añade un campo 'phone' al modelo User con su migración
```

**Crear un método:**
```
> Añade un método getFullNameAttribute al modelo User que combine first_name y last_name
```

**Modificar una vista:**
```
> En la página de perfil, añade un botón para exportar datos del usuario
```

### 4.2 Cómo Funciona la Edición

Cuando pides un cambio, Claude Code:

1. **Lee** el archivo actual
2. **Propone** los cambios (te muestra un diff)
3. **Espera tu aprobación** antes de aplicar
4. **Aplica** los cambios si aceptas

**Importante**: Siempre verás qué va a cambiar antes de que suceda.

### 4.3 Crear Archivos Nuevos

**Crear un controlador:**
```
> Crea un controlador ProductController con métodos index, show, store, update y destroy
```

**Crear un componente React:**
```
> Crea un componente ProductCard en resources/js/components que muestre nombre, precio e imagen
```

### 4.4 Seguir Convenciones del Proyecto

Claude Code analiza tu código existente para mantener consistencia:

```
> Crea un Form Request para validar la creación de productos,
  siguiendo el estilo de los otros Form Requests del proyecto
```

### Ejercicio Práctico 2

1. Pide a Claude Code que cree un modelo `Category` con nombre y descripción
2. Pide que añada la relación con `Product` (una categoría tiene muchos productos)
3. Pide que cree la migración correspondiente

---

## 5. Ejecutando Comandos

Claude Code puede ejecutar cualquier comando de terminal, lo que es esencial para Laravel.

### 5.1 Comandos Artisan

**Crear archivos:**
```
> Ejecuta php artisan make:model Product -mfc
```

**Migraciones:**
```
> Ejecuta las migraciones pendientes
```

**Cache:**
```
> Limpia todas las cachés de Laravel
```

### 5.2 Tests

**Ejecutar tests:**
```
> Ejecuta los tests del proyecto
```

**Tests específicos:**
```
> Ejecuta solo los tests relacionados con usuarios
```

**Crear y ejecutar un test:**
```
> Crea un test para verificar que un usuario puede actualizar su perfil, y ejecútalo
```

### 5.3 NPM / Frontend

**Compilar assets:**
```
> Ejecuta npm run build
```

**Instalar dependencias:**
```
> Instala las dependencias de npm
```

### 5.4 Git

**Ver estado:**
```
> Muéstrame el estado de git
```

**Crear commit:**
```
> Haz commit de los cambios con un mensaje descriptivo
```

**Crear PR:**
```
> Crea un pull request con los cambios actuales
```

### Ejercicio Práctico 3

1. Pide a Claude Code que ejecute los tests del proyecto
2. Si hay tests fallando, pide que los corrija
3. Pide que haga commit de los cambios

---

## 6. CLAUDE.md: El Cerebro del Proyecto

El archivo `CLAUDE.md` en la raíz de tu proyecto es **crítico**. Claude Code lo lee automáticamente y sigue sus instrucciones.

### 6.1 ¿Qué es CLAUDE.md?

Es un archivo markdown que define:

- Convenciones del proyecto
- Stack tecnológico
- Reglas de estilo
- Instrucciones específicas para Claude

### 6.2 Anatomía de un CLAUDE.md para Laravel

```markdown
# Convenciones del Proyecto

## Stack
- Laravel 12
- React 19 + Inertia v2
- Tailwind CSS v4
- Pest v4 para tests

## Reglas de Código

### PHP
- Usar constructor property promotion
- Return types explícitos siempre
- Form Requests para validación (nunca inline)

### React
- Componentes funcionales con TypeScript
- Usar Wayfinder para rutas tipadas
- Tailwind para estilos (no CSS custom)

### Tests
- Cada feature debe tener tests
- Usar factories, nunca crear datos manualmente
- Tests en Pest, no PHPUnit

## Comandos Útiles
- `php artisan test --compact` - Ejecutar tests
- `vendor/bin/pint --dirty` - Formatear código
- `npm run dev` - Desarrollo frontend
```

### 6.3 Por Qué es Importante

Sin CLAUDE.md, Claude Code:
- Puede usar convenciones genéricas que no coinciden con tu proyecto
- No conoce tu stack específico
- Puede generar código inconsistente

Con CLAUDE.md:
- Sigue las convenciones de tu equipo
- Genera código consistente con el existente
- Conoce qué herramientas y versiones usar

### 6.4 Crear tu CLAUDE.md

```
> Analiza este proyecto y genera un archivo CLAUDE.md con las convenciones detectadas
```

Claude Code analizará tu código y generará un CLAUDE.md inicial.

### Ejercicio Práctico 4

1. Si no tienes CLAUDE.md, pide a Claude Code que lo genere
2. Revisa el contenido y ajusta lo necesario
3. Añade una regla específica (ej: "Todos los métodos de API deben documentarse")
4. Pide que cree un nuevo endpoint y verifica que sigue la regla

---

## 7. Laravel Boost: Tu Superpoder

Laravel Boost es un servidor MCP (Model Context Protocol) que da a Claude Code capacidades específicas para Laravel.

### 7.1 ¿Qué es Laravel Boost?

Es una integración que permite a Claude Code:

- **Buscar documentación** específica de la versión de tus paquetes
- **Consultar la base de datos** directamente
- **Ver el schema** de tablas
- **Ejecutar código PHP** con tinker
- **Ver logs** del backend y browser
- **Listar rutas** y comandos artisan

### 7.2 Instalación de Laravel Boost

```bash
# En tu proyecto Laravel
composer require laravel/mcp

# Publicar configuración (opcional)
php artisan vendor:publish --tag=mcp-config
```

Laravel Boost se activa automáticamente cuando Claude Code detecta el paquete.

### 7.3 Herramientas de Boost

#### Buscar Documentación

La herramienta más poderosa. Busca documentación específica para TU versión:

```
> Busca en la documentación cómo hacer infinite scroll con Inertia v2
```

Claude Code usa `search-docs` internamente y obtiene documentación actualizada.

#### Consultar Base de Datos

```
> ¿Cuántos usuarios hay registrados?
```

```
> Muéstrame los últimos 5 pedidos con sus productos
```

#### Ver Schema

```
> ¿Qué columnas tiene la tabla orders?
```

#### Depurar Errores

```
> ¿Cuál fue el último error del backend?
```

```
> ¿Hay errores en la consola del browser?
```

#### Ejecutar PHP (Tinker)

```
> Ejecuta en tinker: User::where('email', 'like', '%@gmail.com')->count()
```

### 7.4 Flujo de Trabajo con Boost

**Antes de implementar algo nuevo:**
```
> Busca en la documentación cómo implementar two-factor authentication con Fortify
```

**Depurando un problema:**
```
> El formulario no funciona. ¿Hay errores en el browser log?
```

**Verificando una query:**
```
> Ejecuta esta query y muéstrame los resultados:
  SELECT * FROM users WHERE created_at > '2024-01-01' LIMIT 5
```

### Ejercicio Práctico 5

1. Pide a Claude Code que busque documentación sobre "deferred props" en Inertia
2. Pregunta cuántos registros hay en tu tabla principal
3. Pide que muestre el schema de una tabla específica

---

## 8. Plan Mode: Planifica Antes de Ejecutar

Para tareas complejas, Claude Code tiene un modo de planificación que evita errores costosos.

### 8.1 ¿Qué es Plan Mode?

Es un modo donde Claude Code:

1. **Analiza** la tarea completa
2. **Explora** el código relevante
3. **Diseña** un plan de implementación
4. **Presenta** el plan para tu aprobación
5. **Ejecuta** solo después de que apruebes

### 8.2 Cuándo Usar Plan Mode

| Situación | ¿Plan Mode? |
|-----------|-------------|
| Corregir un typo | No |
| Añadir un campo simple | No |
| Nueva feature completa | **Sí** |
| Refactorizar sistema existente | **Sí** |
| Cambios en múltiples archivos | **Sí** |
| No estás seguro del approach | **Sí** |

### 8.3 Cómo Activar Plan Mode

**Opción 1: Claude Code lo sugiere automáticamente**

Para tareas complejas, Claude Code puede sugerir entrar en Plan Mode.

**Opción 2: Solicitarlo explícitamente**

```
> Quiero añadir un sistema de notificaciones en tiempo real.
  Entra en plan mode y diseña la solución antes de implementar.
```

### 8.4 Ejemplo de Plan Mode

**Tarea**: "Añadir sistema de favoritos para productos"

**Plan generado por Claude Code:**

```markdown
## Plan: Sistema de Favoritos

### Análisis
- Los usuarios podrán marcar productos como favoritos
- Necesitamos una tabla pivot user_product_favorites
- Debe funcionar con Inertia (sin recarga de página)

### Archivos a crear/modificar

1. **Migración**: create_user_product_favorites_table
2. **Modelo User**: Añadir relación favoriteProducts()
3. **Modelo Product**: Añadir relación favoritedBy()
4. **ProductController**: Añadir método toggleFavorite()
5. **Componente React**: FavoriteButton.tsx
6. **Test**: tests/Feature/FavoriteTest.php

### Decisiones técnicas
- Usar tabla pivot (no JSON) para queries eficientes
- Toggle endpoint para simplicidad (no create/delete separados)
- Optimistic UI para mejor UX

### Riesgos
- N+1 queries si no se hace eager loading correcto
```

**Tú revisas el plan y:**
- Lo apruebas tal cual
- Pides modificaciones
- Lo rechazas y pides otro approach

### 8.5 Beneficios de Plan Mode

1. **Evitas retrabajo**: No hay "ups, debería haber usado otra estructura"
2. **Aprendes**: Ves cómo un experto descompone problemas
3. **Control**: Apruebas antes de que se escriba código
4. **Documentación**: El plan sirve como documentación de la decisión

### Ejercicio Práctico 6

1. Piensa en una feature mediana para tu proyecto
2. Pide a Claude Code que entre en Plan Mode
3. Revisa el plan generado
4. Si te convence, aprueba y observa la ejecución

---

## 9. Workflows Profesionales

Con todo lo aprendido, veamos cómo integrar Claude Code en un flujo de trabajo profesional.

### 9.1 Workflow: Nueva Feature

```
┌─────────────────────────────────────────────────────────────┐
│  1. ENTENDER                                                │
│     > ¿Cómo funciona actualmente X en el proyecto?          │
│     > Busca en la documentación cómo hacer Y                │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  2. PLANIFICAR (Plan Mode)                                  │
│     > Quiero implementar [feature]. Planifica la solución.  │
│     → Revisar y aprobar plan                                │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  3. IMPLEMENTAR                                             │
│     Claude Code ejecuta el plan aprobado                    │
│     → Revisar cada cambio propuesto                         │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  4. VERIFICAR                                               │
│     > Ejecuta los tests relacionados                        │
│     > ¿Hay errores en el log?                               │
│     → Corregir si es necesario                              │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  5. FINALIZAR                                               │
│     > Ejecuta pint para formatear                           │
│     > Haz commit con mensaje descriptivo                    │
│     > Crea el PR                                            │
└─────────────────────────────────────────────────────────────┘
```

### 9.2 Workflow: Debugging

```
┌─────────────────────────────────────────────────────────────┐
│  1. IDENTIFICAR                                             │
│     > ¿Cuál fue el último error del backend?                │
│     > ¿Hay errores en el browser log?                       │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  2. INVESTIGAR                                              │
│     > Lee el archivo X línea Y donde ocurre el error        │
│     > ¿Qué datos llegan a este método?                      │
│     (Usar tinker si es necesario)                           │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  3. CORREGIR                                                │
│     > Corrige el bug en [archivo]                           │
│     > Crea un test que reproduzca el bug                    │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  4. VERIFICAR                                               │
│     > Ejecuta el test que creamos                           │
│     > Ejecuta tests relacionados                            │
└─────────────────────────────────────────────────────────────┘
```

### 9.3 Workflow: Refactoring

```
┌─────────────────────────────────────────────────────────────┐
│  1. AUDITAR                                                 │
│     > Analiza el módulo X y detecta code smells             │
│     > ¿Hay N+1 queries en este controller?                  │
│     > ¿Qué tests cubren este código?                        │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  2. PLANIFICAR (Plan Mode)                                  │
│     > Planifica el refactoring de X                         │
│     → Asegurar que los tests existentes siguen pasando      │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  3. EJECUTAR INCREMENTALMENTE                               │
│     > Refactoriza [parte 1]                                 │
│     > Ejecuta tests                                         │
│     > Refactoriza [parte 2]                                 │
│     > Ejecuta tests                                         │
│     (Commits pequeños y frecuentes)                         │
└─────────────────────────────────────────────────────────────┘
```

### 9.4 Ejemplo Completo: Sistema de Comentarios

Veamos un ejemplo real siguiendo el workflow profesional.

#### Paso 1: Entender

```
> ¿Existe algún sistema de comentarios en el proyecto actualmente?
> Busca en la documentación cómo manejar relaciones polimórficas en Laravel 12
```

#### Paso 2: Planificar

```
> Quiero añadir comentarios a los posts del blog. Los usuarios autenticados
  pueden comentar, editar sus comentarios y eliminarlos. Debe soportar
  comentarios anidados (replies). Entra en plan mode.
```

Claude Code genera un plan detallado. Lo revisas y pides ajustes:

```
> El plan se ve bien, pero prefiero limitar la anidación a 2 niveles máximo.
  Actualiza el plan.
```

#### Paso 3: Implementar

Apruebas el plan. Claude Code comienza a implementar:

1. Crea la migración
2. Crea el modelo Comment
3. Añade las relaciones
4. Crea el controller
5. Crea los componentes React
6. Crea los tests

Revisas cada cambio antes de aplicarlo.

#### Paso 4: Verificar

```
> Ejecuta los tests de comentarios
```

Si hay errores:

```
> El test de replies está fallando, revisa y corrige
```

#### Paso 5: Finalizar

```
> Ejecuta pint para formatear el código
> Haz commit con un mensaje descriptivo
> Crea un PR para esta feature
```

---

## 10. Tips y Mejores Prácticas

### 10.1 Comunicación Efectiva

**Sé específico:**
```
# Malo
> Arregla el bug

# Bueno
> El formulario de login no muestra errores de validación.
  El error aparece en el log pero no se pasa a la vista.
```

**Da contexto:**
```
# Malo
> Añade una columna

# Bueno
> Añade una columna 'status' a la tabla orders que sea un enum
  con valores: pending, processing, shipped, delivered, cancelled
```

### 10.2 Aprovecha el Contexto

Claude Code recuerda la conversación. Usa esto:

```
> Crea un modelo Product con nombre, precio y descripción
> Ahora añádele una relación con Category
> Crea el controller para Product
> Añade tests para el controller que acabas de crear
```

### 10.3 No Tengas Miedo de Preguntar

Claude Code es excelente explicando:

```
> ¿Por qué usaste una tabla pivot en lugar de un JSON?
> ¿Cuál es la diferencia entre belongsTo y hasOne?
> ¿Por qué este test necesita RefreshDatabase?
```

### 10.4 Verifica Siempre

Aunque Claude Code es muy capaz, siempre:

1. **Revisa los diffs** antes de aprobar cambios
2. **Ejecuta los tests** después de cambios
3. **Prueba manualmente** features críticas
4. **Lee el código generado** para entenderlo

### 10.5 Cuándo NO Usar Claude Code

- **Código con secretos**: No compartas API keys o credenciales
- **Decisiones de negocio**: Claude no conoce tu contexto empresarial
- **Deployments a producción**: Siempre requiere supervisión humana

### 10.6 Comandos Útiles

| Comando | Descripción |
|---------|-------------|
| `/help` | Ver ayuda de Claude Code |
| `/clear` | Limpiar historial de conversación |
| `Ctrl+C` | Cancelar operación actual |

---

## Resumen

Claude Code transforma cómo desarrollas en Laravel:

1. **Explora** tu código y responde preguntas
2. **Edita** archivos siguiendo tus convenciones
3. **Ejecuta** comandos de terminal (artisan, npm, git)
4. **CLAUDE.md** define las reglas de tu proyecto
5. **Laravel Boost** da superpoderes para Laravel
6. **Plan Mode** para tareas complejas
7. **Workflows profesionales** para calidad consistente

La clave es empezar simple (preguntar, leer) y gradualmente usar features más avanzadas (editar, plan mode, workflows completos).

---

## Próximos Pasos

1. Instala Claude Code en tu proyecto
2. Crea o mejora tu CLAUDE.md
3. Practica los ejercicios de cada sección
4. Implementa una feature pequeña usando el workflow completo
5. Comparte tu experiencia con el equipo

---

## Recursos Adicionales

- [Documentación oficial de Claude Code](https://docs.anthropic.com/claude-code)
- [Laravel Boost](https://github.com/laravel/mcp)
- [Ejemplos de CLAUDE.md](https://github.com/anthropics/claude-code/tree/main/examples)

---

*Este tutorial fue diseñado para desarrolladores Laravel que quieren integrar IA en su flujo de trabajo de manera profesional y efectiva.*

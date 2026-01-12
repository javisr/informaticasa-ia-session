# Claude Code para Desarrolladores Laravel

Guía completa para usar Claude Code en proyectos Laravel, desde cero hasta workflows profesionales.

## Tabla de Contenidos

1. [Introducción](#1-introducción)
2. [Instalación y Configuración](#2-instalación-y-configuración)
3. [Primeros Pasos: Explorando Código](#3-primeros-pasos-explorando-código)
4. [Editando Código con Claude Code](#4-editando-código-con-claude-code)
5. [Ejecutando Comandos](#5-ejecutando-comandos)
   - [5.5 Skills: Atajos de Productividad](#55-skills-atajos-de-productividad)
6. [CLAUDE.md: El Cerebro del Proyecto](#6-claudemd-el-cerebro-del-proyecto)
7. [Laravel Boost: Tu Superpoder](#7-laravel-boost-tu-superpoder)
8. [Plan Mode: Planifica Antes de Ejecutar](#8-plan-mode-planifica-antes-de-ejecutar)
9. [Workflows Profesionales](#9-workflows-profesionales)
10. [Tips y Mejores Prácticas](#10-tips-y-mejores-prácticas)
11. [Bajo el Capó: Agentes (Avanzado)](#11-bajo-el-capó-agentes-avanzado)
12. [Crea tu Propio Agente (Avanzado)](#12-crea-tu-propio-agente-avanzado)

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

### 5.5 Skills: Atajos de Productividad

Las **skills** son comandos especiales que invocan flujos de trabajo predefinidos. Se ejecutan con `/nombre`.

#### ¿Qué son las Skills?

Son atajos que ejecutan tareas complejas con un solo comando. En lugar de escribir instrucciones largas, invocas una skill que ya sabe qué hacer.

#### Skills Comunes

| Skill | Qué hace |
|-------|----------|
| `/commit` | Analiza cambios, genera mensaje descriptivo, crea commit |
| `/review-pr` | Revisa un PR y genera comentarios |

#### Ejemplo: Usando /commit

En lugar de:
```
> Mira los cambios en git, genera un mensaje de commit siguiendo
  convenciones, y haz el commit
```

Simplemente escribe:
```
> /commit
```

Claude Code:
1. Ejecuta `git status` y `git diff`
2. Analiza los cambios
3. Genera un mensaje descriptivo siguiendo convenciones
4. Crea el commit (con tu aprobación)

#### Cuándo Usar Skills vs Comandos Naturales

| Situación | Usar |
|-----------|------|
| Commit estándar | `/commit` |
| Commit con instrucciones específicas | Comando natural |
| Revisar PR | `/review-pr 123` |
| Tarea personalizada | Comando natural |

Las skills son **atajos**, no reemplazos. Usa comandos naturales cuando necesites control específico.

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
│     > /commit  ← Usa la skill para commit automático        │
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
> /commit
> Crea un PR para esta feature
```

**Tip**: Usar `/commit` en lugar de pedir un commit manualmente garantiza un mensaje bien formateado siguiendo las convenciones del proyecto.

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

## 11. Bajo el Capó: Agentes (Avanzado)

Esta sección es **opcional** y está dirigida a usuarios que quieren entender cómo funciona Claude Code internamente.

### 11.1 ¿Qué son los Agentes?

Los agentes son **subprocesos especializados** que Claude Code lanza automáticamente para tareas complejas. Piensa en ellos como asistentes especializados que Claude Code convoca cuando necesita ayuda específica.

### 11.2 Tipos de Agentes

| Agente | Especialidad | Cuándo se usa |
|--------|--------------|---------------|
| **Explore** | Explorar codebases grandes | Búsquedas complejas, entender arquitectura |
| **Plan** | Diseñar implementaciones | Plan Mode, decisiones arquitectónicas |
| **General Purpose** | Tareas multi-paso | Investigación, tareas complejas |

### 11.3 Cómo Funcionan

Cuando haces una pregunta compleja como:

```
> ¿Cómo funciona el sistema de autenticación en este proyecto?
```

Claude Code puede:

1. Detectar que es una búsqueda compleja
2. Lanzar un **agente Explore** en segundo plano
3. El agente busca en múltiples archivos y patrones
4. Devuelve un resumen consolidado

**Tú no ves esto directamente**, pero explica por qué algunas respuestas tardan más y son más completas.

### 11.4 Plan Mode y el Agente Plan

Cuando entras en Plan Mode, Claude Code usa el **agente Plan** que:

- Analiza la tarea completa
- Explora archivos relevantes
- Considera patrones existentes
- Diseña una solución coherente

Por eso Plan Mode produce planes tan detallados: hay un agente especializado trabajando.

### 11.5 Cuándo Claude Code Usa Agentes

| Tipo de tarea | ¿Usa agentes? |
|---------------|---------------|
| Leer un archivo específico | No |
| Editar una línea | No |
| Explorar cómo funciona X | **Sí** (Explore) |
| Planificar feature compleja | **Sí** (Plan) |
| Investigar bug en múltiples archivos | **Sí** (General) |

### 11.6 Implicaciones Prácticas

**Para el usuario:**
- Las tareas complejas pueden tardar más (los agentes trabajan)
- Los resultados de exploraciones son más completos
- Plan Mode produce planes de mayor calidad

**No necesitas hacer nada especial**: Claude Code decide automáticamente cuándo usar agentes. Pero entender que existen te ayuda a:

- Tener paciencia con tareas complejas
- Confiar en que las exploraciones son exhaustivas
- Entender por qué Plan Mode es tan efectivo

---

## 12. Crea tu Propio Agente (Avanzado)

¿Qué pasa si quieres automatizar tareas específicas de tu proyecto? El **Agent SDK** te permite crear agentes personalizados que usan las mismas capacidades de Claude Code en tus propias aplicaciones.

### 12.1 ¿Qué es el Agent SDK?

El Agent SDK es una librería que te da acceso programático a las capacidades de Claude Code:

| Aspecto | Claude Code (CLI) | Agent SDK |
|---------|-------------------|-----------|
| **Uso** | Interactivo en terminal | Programático en tu código |
| **Control** | Manual por usuario | Automatizado por tu app |
| **Casos de uso** | Desarrollo diario | CI/CD, scripts, bots |

### 12.2 Instalación

**Prerrequisitos:**
- Claude Code instalado y autenticado
- Node.js 18+ (TypeScript) o Python 3.10+
- API key de Anthropic

**TypeScript:**
```bash
mkdir mi-agente && cd mi-agente
npm init -y
npm install @anthropic-ai/claude-code
npm install -D typescript @types/node tsx
```

**Python:**
```bash
pip install claude-code-sdk
# o con uv
uv add claude-code-sdk
```

**Configurar API Key:**
```bash
# .env
ANTHROPIC_API_KEY=tu-api-key-aqui
```

### 12.3 Tu Primer Agente

Un agente simple que analiza código:

**TypeScript:**
```typescript
// mi-agente.ts
import { query } from "@anthropic-ai/claude-code";

async function main() {
  for await (const message of query({
    prompt: "Lista todos los modelos de Laravel en este proyecto",
    options: {
      allowedTools: ["Glob", "Read"],  // Solo lectura
    }
  })) {
    if (message.type === "result") {
      console.log(message.result);
    }
  }
}

main();
```

**Python:**
```python
# mi_agente.py
import asyncio
from claude_code_sdk import query, ClaudeCodeOptions

async def main():
    async for message in query(
        prompt="Lista todos los modelos de Laravel en este proyecto",
        options=ClaudeCodeOptions(
            allowed_tools=["Glob", "Read"]
        )
    ):
        if hasattr(message, "result"):
            print(message.result)

asyncio.run(main())
```

**Ejecutar:**
```bash
# TypeScript
npx tsx mi-agente.ts

# Python
python mi_agente.py
```

### 12.4 Herramientas Disponibles

Controla qué puede hacer tu agente con `allowedTools`:

| Herramientas | Capacidad |
|--------------|-----------|
| `Read`, `Glob`, `Grep` | Solo lectura (seguro) |
| `Read`, `Edit`, `Write` | Lectura y escritura |
| `Read`, `Edit`, `Bash` | Todo incluido comandos |
| `WebSearch`, `WebFetch` | Acceso a internet |

### 12.5 Caso Práctico: Agente de Code Review para Laravel

Vamos a crear un agente que revisa código Laravel antes de cada PR, detectando problemas de seguridad, performance y convenciones.

**Estructura del proyecto:**
```
laravel-reviewer/
├── package.json
├── tsconfig.json
├── .env
└── src/
    └── reviewer.ts
```

**El agente completo (TypeScript):**

```typescript
// src/reviewer.ts
import { query } from "@anthropic-ai/claude-code";

interface ReviewResult {
  approved: boolean;
  securityIssues: Issue[];
  performanceIssues: Issue[];
  conventionIssues: Issue[];
  suggestions: string[];
}

interface Issue {
  file: string;
  line?: number;
  severity: "critical" | "warning" | "info";
  description: string;
  fix?: string;
}

async function reviewLaravelCode(files: string[]): Promise<ReviewResult> {
  let output = "";

  const prompt = `Eres un reviewer experto en Laravel 12. Analiza estos archivos:

${files.map(f => `- ${f}`).join("\n")}

Revisa específicamente:

1. **SEGURIDAD**
   - SQL injection (uso de DB::raw sin sanitizar)
   - XSS (datos sin escapar en vistas)
   - Mass assignment (sin $fillable/$guarded)
   - Autenticación/autorización faltante

2. **PERFORMANCE**
   - N+1 queries (falta eager loading)
   - Queries en loops
   - Falta de índices en migraciones
   - Cache no utilizado donde debería

3. **CONVENCIONES LARAVEL**
   - Validación inline en controllers (debería usar Form Request)
   - Lógica de negocio en controllers (debería estar en Services/Actions)
   - Nombres que no siguen convenciones
   - Falta de return types

Responde en JSON con esta estructura exacta:
{
  "approved": boolean,
  "securityIssues": [{"file": "", "line": 0, "severity": "", "description": "", "fix": ""}],
  "performanceIssues": [...],
  "conventionIssues": [...],
  "suggestions": ["sugerencia general 1", "..."]
}

Si no hay issues de una categoría, devuelve array vacío.
Solo responde con el JSON, sin explicaciones adicionales.`;

  for await (const message of query({
    prompt,
    options: {
      allowedTools: ["Read", "Glob", "Grep"],
      model: "sonnet", // Bueno para análisis, más económico que opus
    }
  })) {
    if (message.type === "result") {
      output += message.result;
    }
  }

  // Extraer JSON de la respuesta
  const jsonMatch = output.match(/\{[\s\S]*\}/);
  if (!jsonMatch) {
    throw new Error("No se pudo parsear el resultado del review");
  }

  return JSON.parse(jsonMatch[0]);
}

function printReview(result: ReviewResult) {
  console.log("\n" + "=".repeat(60));
  console.log("📋 RESULTADO DEL CODE REVIEW");
  console.log("=".repeat(60) + "\n");

  // Seguridad
  if (result.securityIssues.length > 0) {
    console.log("🔴 SEGURIDAD:");
    result.securityIssues.forEach(issue => {
      const location = issue.line ? `:${issue.line}` : "";
      console.log(`   ${issue.file}${location}`);
      console.log(`   └─ [${issue.severity.toUpperCase()}] ${issue.description}`);
      if (issue.fix) {
        console.log(`      Fix: ${issue.fix}`);
      }
    });
    console.log();
  }

  // Performance
  if (result.performanceIssues.length > 0) {
    console.log("🟡 PERFORMANCE:");
    result.performanceIssues.forEach(issue => {
      const location = issue.line ? `:${issue.line}` : "";
      console.log(`   ${issue.file}${location}`);
      console.log(`   └─ [${issue.severity.toUpperCase()}] ${issue.description}`);
      if (issue.fix) {
        console.log(`      Fix: ${issue.fix}`);
      }
    });
    console.log();
  }

  // Convenciones
  if (result.conventionIssues.length > 0) {
    console.log("🔵 CONVENCIONES:");
    result.conventionIssues.forEach(issue => {
      const location = issue.line ? `:${issue.line}` : "";
      console.log(`   ${issue.file}${location}`);
      console.log(`   └─ [${issue.severity.toUpperCase()}] ${issue.description}`);
      if (issue.fix) {
        console.log(`      Fix: ${issue.fix}`);
      }
    });
    console.log();
  }

  // Sugerencias
  if (result.suggestions.length > 0) {
    console.log("💡 SUGERENCIAS:");
    result.suggestions.forEach((s, i) => {
      console.log(`   ${i + 1}. ${s}`);
    });
    console.log();
  }

  // Veredicto
  console.log("=".repeat(60));
  if (result.approved) {
    console.log("✅ APROBADO - El código está listo para merge");
  } else {
    console.log("❌ RECHAZADO - Hay issues que deben resolverse");
  }
  console.log("=".repeat(60) + "\n");
}

// Main
async function main() {
  const args = process.argv.slice(2);

  if (args.length === 0) {
    // Si no hay argumentos, revisar archivos modificados en git
    const { execSync } = await import("child_process");
    const gitFiles = execSync("git diff --name-only HEAD~1 HEAD -- '*.php'")
      .toString()
      .trim()
      .split("\n")
      .filter(f => f.length > 0);

    if (gitFiles.length === 0) {
      console.log("No hay archivos PHP modificados para revisar");
      process.exit(0);
    }

    console.log(`Revisando ${gitFiles.length} archivo(s) modificado(s)...`);
    const result = await reviewLaravelCode(gitFiles);
    printReview(result);
    process.exit(result.approved ? 0 : 1);
  } else {
    // Revisar archivos específicos
    console.log(`Revisando ${args.length} archivo(s)...`);
    const result = await reviewLaravelCode(args);
    printReview(result);
    process.exit(result.approved ? 0 : 1);
  }
}

main().catch(err => {
  console.error("Error:", err.message);
  process.exit(1);
});
```

### 12.6 Integrar con CI/CD

El agente puede ejecutarse automáticamente en tu pipeline:

**GitHub Actions:**
```yaml
# .github/workflows/code-review.yml
name: AI Code Review

on:
  pull_request:
    paths:
      - '**.php'

jobs:
  review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 2  # Para comparar con commit anterior

      - uses: actions/setup-node@v4
        with:
          node-version: '20'

      - name: Install reviewer
        run: |
          cd tools/laravel-reviewer
          npm install

      - name: Run AI Review
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          cd tools/laravel-reviewer
          npx tsx src/reviewer.ts
```

### 12.7 Caso Práctico 2: Generador de Tests

Un agente que genera tests Pest para código existente:

```typescript
// test-generator.ts
import { query } from "@anthropic-ai/claude-code";

async function generateTests(controllerPath: string) {
  for await (const message of query({
    prompt: `Lee el archivo ${controllerPath} y genera tests Pest completos.

Requisitos:
- Usa Pest v4 syntax
- Incluye tests para todos los métodos públicos
- Usa factories para crear datos
- Incluye happy path, error cases y edge cases
- Usa RefreshDatabase
- Sigue las convenciones de CLAUDE.md

Crea el archivo de test en la ubicación correcta (tests/Feature/...).
Después de crear el test, ejecútalo para verificar que pasa.`,
    options: {
      allowedTools: ["Read", "Glob", "Write", "Bash"],
      permissionMode: "acceptEdits", // Auto-aprobar ediciones
    }
  })) {
    if (message.type === "result") {
      console.log(message.result);
    }
  }
}

// Uso: npx tsx test-generator.ts app/Http/Controllers/ProductController.php
generateTests(process.argv[2]);
```

### 12.8 Permisos y Seguridad

Es crítico controlar qué puede hacer tu agente:

```typescript
// Agente de solo lectura (seguro)
const readOnlyOptions = {
  allowedTools: ["Read", "Glob", "Grep"],
  permissionMode: "bypassPermissions"
};

// Agente que puede editar (requiere cuidado)
const editOptions = {
  allowedTools: ["Read", "Edit", "Glob"],
  permissionMode: "acceptEdits"  // Auto-aprueba ediciones
};

// Agente con aprobación manual (más seguro)
const manualApprovalOptions = {
  allowedTools: ["Read", "Edit", "Bash"],
  canUseTool: async (toolName, input) => {
    console.log(`Agente quiere usar: ${toolName}`);
    console.log(`Input: ${JSON.stringify(input, null, 2)}`);

    // En producción, preguntarías al usuario
    const approved = await askUserForApproval();

    return approved
      ? { behavior: "allow", updatedInput: input }
      : { behavior: "deny", message: "Rechazado por usuario" };
  }
};
```

### 12.9 Crear un Agente con Claude Code

¿Lo mejor? Puedes usar Claude Code para crear tu agente:

```
> Crea un agente con el Agent SDK que analice las migraciones de Laravel
  y detecte problemas potenciales como:
  - Columnas que deberían tener índices
  - Foreign keys sin onDelete
  - Cambios que podrían causar downtime

  El agente debe poder ejecutarse en CI/CD y retornar exit code 1 si hay problemas.
```

Claude Code generará el código completo del agente, siguiendo las convenciones de tu proyecto.

### Ejercicio Práctico 7

1. Instala el Agent SDK en un directorio `tools/` de tu proyecto
2. Crea un agente simple que liste todos los modelos sin factory
3. Ejecuta el agente y verifica que funciona
4. (Bonus) Intégralo con un git hook pre-commit

---

## Resumen

Claude Code transforma cómo desarrollas en Laravel:

1. **Explora** tu código y responde preguntas
2. **Edita** archivos siguiendo tus convenciones
3. **Ejecuta** comandos de terminal (artisan, npm, git)
4. **Skills** como `/commit` para tareas frecuentes
5. **CLAUDE.md** define las reglas de tu proyecto
6. **Laravel Boost** da superpoderes para Laravel
7. **Plan Mode** para tareas complejas
8. **Workflows profesionales** para calidad consistente
9. **Agent SDK** para crear automatizaciones personalizadas

La clave es empezar simple (preguntar, leer) y gradualmente usar features más avanzadas (editar, plan mode, agentes personalizados).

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
- [Agent SDK - Documentación](https://docs.anthropic.com/en/docs/agents-and-tools/claude-code/sdk)
- [Agent SDK - Ejemplos](https://github.com/anthropics/claude-code-sdk-demos)
- [Laravel Boost](https://github.com/laravel/mcp)
- [Ejemplos de CLAUDE.md](https://github.com/anthropics/claude-code/tree/main/examples)

---

*Este tutorial fue diseñado para desarrolladores Laravel que quieren integrar IA en su flujo de trabajo de manera profesional y efectiva.*

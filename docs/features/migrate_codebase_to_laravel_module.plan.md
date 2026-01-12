# Plan: Migración a Laravel Modules

## Checklist de Tareas

### Fase 1: Instalación y Configuración
- [ ] Instalar `nwidart/laravel-modules` via composer
- [ ] Publicar configuración del paquete
- [ ] Agregar merge-plugin a `composer.json`
- [ ] Ejecutar `composer dump-autoload`

### Fase 2: Crear Estructura de Módulos
- [ ] Crear módulo Core (`php artisan module:make Core --plain`)
- [ ] Crear módulo Auth (`php artisan module:make Auth --plain`)
- [ ] Crear módulo Settings (`php artisan module:make Settings --plain`)
- [ ] Crear módulo Dashboard (`php artisan module:make Dashboard --plain`)

### Fase 3: Migrar Módulo Core
- [ ] Mover `app/Models/User.php` → `Modules/Core/app/Models/User.php`
- [ ] Mover `database/factories/UserFactory.php` → `Modules/Core/database/factories/`
- [ ] Mover `database/seeders/DatabaseSeeder.php` → `Modules/Core/database/seeders/`
- [ ] Mover migración `create_users_table` → `Modules/Core/database/migrations/`
- [ ] Mover migración `add_two_factor_columns` → `Modules/Core/database/migrations/`
- [ ] Actualizar namespaces en archivos movidos
- [ ] Actualizar `config/auth.php` con nuevo namespace de User
- [ ] Configurar `CoreServiceProvider`

### Fase 4: Migrar Módulo Auth
- [ ] Mover `app/Actions/Fortify/CreateNewUser.php` → `Modules/Auth/app/Actions/`
- [ ] Mover `app/Actions/Fortify/ResetUserPassword.php` → `Modules/Auth/app/Actions/`
- [ ] Mover `app/Actions/Fortify/PasswordValidationRules.php` → `Modules/Auth/app/Actions/`
- [ ] Mover `app/Providers/FortifyServiceProvider.php` → `Modules/Auth/app/Providers/`
- [ ] Actualizar namespaces en archivos movidos
- [ ] Configurar `module.json` con dependencia de Core
- [ ] Remover `FortifyServiceProvider` de `bootstrap/providers.php`
- [ ] Registrar `FortifyServiceProvider` en `AuthServiceProvider`

### Fase 5: Migrar Módulo Settings
- [ ] Mover `ProfileController.php` → `Modules/Settings/app/Http/Controllers/`
- [ ] Mover `PasswordController.php` → `Modules/Settings/app/Http/Controllers/`
- [ ] Mover `TwoFactorAuthenticationController.php` → `Modules/Settings/app/Http/Controllers/`
- [ ] Mover `ProfileUpdateRequest.php` → `Modules/Settings/app/Http/Requests/`
- [ ] Mover `PasswordUpdateRequest.php` → `Modules/Settings/app/Http/Requests/`
- [ ] Mover `TwoFactorAuthenticationRequest.php` → `Modules/Settings/app/Http/Requests/`
- [ ] Mover `ProfileDeleteRequest.php` → `Modules/Settings/app/Http/Requests/`
- [ ] Mover rutas de `routes/settings.php` → `Modules/Settings/routes/web.php`
- [ ] Actualizar namespaces en archivos movidos
- [ ] Configurar `module.json` con dependencias de Core y Auth
- [ ] Remover `require settings.php` de `routes/web.php`

### Fase 6: Migrar Módulo Dashboard
- [ ] Crear `Modules/Dashboard/routes/web.php` con ruta `/dashboard`
- [ ] Configurar `module.json` con dependencia de Core
- [ ] Remover ruta `/dashboard` de `routes/web.php`

### Fase 7: Configuración Final
- [ ] Verificar que middleware globales permanecen en `app/Http/Middleware/`
- [ ] Verificar que migraciones de infraestructura permanecen en `database/`
- [ ] Ejecutar `php artisan wayfinder:generate`
- [ ] Ejecutar `composer dump-autoload`

### Fase 8: Verificación
- [ ] Ejecutar `php artisan module:list` - verificar 4 módulos activos
- [ ] Ejecutar `php artisan route:list` - verificar rutas registradas
- [ ] Ejecutar `php artisan test --compact` - todos los tests pasan
- [ ] Probar login/registro manualmente
- [ ] Probar acceso al dashboard
- [ ] Probar edición de settings (profile, password, appearance)
- [ ] Probar configuración de 2FA

### Limpieza Final
- [ ] Eliminar carpeta `app/Actions/Fortify/` vacía
- [ ] Eliminar carpeta `app/Http/Controllers/Settings/` vacía
- [ ] Eliminar carpeta `app/Http/Requests/Settings/` vacía
- [ ] Eliminar archivo `routes/settings.php`
- [ ] Eliminar `database/seeders/DatabaseSeeder.php` original (si fue movido)

---

## Resumen
Migrar el proyecto a arquitectura modular usando `nwidart/laravel-modules` v12, creando 4 módulos: Core, Auth, Settings, Dashboard. El frontend React/Inertia permanece centralizado en `resources/js/`.

## Módulos a Crear

| Módulo | Responsabilidad | Dependencias |
|--------|-----------------|--------------|
| **Core** | User model, factories, migrations base | Ninguna |
| **Auth** | Fortify actions, vistas de autenticación | Core |
| **Settings** | Controllers, requests de configuración | Core, Auth |
| **Dashboard** | Dashboard y páginas principales | Core |

---

## Fase 1: Instalación y Configuración

### 1.1 Instalar el paquete
```bash
composer require nwidart/laravel-modules
```

### 1.2 Publicar configuración
```bash
php artisan vendor:publish --provider="Nwidart\Modules\LaravelModulesServiceProvider" --tag="config"
```

### 1.3 Configurar composer.json (merge-plugin)
```json
{
  "extra": {
    "merge-plugin": {
      "include": ["Modules/*/composer.json"]
    }
  }
}
```

### 1.4 Actualizar autoload
```bash
composer dump-autoload
```

---

## Fase 2: Crear Estructura de Módulos

### 2.1 Crear módulos en orden de dependencias
```bash
php artisan module:make Core --plain
php artisan module:make Auth --plain
php artisan module:make Settings --plain
php artisan module:make Dashboard --plain
```

---

## Fase 3: Migrar Módulo Core

### Archivos a mover:
| Origen | Destino |
|--------|---------|
| `app/Models/User.php` | `Modules/Core/app/Models/User.php` |
| `database/factories/UserFactory.php` | `Modules/Core/database/factories/UserFactory.php` |
| `database/seeders/DatabaseSeeder.php` | `Modules/Core/database/seeders/CoreDatabaseSeeder.php` |
| `database/migrations/0001_01_01_000000_create_users_table.php` | `Modules/Core/database/migrations/` |
| `database/migrations/2025_08_26_100418_add_two_factor_columns_to_users_table.php` | `Modules/Core/database/migrations/` |

### Cambios de namespace:
- `App\Models\User` → `Modules\Core\App\Models\User`
- `Database\Factories\UserFactory` → `Modules\Core\Database\Factories\UserFactory`

### Actualizar referencias globales:
- `config/auth.php`: cambiar provider model a `Modules\Core\App\Models\User`
- `app/Providers/FortifyServiceProvider.php`: actualizar imports

---

## Fase 4: Migrar Módulo Auth

### Archivos a mover:
| Origen | Destino |
|--------|---------|
| `app/Actions/Fortify/CreateNewUser.php` | `Modules/Auth/app/Actions/CreateNewUser.php` |
| `app/Actions/Fortify/ResetUserPassword.php` | `Modules/Auth/app/Actions/ResetUserPassword.php` |
| `app/Actions/Fortify/PasswordValidationRules.php` | `Modules/Auth/app/Actions/PasswordValidationRules.php` |
| `app/Providers/FortifyServiceProvider.php` | `Modules/Auth/app/Providers/FortifyServiceProvider.php` |

### Cambios de namespace:
- `App\Actions\Fortify\*` → `Modules\Auth\App\Actions\*`

### Configurar module.json:
```json
{
  "requires": ["core"]
}
```

### Actualizar bootstrap/providers.php:
- Remover `FortifyServiceProvider` de providers principales
- Se registra automáticamente desde el módulo

---

## Fase 5: Migrar Módulo Settings

### Archivos a mover:
| Origen | Destino |
|--------|---------|
| `app/Http/Controllers/Settings/ProfileController.php` | `Modules/Settings/app/Http/Controllers/ProfileController.php` |
| `app/Http/Controllers/Settings/PasswordController.php` | `Modules/Settings/app/Http/Controllers/PasswordController.php` |
| `app/Http/Controllers/Settings/TwoFactorAuthenticationController.php` | `Modules/Settings/app/Http/Controllers/TwoFactorAuthenticationController.php` |
| `app/Http/Requests/Settings/ProfileUpdateRequest.php` | `Modules/Settings/app/Http/Requests/ProfileUpdateRequest.php` |
| `app/Http/Requests/Settings/PasswordUpdateRequest.php` | `Modules/Settings/app/Http/Requests/PasswordUpdateRequest.php` |
| `app/Http/Requests/Settings/TwoFactorAuthenticationRequest.php` | `Modules/Settings/app/Http/Requests/TwoFactorAuthenticationRequest.php` |
| `app/Http/Requests/Settings/ProfileDeleteRequest.php` | `Modules/Settings/app/Http/Requests/ProfileDeleteRequest.php` |
| `routes/settings.php` | `Modules/Settings/routes/web.php` |

### Cambios de namespace:
- `App\Http\Controllers\Settings\*` → `Modules\Settings\App\Http\Controllers\*`
- `App\Http\Requests\Settings\*` → `Modules\Settings\App\Http\Requests\*`

### Actualizar routes/web.php:
- Remover `require __DIR__.'/settings.php'`

---

## Fase 6: Migrar Módulo Dashboard

### Crear rutas en módulo:
`Modules/Dashboard/routes/web.php`:
```php
use Illuminate\Support\Facades\Route;
use Inertia\Inertia;

Route::middleware(['auth', 'verified'])->group(function () {
    Route::get('/dashboard', fn() => Inertia::render('dashboard'))->name('dashboard');
});
```

### Actualizar routes/web.php principal:
- Remover ruta `/dashboard`
- Mantener solo `/` (welcome)

---

## Fase 7: Configuración Final

### 7.1 Middleware (permanece en app/)
Los middleware globales NO se mueven:
- `app/Http/Middleware/HandleInertiaRequests.php` ✓
- `app/Http/Middleware/HandleAppearance.php` ✓

### 7.2 Archivos que permanecen en app/
- `app/Http/Controllers/Controller.php` (base class)
- Middleware globales

### 7.3 Migraciones de infraestructura (permanecen en database/)
- `0001_01_01_000001_create_cache_table.php`
- `0001_01_01_000002_create_jobs_table.php`

### 7.4 Regenerar Wayfinder
```bash
php artisan wayfinder:generate
```

---

## Fase 8: Verificación

### 8.1 Tests a ejecutar
```bash
php artisan test --compact
```

### 8.2 Verificar rutas
```bash
php artisan route:list
```

### 8.3 Verificar módulos
```bash
php artisan module:list
```

### 8.4 Pruebas manuales
- [ ] Login/registro funciona
- [ ] Dashboard accesible
- [ ] Settings editables
- [ ] 2FA configurable

---

## Estructura Final del Proyecto

```
Modules/
├── Core/
│   ├── app/
│   │   ├── Models/
│   │   │   └── User.php
│   │   └── Providers/
│   │       └── CoreServiceProvider.php
│   ├── database/
│   │   ├── factories/
│   │   │   └── UserFactory.php
│   │   ├── migrations/
│   │   │   ├── 0001_01_01_000000_create_users_table.php
│   │   │   └── 2025_08_26_100418_add_two_factor_columns_to_users_table.php
│   │   └── seeders/
│   │       └── CoreDatabaseSeeder.php
│   └── module.json
├── Auth/
│   ├── app/
│   │   ├── Actions/
│   │   │   ├── CreateNewUser.php
│   │   │   ├── ResetUserPassword.php
│   │   │   └── PasswordValidationRules.php
│   │   └── Providers/
│   │       ├── AuthServiceProvider.php
│   │       └── FortifyServiceProvider.php
│   └── module.json (requires: ["core"])
├── Settings/
│   ├── app/
│   │   ├── Http/
│   │   │   ├── Controllers/
│   │   │   │   ├── ProfileController.php
│   │   │   │   ├── PasswordController.php
│   │   │   │   └── TwoFactorAuthenticationController.php
│   │   │   └── Requests/
│   │   │       ├── ProfileUpdateRequest.php
│   │   │       ├── PasswordUpdateRequest.php
│   │   │       ├── TwoFactorAuthenticationRequest.php
│   │   │       └── ProfileDeleteRequest.php
│   │   └── Providers/
│   │       └── SettingsServiceProvider.php
│   ├── routes/
│   │   └── web.php
│   └── module.json (requires: ["core", "auth"])
└── Dashboard/
    ├── app/
    │   └── Providers/
    │       └── DashboardServiceProvider.php
    ├── routes/
    │   └── web.php
    └── module.json (requires: ["core"])

resources/js/ (SIN CAMBIOS)
├── pages/
│   ├── auth/
│   ├── settings/
│   ├── dashboard.tsx
│   └── welcome.tsx
├── components/
├── layouts/
└── hooks/
```

---

## Archivos Críticos a Modificar

1. `composer.json` - agregar merge-plugin
2. `config/auth.php` - cambiar User model namespace
3. `config/modules.php` - configuración del paquete (nuevo)
4. `bootstrap/providers.php` - remover FortifyServiceProvider
5. `routes/web.php` - simplificar, remover rutas migradas

---

## Rollback

Si algo falla:
1. `composer remove nwidart/laravel-modules`
2. `git checkout .` para restaurar archivos
3. `composer dump-autoload`

# Laravel Modules Package (nwidart/laravel-modules) v12 - LLMs Context

> Comprehensive reference for AI assistants working with Laravel Modules package.

## Overview

Laravel Modules (`nwidart/laravel-modules`) is a package for organizing large Laravel applications through modular architecture. Each module functions as a mini-Laravel application containing controllers, models, views, routes, migrations, and other components.

### Requirements
- **PHP**: 8.2 or higher
- **Laravel**: 12.0

### Version History Highlights
- **v12.0** - Laravel 12 support
- **v11.0** (March 2024) - Laravel 11 support, commands reorganized, PHPUnit 12 compatibility
- **v10.0** (February 2023) - PHP 8.1 minimum, Laravel 10 support

### Support & Community
- **GitHub Issues**: https://github.com/nWidart/laravel-modules/issues
- **Discord**: https://discord.gg/hkF7BRvRZK
- **Maintainer**: David Carr (@dcblogdev)
- **Original Author**: Nicolas Widart

---

## Installation & Setup

### Install via Composer
```bash
composer require nwidart/laravel-modules
```

### Publish Configuration
```bash
# Full publication (config + stubs)
php artisan vendor:publish --provider="Nwidart\Modules\LaravelModulesServiceProvider"

# Config only
php artisan vendor:publish --provider="Nwidart\Modules\LaravelModulesServiceProvider" --tag="config"

# Stubs only
php artisan vendor:publish --provider="Nwidart\Modules\LaravelModulesServiceProvider" --tag="stubs"

# Vite loader (v10.0.3+)
php artisan vendor:publish --provider="Nwidart\Modules\LaravelModulesServiceProvider" --tag="vite"
```

### Autoloading (v11+)
Add merge-plugin to `composer.json` to enable module autoloading:
```json
{
  "extra": {
    "merge-plugin": {
      "include": ["Modules/*/composer.json"]
    }
  }
}
```
Run `composer dump-autoload` after changes.

---

## Module Structure

Generated module structure (`php artisan module:make Blog`):
```
Modules/Blog/
├── app/
│   ├── Http/
│   │   └── Controllers/
│   │       └── BlogController.php
│   ├── Models/
│   └── Providers/
│       ├── BlogServiceProvider.php
│       └── RouteServiceProvider.php
├── config/
│   └── config.php
├── database/
│   ├── factories/
│   ├── migrations/
│   └── seeders/
│       └── BlogDatabaseSeeder.php
├── resources/
│   ├── assets/
│   │   ├── js/
│   │   │   └── app.js
│   │   └── sass/
│   │       └── app.scss
│   └── views/
│       ├── layouts/
│       │   └── master.blade.php
│       └── index.blade.php
├── routes/
│   ├── api.php
│   └── web.php
├── tests/
│   ├── Feature/
│   └── Unit/
├── composer.json
├── module.json
├── package.json
└── vite.config.js
```

### Generated Files by Default
- **BlogController.php**: Empty controller class
- **BlogServiceProvider.php**: Main service provider (registers config, views, translations)
- **RouteServiceProvider.php**: Loads module routes
- **config.php**: Module configuration file
- **BlogDatabaseSeeder.php**: Database seeder class
- **master.blade.php**: Base layout template
- **index.blade.php**: Default view
- **web.php/api.php**: Route files

### module.json Structure
```json
{
  "name": "Blog",
  "alias": "blog",
  "description": "Blog module for posts and comments",
  "keywords": ["blog", "posts"],
  "priority": 0,
  "providers": ["Modules\\Blog\\Providers\\BlogServiceProvider"],
  "files": [],
  "requires": []
}
```

**Fields:**
- `name`: Module display name
- `alias`: Lowercase identifier used in namespaces
- `description`: Module description
- `keywords`: Search/categorization keywords
- `priority`: Load order (higher = loaded first)
- `providers`: Service providers to register
- `files`: Additional PHP files to autoload
- `requires`: Module dependencies (aliases of required modules)

### Creating Multiple Modules
```bash
# Create multiple modules at once
php artisan module:make Blog Shop Users Admin

# All flags apply to all modules
php artisan module:make Blog Shop --api --disabled
```

---

## Artisan Commands

### Module Management

| Command | Description |
|---------|-------------|
| `module:make Blog` | Create new module |
| `module:make Blog User Auth` | Create multiple modules |
| `module:make Blog --plain` | Create module without default resources |
| `module:make Blog --api` | Create API-focused module |
| `module:make Blog --disabled` | Create disabled module |
| `module:list` | List all modules |
| `module:enable Blog` | Enable a module |
| `module:disable Blog` | Disable a module |
| `module:delete Blog` | Delete a module |
| `module:use Blog` | Set module for subsequent commands |
| `module:unuse` | Unset current module |

### Database Commands

| Command | Description |
|---------|-------------|
| `module:migrate Blog` | Run migrations for module |
| `module:migrate-rollback Blog` | Rollback migrations |
| `module:migrate-refresh Blog` | Refresh migrations |
| `module:migrate-reset Blog` | Reset migrations |
| `module:seed Blog` | Run seeders for module |

### Generator Commands

| Command | Options | Description |
|---------|---------|-------------|
| `module:make-controller PostController Blog` | `--plain`, `--api` | Generate controller |
| `module:make-model Post Blog` | `-c`, `-f`, `-m`, `-r`, `-s`, `-a`, `-R`, `-p` | Generate model |
| `module:make-migration create_posts_table Blog` | | Generate migration |
| `module:make-seeder PostSeeder Blog` | | Generate seeder |
| `module:make-factory PostFactory Blog` | | Generate factory |
| `module:make-request CreatePostRequest Blog` | | Generate form request |
| `module:make-resource PostResource Blog` | `--collection` | Generate API resource |
| `module:make-middleware AuthMiddleware Blog` | | Generate middleware |
| `module:make-policy PostPolicy Blog` | | Generate policy |
| `module:make-provider CustomProvider Blog` | | Generate service provider |
| `module:make-command ImportCommand Blog` | | Generate console command |
| `module:make-event PostCreated Blog` | | Generate event |
| `module:make-listener NotifyUsers Blog` | `--event`, `--queued` | Generate listener |
| `module:make-job ProcessPost Blog` | `--sync` | Generate job |
| `module:make-mail WelcomeMail Blog` | | Generate mail |
| `module:make-notification NewPost Blog` | | Generate notification |
| `module:make-rule CustomRule Blog` | | Generate validation rule |
| `module:make-test PostTest Blog` | | Generate test |
| `module:make-view index Blog` | | Generate Blade view |
| `module:make-component Alert Blog` | | Generate component |
| `module:make-enum PostStatus Blog` | | Generate enum |
| `module:make-trait Sluggable Blog` | | Generate trait |
| `module:make-interface PostRepository Blog` | | Generate interface |
| `module:make-service PostService Blog` | | Generate service class |
| `module:make-action PublishPost Blog` | | Generate action class |
| `module:make-observer PostObserver Blog` | | Generate observer |
| `module:make-scope ActiveScope Blog` | | Generate query scope |
| `module:make-cast TitleCast Blog` | | Generate Eloquent cast |
| `module:make-exception PostNotFound Blog` | | Generate exception |

### Model Options (`module:make-model`)
- `-c, --controller`: Create controller
- `-f, --factory`: Create factory
- `-m, --migration`: Create migration
- `-r, --request`: Create form request
- `-s, --seed`: Create seeder
- `-a, --all`: Create all of the above
- `-R, --resource`: Create API resource
- `-p, --policy`: Create policy
- `--fillable`: Specify fillable attributes

### Module Creation Flags (`module:make`)
- `--plain` or `-p`: Generate plain module without default resources
- `--api`: Generate API-focused module structure
- `--disabled` or `-d`: Create module in disabled state

### Listener Options (`module:make-listener`)
- `--event=EventName`: Specify the event class
- `--queued`: Make listener queueable

### Job Options (`module:make-job`)
- `--sync`: Create synchronous job (default is queued)

### Resource Options (`module:make-resource`)
- `--collection`: Create resource collection

### Controller Options (`module:make-controller`)
- `--plain` or `-p`: Create plain controller without methods
- `--api`: Create API controller with resource methods

### Publishing Commands

| Command | Description |
|---------|-------------|
| `module:publish-migration Blog` | Publish migrations |
| `module:publish-config Blog` | Publish configuration |
| `module:publish-translation Blog` | Publish translations |

### Utility Commands

| Command | Description |
|---------|-------------|
| `module:dump Blog` | Run composer dump-autoload |
| `module:composer-update Blog` | Update module composer.json |
| `module:clear-compiled` | Clear compiled modules cache |
| `module:update Blog` | Update module dependencies |
| `module:lang Blog` | Check missing language keys |
| `module:show-model Blog` | Show model attributes |

---

## Facade Methods (Module::)

### Retrieval
```php
Module::all();                    // Get all modules
Module::find('Blog');             // Find module by name
Module::get('Blog');              // Alias for find()
Module::findOrFail('Blog');       // Find or throw ModuleNotFoundException
Module::getCached();              // Get cached modules
Module::getOrdered();             // Get modules by priority
Module::scan();                   // Scan and discover modules
Module::toCollection();           // Get as collection
Module::count();                  // Count modules
```

### Status
```php
Module::has('Blog');              // Check if module exists
Module::allEnabled();             // Get all enabled modules
Module::allDisabled();            // Get all disabled modules
Module::isEnabled('Blog');        // Check if enabled
Module::isDisabled('Blog');       // Check if disabled
Module::getByStatus(1);           // Get by status (1=enabled, 0=disabled)
```

### Management
```php
Module::enable('Blog');           // Enable module
Module::disable('Blog');          // Disable module
Module::delete('Blog');           // Delete module
Module::update('Blog');           // Update module
Module::install('vendor/name');   // Install module
```

### Paths
```php
Module::getPath();                // Get modules root path
Module::getModulePath('Blog');    // Get specific module path
Module::getAppPath();             // Get module app directory
Module::assetPath('Blog');        // Get assets path
Module::asset('blog:path');       // Generate asset URL
Module::getAssetsPath();          // Get all assets path
Module::getScanPaths();           // Get scan paths
```

### Configuration
```php
Module::config('key');            // Get package config
Module::getUsedStoragePath();     // Get storage path
Module::getUsedNow();             // Get currently used module
Module::setUsed('Blog');          // Set module for CLI session
```

### Registration
```php
Module::register();               // Register all modules
Module::boot();                   // Boot all modules
Module::collections();            // Get enabled as collection
```

### Advanced
```php
Module::getRequirements('Blog');  // Get module dependencies
Module::macro('name', callable);  // Add custom macro
```

---

## Module Instance Methods

```php
$module = Module::find('Blog');

// Names
$module->getName();               // "Blog"
$module->getLowerName();          // "blog"
$module->getStudlyName();         // "Blog"
$module->getSnakeName();          // "blog"

// Metadata
$module->getDescription();        // Module description
$module->getPriority();           // Priority value
$module->get('key');              // Get from module.json
$module->getComposerAttr('name'); // Get from composer.json
$module->getRequires();           // Get module dependencies

// Paths
$module->getPath();               // Module directory path
$module->getExtraPath('Assets');  // Subdirectory path

// Status
$module->isEnabled();             // Check if enabled
$module->isDisabled();            // Check if disabled
$module->isStatus(true);          // Check specific status
$module->enable();                // Enable
$module->disable();               // Disable
$module->setActive(true);         // Set status

// Destructive
$module->delete();                // Delete module
```

---

## Helper Functions

```php
// Get module path
module_path('Blog');
// Returns: /path/to/project/Modules/Blog

// Get path to file within module
module_path('Blog', 'Http/Controllers/BlogController.php');
// Returns: /path/to/project/Modules/Blog/Http/Controllers/BlogController.php

// Common usage patterns
module_path('Blog', 'config/config.php');
module_path('Blog', 'resources/views');
module_path('Blog', 'database/migrations');
module_path('Blog', 'routes/web.php');
```

### Path Reference Table
| Resource | Path from Module Root |
|----------|----------------------|
| Controllers | `app/Http/Controllers/` |
| Models | `app/Models/` |
| Providers | `app/Providers/` |
| Middleware | `app/Http/Middleware/` |
| Requests | `app/Http/Requests/` |
| Events | `app/Events/` |
| Listeners | `app/Listeners/` |
| Jobs | `app/Jobs/` |
| Policies | `app/Policies/` |
| Services | `app/Services/` |
| Repositories | `app/Repositories/` |
| Config | `config/` |
| Migrations | `database/migrations/` |
| Seeders | `database/seeders/` |
| Factories | `database/factories/` |
| Views | `resources/views/` |
| Assets | `resources/assets/` |
| Lang | `lang/` |
| Routes | `routes/` |
| Tests | `tests/` |

---

## Custom Namespaces

Modules automatically register namespaces for views, translations, and config:

```php
// Views
view('blog::index');
view('blog::partials.sidebar');
view('blog::layouts.master');

// Translations
Lang::get('blog::group.name');
__('blog::messages.welcome');
@trans('blog::group.name')

// Configuration
Config::get('blog.name');
config('blog.settings.option');
```

### PHP Class Namespaces (v11+/v12)
```php
// Controllers
namespace Modules\Blog\App\Http\Controllers;

// Models
namespace Modules\Blog\App\Models;

// Providers
namespace Modules\Blog\App\Providers;

// Middleware
namespace Modules\Blog\App\Http\Middleware;

// Requests
namespace Modules\Blog\App\Http\Requests;

// Events
namespace Modules\Blog\App\Events;

// Listeners
namespace Modules\Blog\App\Listeners;

// Jobs
namespace Modules\Blog\App\Jobs;

// Services
namespace Modules\Blog\App\Services;

// Factories
namespace Modules\Blog\Database\Factories;

// Seeders
namespace Modules\Blog\Database\Seeders;
```

### Importing Classes from Other Modules
```php
// In any file, import from another module
use Modules\Users\App\Models\User;
use Modules\Shop\App\Services\CartService;
use Modules\Notifications\App\Events\UserNotified;
```

---

## Configuration Options

Key options in `config/modules.php`:

### Module Paths
```php
'paths' => [
    'modules' => base_path('Modules'),
    'assets' => public_path('modules'),
    'migration' => base_path('database/migrations'),
],
```

### Custom Scan Paths
```php
'scan' => [
    'enabled' => true,
    'paths' => [
        base_path('ModulesCms'),
        base_path('ModulesERP'),
    ],
],
```

### Generator Configuration
```php
'generator' => [
    // Always generated (generate: true by default)
    'config' => ['path' => 'config', 'generate' => true],
    'controller' => ['path' => 'app/Http/Controllers', 'generate' => true],
    'provider' => ['path' => 'app/Providers', 'generate' => true],
    'views' => ['path' => 'resources/views', 'generate' => true],
    'routes' => ['path' => 'routes', 'generate' => true],

    // Optional (generate: false by default)
    'model' => ['path' => 'app/Models', 'generate' => false],
    'command' => ['path' => 'app/Console', 'generate' => false],
    'migration' => ['path' => 'database/migrations', 'generate' => false],
    'seeder' => ['path' => 'database/seeders', 'generate' => false],
    'factory' => ['path' => 'database/factories', 'generate' => false],
    'middleware' => ['path' => 'app/Http/Middleware', 'generate' => false],
    'request' => ['path' => 'app/Http/Requests', 'generate' => false],
    'resource' => ['path' => 'app/Transformers', 'generate' => false],
    'event' => ['path' => 'app/Events', 'generate' => false],
    'listener' => ['path' => 'app/Listeners', 'generate' => false],
    'policy' => ['path' => 'app/Policies', 'generate' => false],
    'rule' => ['path' => 'app/Rules', 'generate' => false],
    'job' => ['path' => 'app/Jobs', 'generate' => false],
    'mail' => ['path' => 'app/Emails', 'generate' => false],
    'notification' => ['path' => 'app/Notifications', 'generate' => false],
    'repository' => ['path' => 'app/Repositories', 'generate' => false],
    'service' => ['path' => 'app/Services', 'generate' => false],
    'test' => ['path' => 'tests/Unit', 'generate' => false],
    'test-feature' => ['path' => 'tests/Feature', 'generate' => false],
    'lang' => ['path' => 'lang', 'generate' => false],
    'component' => ['path' => 'app/View/Components', 'generate' => false],
    'component-view' => ['path' => 'resources/views/components', 'generate' => false],
],
```

### Composer Settings
```php
'composer' => [
    'vendor' => 'nwidart',
    'author' => [
        'name' => 'Nicolas Widart',
        'email' => 'n.widart@gmail.com',
    ],
    'composer-output' => false,  // Show composer output
],
```

### Stubs
```php
'stubs' => [
    'enabled' => true,
    'path' => base_path('stubs/nwidart-stubs'),
    'files' => [
        'routes/web' => 'routes/web.php',
        'routes/api' => 'routes/api.php',
        'scaffold/config' => 'config/config.php',
        'views/index' => 'resources/views/index.blade.php',
        'views/master' => 'resources/views/layouts/master.blade.php',
        'composer' => 'composer.json',
        'module' => 'module.json',
        'package' => 'package.json',
        'vite' => 'vite.config.js',
    ],
    'replacements' => [
        // Available placeholders in stubs
        'LOWER_NAME',           // blog
        'STUDLY_NAME',          // Blog
        'MODULE_NAMESPACE',     // Modules\Blog
        'CONTROLLER_NAMESPACE', // Modules\Blog\Http\Controllers
        'PROVIDER_NAMESPACE',   // Modules\Blog\Providers
        'VENDOR',               // nwidart
        'AUTHOR_NAME',          // Author name
        'AUTHOR_EMAIL',         // Author email
    ],
    'gitkeep' => true,          // Create .gitkeep in directories
],
```

### Activators (Module Status Storage)
```php
'activators' => [
    'file' => [
        'class' => \Nwidart\Modules\Activators\FileActivator::class,
        'statuses-file' => base_path('modules_statuses.json'),
    ],
],
'activator' => 'file',
```

---

## Asset Compilation (Vite)

### Main vite.config.js Approach
```javascript
import { defineConfig } from 'vite';
import laravel from 'laravel-vite-plugin';
import collectModuleAssetsPaths from './vite-module-loader.js';

async function getConfig() {
    const paths = ['resources/css/app.css', 'resources/js/app.js'];
    const allPaths = await collectModuleAssetsPaths(paths, 'Modules');

    return defineConfig({
        plugins: [laravel({ input: allPaths, refresh: true })]
    });
}

export default getConfig();
```

### Rendering Assets
```blade
{{-- All module assets --}}
@vite(\Nwidart\Modules\Module::getAssets())

{{-- Module-specific using helper --}}
{{ module_vite('build-blog', 'resources/assets/sass/app.scss') }}

{{-- Multiple assets --}}
{{ module_vite('build-blog', ['resources/assets/js/app.js', 'resources/assets/sass/app.scss']) }}
```

### Module-Level vite.config.js
```javascript
// Modules/Blog/vite.config.js
import { defineConfig } from 'vite';
import laravel from 'laravel-vite-plugin';

export default defineConfig({
    build: {
        outDir: '../../public/build-blog',
        emptyOutDir: true,
        manifest: true,
    },
    plugins: [
        laravel({
            publicDirectory: '../../public',
            buildDirectory: 'build-blog',
            input: [
                __dirname + '/resources/assets/sass/app.scss',
                __dirname + '/resources/assets/js/app.js',
            ],
            refresh: true,
        }),
    ],
});
```

### Running Module Vite
```bash
# From module directory
cd Modules/Blog && npm run dev

# Or build all from root
npm run build
```

---

## Console Commands in Modules

### Creating Commands
```bash
php artisan module:make-command ImportTicketsCommand Tickets
```

### Registering Commands
In module service provider's `boot()` method:
```php
$this->commands([
    \Modules\Tickets\Console\ImportTicketsCommand::class,
]);
```

### Scheduling Commands
```php
use Illuminate\Console\Scheduling\Schedule;

public function boot()
{
    $this->app->booted(function () {
        $schedule = $this->app->make(Schedule::class);
        $schedule->command('tickets:import')->everyMinute();
    });
}
```

---

## Module Events

### Available Events
```php
ModuleEvent::BOOT        // Module initialized
ModuleEvent::REGISTER    // Module registered
ModuleEvent::ENABLING    // Before enabling
ModuleEvent::ENABLED     // After enabling
ModuleEvent::DISABLING   // Before disabling
ModuleEvent::DISABLED    // After disabling
ModuleEvent::CREATING    // Before creation
ModuleEvent::CREATED     // After creation
ModuleEvent::DELETING    // Before deletion
ModuleEvent::DELETED     // After deletion
ModuleEvent::USED        // Module used
ModuleEvent::UNUSED      // Module unused
```

### Registering Events
```php
// Method 1: Direct registration
$this->app['events']->listen(BlogPostWasUpdated::class, NotifyAdmin::class);

// Method 2: EventServiceProvider
protected $listen = [
    BlogPostWasUpdated::class => [NotifyAdmin::class],
];
```

### Generating Events/Listeners
```bash
php artisan module:make-event BlogPostWasUpdated Blog
php artisan module:make-listener NotifyAdmin Blog
```

---

## Testing Modules

### PHPUnit Configuration
Add to `phpunit.xml`:
```xml
<testsuites>
    <testsuite name="Modules">
        <directory suffix="Test.php">./Modules/*/tests/Feature</directory>
        <directory suffix="Test.php">./Modules/*/tests/Unit</directory>
    </testsuite>
</testsuites>
```

### Running Tests
```bash
# All tests
vendor/bin/phpunit

# Filter by module
vendor/bin/phpunit --filter 'contacts'

# Single test
vendor/bin/phpunit --filter 'can_delete_contact'
```

### PestPHP Support
```php
uses(Tests\TestCase::class);

it('can create a post', function () {
    // test code
});
```

---

## Translations

### Array Translations
File: `Modules/Blog/lang/en/messages.php`
```php
return ['welcome' => 'Welcome to the blog'];
```
Usage: `__('blog::messages.welcome')`

### JSON Translations
File: `Modules/Blog/lang/fr.json`
```json
{"Name": "Nom", "Subject": "Sujette"}
```
Usage: `__('Name')` (with French locale)

### Service Provider Setup
```php
// Array translations
$this->loadTranslationsFrom(module_path('Blog', 'lang'), 'blog');

// JSON translations
$this->loadJsonTranslationsFrom(module_path('Blog', 'lang'));
```

---

## Registering Module Resources

In your module's service provider `register()` or `boot()` method:

### Configuration
```php
// Publish config
$this->publishes([
    __DIR__.'/../config/config.php' => config_path('blog.php'),
], 'config');

// Merge with app config
$this->mergeConfigFrom(__DIR__.'/../config/config.php', 'blog');
```

### Views
```php
$sourcePath = __DIR__.'/../resources/views';
$viewPath = resource_path('views/modules/blog');

// Publish views
$this->publishes([$sourcePath => $viewPath], 'views');

// Load views with namespace
$this->loadViewsFrom($sourcePath, 'blog');
```

### Translations with Fallback
```php
$langPath = resource_path('lang/modules/blog');

if (is_dir($langPath)) {
    $this->loadTranslationsFrom($langPath, 'blog');
} else {
    $this->loadTranslationsFrom(__DIR__.'/../lang', 'blog');
}
```

### Factories
```php
use Illuminate\Database\Eloquent\Factory;

$this->app->singleton(Factory::class, function () {
    return Factory::construct(__DIR__ . '/database/factories');
});
```

---

## Publishing Modules

### Module composer.json
```json
{
  "name": "vendor/blog-module",
  "type": "laravel-module",
  "require": {},
  "extra": {
    "module-dir": "Custom"
  }
}
```

### Steps
1. Set `"type": "laravel-module"` in composer.json
2. Push to Git repository
3. Submit to Packagist
4. Install via `composer require vendor/blog-module`

### Post-Installation
```bash
php artisan module:enable Blog
php artisan module:migrate Blog
php artisan module:seed Blog
```

---

## Livewire Integration

### Manual Registration
```php
// In module service provider
public function boot()
{
    Livewire::component('contacts::add', Add::class);
}
```

Usage: `<livewire:contacts::add />`

### Using laravel-modules-livewire Package
```bash
composer require mhmiton/laravel-modules-livewire

php artisan module:make-livewire Pages/AboutPage Core
```

---

## Lumen Support

### Setup
```bash
mkdir config
cp vendor/nwidart/laravel-modules/config/config.php config/modules.php
```

### bootstrap/app.php
```php
$app->bind('path.public', fn() => __DIR__ . 'public/');
$app->configure('modules');
$app->register(\Nwidart\Modules\LumenModulesServiceProvider::class);
```

---

## Best Practices

1. **Use CamelCase for module names**: `SerialCode` not `SERIALCODE`
2. **Run migrations per module**: `module:migrate ModuleName`
3. **Use namespaced resources**: `view('blog::index')`, `__('blog::key')`
4. **Register commands in service provider**: Use `$this->commands([])`
5. **Keep modules independent**: Minimize cross-module dependencies
6. **Use module.json priority**: Control load order for dependent modules
7. **Test within modules**: Organize tests in `Modules/*/tests/`

---

## Common Use Cases & Solutions

### Creating a Complete CRUD Module
```bash
# Create module with all resources
php artisan module:make Blog

# Generate model with everything
php artisan module:make-model Post Blog -a
# Creates: Model, Migration, Factory, Seeder, Controller, Request, Policy

# Or step by step
php artisan module:make-model Post Blog -m -f
php artisan module:make-controller PostController Blog --api
php artisan module:make-request StorePostRequest Blog
php artisan module:make-request UpdatePostRequest Blog
php artisan module:make-resource PostResource Blog
```

### Setting Up Module Routes
```php
// Modules/Blog/routes/web.php
use Modules\Blog\App\Http\Controllers\PostController;

Route::prefix('blog')->group(function () {
    Route::resource('posts', PostController::class);
});

// Modules/Blog/routes/api.php
Route::prefix('v1/blog')->group(function () {
    Route::apiResource('posts', PostController::class);
});
```

### Cross-Module Communication
```php
// In Module A, using Module B's model
use Modules\Users\App\Models\User;

// Check if module exists before using
if (Module::has('Users') && Module::isEnabled('Users')) {
    $users = User::all();
}

// Set module dependency in module.json
{
    "requires": ["users"]
}
```

### Module-Specific Middleware
```bash
php artisan module:make-middleware CheckBlogAccess Blog
```

```php
// Register in RouteServiceProvider or routes file
Route::middleware(['blog.access'])->group(function () {
    // routes
});

// Register middleware alias in BlogServiceProvider
public function boot()
{
    $this->app['router']->aliasMiddleware('blog.access',
        \Modules\Blog\App\Http\Middleware\CheckBlogAccess::class);
}
```

### Module Configuration Access
```php
// Modules/Blog/config/config.php
return [
    'name' => 'Blog',
    'posts_per_page' => 10,
    'allow_comments' => true,
];

// Access in code
config('blog.posts_per_page');  // 10
config('blog.allow_comments');  // true
```

### Module Events & Listeners
```bash
# Create event
php artisan module:make-event PostPublished Blog

# Create listener
php artisan module:make-listener SendNotification Blog --event=PostPublished
```

```php
// Modules/Blog/app/Events/PostPublished.php
class PostPublished
{
    use Dispatchable, InteractsWithSockets, SerializesModels;

    public function __construct(public Post $post) {}
}

// Dispatch event
PostPublished::dispatch($post);
```

### Module Jobs & Queues
```bash
php artisan module:make-job ProcessPost Blog
```

```php
// Dispatch job
ProcessPost::dispatch($post);

// With delay
ProcessPost::dispatch($post)->delay(now()->addMinutes(5));
```

### Module Eloquent Models
```php
// Modules/Blog/app/Models/Post.php
namespace Modules\Blog\App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Modules\Blog\Database\Factories\PostFactory;

class Post extends Model
{
    use HasFactory;

    protected $fillable = ['title', 'content', 'published_at'];

    protected $casts = [
        'published_at' => 'datetime',
    ];

    protected static function newFactory()
    {
        return PostFactory::new();
    }
}
```

### Module Factories
```php
// Modules/Blog/database/factories/PostFactory.php
namespace Modules\Blog\Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Modules\Blog\App\Models\Post;

class PostFactory extends Factory
{
    protected $model = Post::class;

    public function definition(): array
    {
        return [
            'title' => fake()->sentence(),
            'content' => fake()->paragraphs(3, true),
            'published_at' => fake()->dateTimeBetween('-1 year', 'now'),
        ];
    }
}
```

### Module Service Provider Complete Example
```php
// Modules/Blog/app/Providers/BlogServiceProvider.php
namespace Modules\Blog\App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Blade;

class BlogServiceProvider extends ServiceProvider
{
    protected string $moduleName = 'Blog';
    protected string $moduleNameLower = 'blog';

    public function boot(): void
    {
        $this->registerCommands();
        $this->registerCommandSchedules();
        $this->registerTranslations();
        $this->registerConfig();
        $this->registerViews();
        $this->loadMigrationsFrom(module_path($this->moduleName, 'database/migrations'));
    }

    public function register(): void
    {
        $this->app->register(RouteServiceProvider::class);
    }

    protected function registerCommands(): void
    {
        $this->commands([
            // \Modules\Blog\App\Console\MyCommand::class,
        ]);
    }

    protected function registerCommandSchedules(): void
    {
        // $this->app->booted(function () {
        //     $schedule = $this->app->make(Schedule::class);
        //     $schedule->command('inspire')->hourly();
        // });
    }

    protected function registerTranslations(): void
    {
        $langPath = resource_path('lang/modules/' . $this->moduleNameLower);
        if (is_dir($langPath)) {
            $this->loadTranslationsFrom($langPath, $this->moduleNameLower);
            $this->loadJsonTranslationsFrom($langPath);
        } else {
            $this->loadTranslationsFrom(module_path($this->moduleName, 'lang'), $this->moduleNameLower);
            $this->loadJsonTranslationsFrom(module_path($this->moduleName, 'lang'));
        }
    }

    protected function registerConfig(): void
    {
        $this->publishes([
            module_path($this->moduleName, 'config/config.php') => config_path($this->moduleNameLower . '.php'),
        ], 'config');
        $this->mergeConfigFrom(module_path($this->moduleName, 'config/config.php'), $this->moduleNameLower);
    }

    protected function registerViews(): void
    {
        $viewPath = resource_path('views/modules/' . $this->moduleNameLower);
        $sourcePath = module_path($this->moduleName, 'resources/views');

        $this->publishes([$sourcePath => $viewPath], ['views', $this->moduleNameLower . '-views']);
        $this->loadViewsFrom(array_merge($this->getPublishableViewPaths(), [$sourcePath]), $this->moduleNameLower);

        Blade::componentNamespace('Modules\\' . $this->moduleName . '\\App\\View\\Components', $this->moduleNameLower);
    }

    private function getPublishableViewPaths(): array
    {
        $paths = [];
        foreach (config('view.paths') as $path) {
            if (is_dir($path . '/modules/' . $this->moduleNameLower)) {
                $paths[] = $path . '/modules/' . $this->moduleNameLower;
            }
        }
        return $paths;
    }
}
```

### Using Module in Tests
```php
// Modules/Blog/tests/Feature/PostTest.php
namespace Modules\Blog\Tests\Feature;

use Tests\TestCase;
use Modules\Blog\App\Models\Post;
use Illuminate\Foundation\Testing\RefreshDatabase;

class PostTest extends TestCase
{
    use RefreshDatabase;

    public function test_can_list_posts(): void
    {
        Post::factory()->count(3)->create();

        $response = $this->getJson('/api/v1/blog/posts');

        $response->assertOk()
            ->assertJsonCount(3, 'data');
    }

    public function test_can_create_post(): void
    {
        $response = $this->postJson('/api/v1/blog/posts', [
            'title' => 'Test Post',
            'content' => 'Test content',
        ]);

        $response->assertCreated();
        $this->assertDatabaseHas('posts', ['title' => 'Test Post']);
    }
}
```

### Disabling/Enabling Modules Programmatically
```php
use Nwidart\Modules\Facades\Module;

// Disable module
Module::find('Blog')->disable();

// Enable module
Module::find('Blog')->enable();

// Check before using
if (Module::isEnabled('Blog')) {
    // Use blog functionality
}

// Get all enabled modules
$enabledModules = Module::allEnabled();
```

### Module Assets in Blade
```blade
{{-- In Modules/Blog/resources/views/layouts/master.blade.php --}}
<!DOCTYPE html>
<html>
<head>
    {{ module_vite('build-blog', 'resources/assets/sass/app.scss') }}
</head>
<body>
    @yield('content')

    {{ module_vite('build-blog', 'resources/assets/js/app.js') }}
</body>
</html>

{{-- In Modules/Blog/resources/views/index.blade.php --}}
@extends('blog::layouts.master')

@section('content')
    <h1>{{ __('blog::messages.welcome') }}</h1>
@endsection
```

---

## Common Issues

### Module not found
- Check if module is enabled: `php artisan module:list`
- Enable with: `php artisan module:enable ModuleName`

### Autoload errors
- Run: `composer dump-autoload`
- Verify merge-plugin in composer.json

### Vite manifest error
- Run: `npm run build` or `npm run dev`

### Command not found
- Register command in service provider's `boot()` method
- Clear cache: `php artisan module:clear-compiled`

---

## Third-Party Integrations

### Dcblogdev's Module Generator
A package for creating modules from customizable templates.

```bash
# Installation
composer require dcblogdev/laravel-module-generator
php artisan vendor:publish --provider="Dcblogdev\ModuleGenerator\ModuleGeneratorServiceProvider"

# Usage - Interactive
php artisan module:build

# Usage - Direct
php artisan module:build Contacts "Breeze - CRUD API only"

# After creation
php artisan module:enable ModuleName
composer dump-autoload
```

**Built-in Templates:**
- "Breeze - Blade - CRUD Web & API"
- "Breeze - Blade - CRUD Web only"
- "Breeze - Blade - CRUD API only"

**Placeholders:** `{Module}`, `{module}`, `{module_}`, `{module-}`, `{Model}`, `{model}`, `{module_plural}`

### Spatie Laravel Permission Integration
Add a `module` column to permissions table to organize permissions by module:
```php
// Create permissions with module identifier
Permission::create([
    'name' => 'view posts',
    'module' => 'blog',
    'guard_name' => 'web'
]);

// Usage remains standard
$user->can('view posts');
```

### Filament Integration
Use the `filament-modules` package for admin panel integration with modules.

---

## Upgrade Guide (v10 → v11 → v12)

### Breaking Changes
1. **Composer Merge Plugin Required** (v11+)
   - Enable wikimedia/merge-plugin in composer.json

2. **Autoloading Changes** (v11+)
   - Remove `"Modules\\": "modules/"` from main composer.json
   - Each module handles its own autoloading

3. **New Directory Structure** (v11+)
   - Modules now have `app/` folder at root level

4. **Method Renames** (v6+)
   - `enabled()` → `isEnabled()`
   - `disabled()` → `isDisabled()`

### Migration Steps
```bash
# 1. Republish config
php artisan vendor:publish --provider="Nwidart\Modules\LaravelModulesServiceProvider" --tag="config"

# 2. Update module autoloading
php artisan module:composer-update

# 3. Regenerate autoloader
composer dump-autoload
```

---

## Links

- **GitHub**: https://github.com/nWidart/laravel-modules
- **Documentation**: https://laravelmodules.com/docs/12
- **Discord**: https://discord.gg/hkF7BRvRZK
- **Book**: https://modularlaravel.com
- **Changelog**: https://github.com/nWidart/laravel-modules/blob/master/CHANGELOG.md

<?php

use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__.'/../routes/web.php',
        api: __DIR__.'/../routes/api.php',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware): void {
        // تسجيل middleware المخصص
        $middleware->alias([
            'role' => \Spatie\Permission\Middleware\RoleMiddleware::class,
            'permission' => \Spatie\Permission\Middleware\PermissionMiddleware::class,
            'role_or_permission' => \Spatie\Permission\Middleware\RoleOrPermissionMiddleware::class,
            
            // Legacy/Custom Middleware (Keep if needed, remove if obsolete)
            'admin' => \App\Http\Middleware\AdminMiddleware::class,
            'is.active' => \App\Http\Middleware\IsActiveMiddleware::class,
            'prevent.user.deletion' => \App\Http\Middleware\PreventUserDeletionWithData::class,
        ]);
    })
    ->withProviders()
    ->withExceptions(function (Exceptions $exceptions): void {
        //
    })
    ->create();

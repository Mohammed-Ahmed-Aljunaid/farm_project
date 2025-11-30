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
            'admin' => \App\Http\Middleware\AdminMiddleware::class,
            'consultant' => \App\Http\Middleware\ConsultantMiddleware::class,
            'farmer' => \App\Http\Middleware\FarmerMiddleware::class,
            'user' => \App\Http\Middleware\UserMiddleware::class,
            'role' => \App\Http\Middleware\RoleMiddleware::class,
            'owner' => \App\Http\Middleware\OwnerMiddleware::class,
            'consultant.owner' => \App\Http\Middleware\ConsultantOwnerMiddleware::class,
            'is.active' => \App\Http\Middleware\IsActiveMiddleware::class,
        ]);
    })
    ->withExceptions(function (Exceptions $exceptions): void {
        //
    })->create();

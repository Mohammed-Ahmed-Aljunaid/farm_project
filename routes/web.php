<?php
// routes/web.php
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes - Vue SPA
|--------------------------------------------------------------------------
|
| جميع المسارات توجه إلى Vue SPA
| المصادقة والـ API يتم التعامل معها في api.php
|
*/


// Catch-all route - توجيه جميع المسارات إلى Vue app
Route::get('/{any}', function () {
    return view('app');
})->where('any', '.*');

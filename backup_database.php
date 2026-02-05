<?php
/**
 * Database Backup Script
 * يقوم بعمل نسخة احتياطية من قاعدة البيانات مع ترميز UTF-8 للحفاظ على النصوص العربية
 */

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

echo "🔄 بدء عملية النسخ الاحتياطي...\n";

$database = env('DB_DATABASE', 'farmer_db');
$backupFile = __DIR__ . '/database/backups/fram_database.sql';

// فتح الملف للكتابة مع ترميز UTF-8
$handle = fopen($backupFile, 'w');
if (!$handle) {
    die("❌ فشل في فتح الملف للكتابة\n");
}

// كتابة header مع ترميز UTF-8
$header = "-- MySQL dump\n";
$header .= "-- Database: {$database}\n";
$header .= "-- Generated on: " . date('Y-m-d H:i:s') . "\n";
$header .= "-- UTF-8 Encoding for Arabic support\n\n";
$header .= "SET NAMES utf8mb4;\n";
$header .= "SET CHARACTER SET utf8mb4;\n";
$header .= "SET FOREIGN_KEY_CHECKS = 0;\n\n";
fwrite($handle, $header);

// الحصول على جميع الجداول
$tables = DB::select('SHOW TABLES');
$tableKey = 'Tables_in_' . $database;

echo "📊 جاري نسخ " . count($tables) . " جدول...\n";

foreach ($tables as $table) {
    // التعامل مع الناتج كـ array
    $tableArray = (array)$table;
    $tableName = reset($tableArray); // الحصول على أول قيمة
    echo "  📋 نسخ جدول: {$tableName}\n";
    
    // حذف الجدول القديم إذا كان موجوداً
    fwrite($handle, "\n-- Table: {$tableName}\n");
    fwrite($handle, "DROP TABLE IF EXISTS `{$tableName}`;\n\n");
    
    // الحصول على بنية الجدول (CREATE TABLE)
    $createTable = DB::select("SHOW CREATE TABLE `{$tableName}`");
    $createStatement = $createTable[0]->{'Create Table'};
    fwrite($handle, $createStatement . ";\n\n");
    
    // الحصول على البيانات
    $rows = DB::table($tableName)->get();
    
    if ($rows->count() > 0) {
        fwrite($handle, "-- Data for table `{$tableName}`\n");
        
        foreach ($rows as $row) {
            $values = [];
            foreach ((array)$row as $value) {
                if (is_null($value)) {
                    $values[] = 'NULL';
                } else {
                    // تنظيف القيمة والتأكد من ترميز UTF-8
                    $escapedValue = addslashes($value);
                    $values[] = "'{$escapedValue}'";
                }
            }
            
            $columns = array_keys((array)$row);
            $columnsStr = '`' . implode('`, `', $columns) . '`';
            $valuesStr = implode(', ', $values);
            
            fwrite($handle, "INSERT INTO `{$tableName}` ({$columnsStr}) VALUES ({$valuesStr});\n");
        }
        
        fwrite($handle, "\n");
    }
}

// footer
$footer = "\nSET FOREIGN_KEY_CHECKS = 1;\n";
fwrite($handle, $footer);

fclose($handle);

$fileSize = filesize($backupFile);
$fileSizeKB = round($fileSize / 1024, 2);

echo "\n✅ تم إنشاء النسخة الاحتياطية بنجاح!\n";
echo "📁 الموقع: {$backupFile}\n";
echo "📦 الحجم: {$fileSizeKB} KB\n";
echo "🎉 جاهز للرفع على GitHub!\n";

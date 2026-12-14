<?php
$config = require __DIR__ . '/config.php';
$db = $config['db'];

Flight::set('flight.views.path', __DIR__ . '/../views');

// Flight::db() renvoie l'instance PDO
Flight::register('db', 'PDO', [
    "mysql:host={$db['host']};dbname={$db['name']};charset=utf8mb4",
    $db['user'],
    $db['pass'],
    [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ],
]);

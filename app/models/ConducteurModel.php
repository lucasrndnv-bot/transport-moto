<?php
use app\controllers\ConducteurController;

Flight::route('GET /', function () {
    echo 'Accueil OK';
});

Flight::route('GET /conducteurs', [ConducteurController::class, 'index']);
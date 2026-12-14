<?php
// Correction : le préfixe PSR-4 est "App\" (majuscule), pas "app\".
// Sous Linux l'autoload est sensible à la casse.
use App\controllers\ConducteurController;

Flight::route('GET /', function () {
    echo 'Accueil OK — <a href="/conducteurs">Conducteurs</a>';
});

Flight::route('GET /conducteurs', [ConducteurController::class, 'index']);

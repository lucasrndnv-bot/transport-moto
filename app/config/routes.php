<?php
use App\controllers\ConducteurController;

Flight::route('GET /conducteurs', [ConducteurController::class, 'index']);
<?php
namespace App\controllers;

use App\models\ConducteurModel;
use Flight;

class ConducteurController
{
    public function index(): void
    {
        $model = new ConducteurModel(Flight::db());
        Flight::render('conducteurs', ['conducteurs' => $model->all()]);
    }
}

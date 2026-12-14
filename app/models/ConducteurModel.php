<?php
namespace App\models;

use PDO;

class ConducteurModel
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function all(): array
    {
        return $this->db->query('SELECT id_c, nom FROM conducteur ORDER BY nom')->fetchAll();
    }
}

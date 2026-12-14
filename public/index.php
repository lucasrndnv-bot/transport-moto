
<?php
require __DIR__ . '/../vendor/autoload.php';

require __DIR__ . '/../app/config/services.php';
require __DIR__ . '/../app/config/routes.php';

Flight::set('flight.debug', true);

Flight::start();
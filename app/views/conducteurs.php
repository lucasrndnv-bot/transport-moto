<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <title>Livreurs</title>
</head>
<body>
<h1>Livreurs</h1>
<ul>
<?php foreach ($conducteurs as $c): ?>
    <li><?= htmlspecialchars($c['nom']) ?></li>
<?php endforeach; ?>
</ul>
</body>
</html>
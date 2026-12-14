<!-- app/views/conducteurs.php -->
<h1>Conducteurs</h1>
<ul>
<?php foreach ($conducteurs as $c): ?>
    <li><?= htmlspecialchars($c['nom']) ?></li>
<?php endforeach; ?>
</ul>
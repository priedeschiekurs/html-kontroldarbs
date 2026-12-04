<?php
require_once 'data.php';
require_once 'functions.php';

$kludas = [];
$vards = '';
$epasts = '';
$izveletaisKurss = '';
$skaits = '1';
$rezultats = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $vards = trim($_POST['vards'] ?? '');
    $epasts = trim($_POST['epasts'] ?? '');
    $izveletaisKurss = $_POST['kurss'] ?? '';
    $skaits = trim($_POST['skaits'] ?? '');

    if ($vards === '') {
        $kludas['vards'] = 'Vārds nedrīkst būt tukšs.';
    }

    if ($epasts === '' || !filter_var($epasts, FILTER_VALIDATE_EMAIL)) {
        $kludas['epasts'] = 'Lūdzu, ievadiet derīgu e-pasta adresi.';
    }

    if (!array_key_exists($izveletaisKurss, $kursi)) {
        $kludas['kurss'] = 'Lūdzu, izvēlieties kursu no saraksta.';
    }

    // Pārbauda, vai skaits ir vesels skaitlis no 1 līdz 5 (noraida arī 0, 6 un decimālskaitļus kā 2.5 vai 2,5)
    if (filter_var($skaits, FILTER_VALIDATE_INT) === false || (int)$skaits < 1 || (int)$skaits > 5) {
        $kludas['skaits'] = 'Dalībnieku skaitam jābūt veselam skaitlim no 1 līdz 5.';
    }

    if (empty($kludas)) {
        $kursaCena = $kursi[$izveletaisKurss]['cena'];
        $rezultats = aprekinatMaksu($kursaCena, (int)$skaits);
    }
}
?>
<!DOCTYPE html>
<html lang="lv">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kursu pieteikuma kalkulators</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h1>Kursu pieteikuma kalkulators</h1>

        <h2>Pieejamie kursi (Kopā: <?= count($kursi) ?>)</h2>
        <table>
            <thead>
                <tr>
                    <th>Kods</th>
                    <th>Kursa nosaukums</th>
                    <th>Cena 1 dalībniekam</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($kursi as $kods => $info): ?>
                    <tr>
                        <td><?= htmlspecialchars($kods) ?></td>
                        <td><?= htmlspecialchars($info['nosaukums']) ?></td>
                        <td><?= number_format($info['cena'], 2, ',', ' ') ?> €</td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>

        <h2>Pieteikuma forma</h2>
        <form method="post" action="" novalidate>
            <div class="form-group">
                <label for="vards">Vārds:</label>
                <input type="text" id="vards" name="vards" value="<?= htmlspecialchars($vards) ?>">
                <?php if (isset($kludas['vards'])): ?>
                    <span class="error"><?= htmlspecialchars($kludas['vards']) ?></span>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label for="epasts">E-pasts:</label>
                <input type="email" id="epasts" name="epasts" value="<?= htmlspecialchars($epasts) ?>">
                <?php if (isset($kludas['epasts'])): ?>
                    <span class="error"><?= htmlspecialchars($kludas['epasts']) ?></span>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label for="kurss">Kurss:</label>
                <select id="kurss" name="kurss">
                    <option value="">-- Izvēlieties kursu --</option>
                    <?php foreach ($kursi as $kods => $info): ?>
                        <option value="<?= htmlspecialchars($kods) ?>" <?= $izveletaisKurss === $kods ? 'selected' : '' ?>>
                            <?= htmlspecialchars($info['nosaukums']) ?> (<?= number_format($info['cena'], 2, ',', ' ') ?> €)
                        </option>
                    <?php endforeach; ?>
                </select>
                <?php if (isset($kludas['kurss'])): ?>
                    <span class="error"><?= htmlspecialchars($kludas['kurss']) ?></span>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label for="skaits">Dalībnieku skaits (1–5):</label>
                <input type="number" id="skaits" name="skaits" min="1" max="5" step="1" value="<?= htmlspecialchars($skaits) ?>">
                <?php if (isset($kludas['skaits'])): ?>
                    <span class="error"><?= htmlspecialchars($kludas['skaits']) ?></span>
                <?php endif; ?>
            </div>

            <button type="submit">Aprēķināt</button>
        </form>

        <?php if ($rezultats !== null): ?>
            <div class="result-box">
                <h2>Pieteikuma rezultāts</h2>
                <p><strong>Vārds:</strong> <?= htmlspecialchars($vards) ?></p>
                <p><strong>E-pasts:</strong> <?= htmlspecialchars($epasts) ?></p>
                <p><strong>Kurss:</strong> <?= htmlspecialchars($kursi[$izveletaisKurss]['nosaukums']) ?></p>
                <p><strong>Dalībnieku skaits:</strong> <?= (int)$skaits ?></p>
                <hr>
                <p><strong>Starpsumma:</strong> <?= number_format($rezultats['starpsumma'], 2, ',', ' ') ?> €</p>
                <p><strong>Atlaide:</strong> <?= number_format($rezultats['atlaide'], 2, ',', ' ') ?> €</p>
                <p class="total"><strong>Summa apmaksai:</strong> <?= number_format($rezultats['gala_summa'], 2, ',', ' ') ?> €</p>
            </div>
        <?php endif; ?>
    </div>
</body>
</html>
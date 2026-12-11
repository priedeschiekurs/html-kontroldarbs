<?php

function aprekinatMaksu(float $cena, int $skaits): array
{
    $starpsumma = $cena * $skaits;
    $atlaide = 0.00;

    if ($skaits >= 3 && $skaits <= 5) {
        $atlaide = $starpsumma * 0.10;
    }

    $galaSumma = $starpsumma - $atlaide;

    return [
        'starpsumma' => $starpsumma,
        'atlaide' => $atlaide,
        'gala_summa' => $galaSumma
    ];
}
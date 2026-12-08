
<?php

$origem = $_SERVER["HTTP_ORIGIN"] ?? "";

$origensPermitidas = [
    "http://localhost:5173",
    "http://localhost:5174",
    "http://127.0.0.1:5173",
    "http://127.0.0.1:5174"
];

if (in_array($origem, $origensPermitidas, true)) {
    header("Access-Control-Allow-Origin: " . $origem);
    header("Vary: Origin");
}

header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER["REQUEST_METHOD"] === "OPTIONS") {
    http_response_code(204);
    exit;
}
header("X-Teste-Cors: carregado");
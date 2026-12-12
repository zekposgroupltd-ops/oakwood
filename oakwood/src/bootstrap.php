<?php
declare(strict_types=1);
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_set_cookie_params(['httponly'=>true,'secure'=>!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS']!=='off','samesite'=>'Lax']);
    session_start();
}
function envv(string $key, ?string $default=null): ?string { $v=getenv($key); return $v===false?$default:$v; }
function db(): PDO {
    static $pdo=null; if ($pdo instanceof PDO) return $pdo;
    $url=envv('DATABASE_URL') ?: envv('DB_URL');
    if ($url) { $u=parse_url($url); if (!$u || empty($u['host']) || empty($u['path'])) throw new RuntimeException('Invalid DATABASE_URL'); $host=$u['host'];$port=$u['port']??3306;$name=ltrim($u['path'],'/');$user=urldecode($u['user']??'');$pass=urldecode($u['pass']??''); }
    else { $host=envv('DB_HOST','127.0.0.1');$port=envv('DB_PORT','3306');$name=envv('DB_NAME','oakwood');$user=envv('DB_USER','root');$pass=envv('DB_PASSWORD',''); }
    $pdo=new PDO("mysql:host={$host};port={$port};dbname={$name};charset=utf8mb4",$user,$pass,[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,PDO::ATTR_EMULATE_PREPARES=>false]); return $pdo;
}
function json_out(array $data,int $status=200): never { http_response_code($status);header('Content-Type: application/json; charset=utf-8');echo json_encode($data,JSON_UNESCAPED_SLASHES);exit; }
function csrf(): string { if(empty($_SESSION['csrf'])) $_SESSION['csrf']=bin2hex(random_bytes(32)); return $_SESSION['csrf']; }
function require_csrf(): void { $v=$_SERVER['HTTP_X_CSRF_TOKEN']??($_POST['csrf']??''); if(!hash_equals(csrf(),$v)) json_out(['error'=>'Session expired. Refresh and try again.'],419); }
function current_user(): ?array { return $_SESSION['user']??null; }
function safe_movie(array $m): array { unset($m['playback_url']); return $m; }

<?php

/**
 * Local settings loaded when LANDO_INFO is available.
 */

$lando_info = json_decode(getenv('LANDO_INFO'), TRUE);
$database = $lando_info['database'];
$databases['default']['default'] = [
  'database' => $database['creds']['database'],
  'username' => $database['creds']['user'],
  'password' => $database['creds']['password'],
  'host' => $database['internal_connection']['host'],
  'port' => $database['internal_connection']['port'],
  'driver' => 'mysql',
  'prefix' => '',
];

$settings['trusted_host_patterns'][] = '^.+\.lndo\.site$';

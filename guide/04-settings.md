# Settings from LANDO_INFO

**Symptom:** Drupal cannot connect after local database credentials change, or credentials intended for local development are shared with another environment. Drupal may show a database connection error during bootstrap.

**Cause:** Hard-coded connection details do not follow the service configuration. Lando supplies connection details in `LANDO_INFO` when the app runs inside its containers.

**Fix:** Copy [settings.lando.php](../examples/settings.lando.php) beside Drupal's `settings.php`. Add this complete conditional include to `settings.php`, after any settings it needs to override:

```php
if (getenv('LANDO_INFO')) {
  include __DIR__ . '/settings.lando.php';
}
```

The example decodes `LANDO_INFO`, reads the `database` service's credentials and internal connection, and sets Drupal's default MySQL connection. It also adds a trusted host pattern for `.lndo.site`. The service must be named `database` for that lookup to match. Review the file alongside the project's existing settings, especially if it uses multiple databases or different host patterns. Keep settings for other environments in their own appropriate files; the conditional prevents this include from running when `LANDO_INFO` is absent.

**Check it worked:** Run `lando drush status --field=bootstrap`. Once the site is installed, the expected result is `Successful`. If it is not, inspect `lando info` and confirm the service name and connection details, then check the Drupal settings include.

**Watch out:** The example's trusted host pattern does not automatically permit every custom local hostname.

[Back to README](../README.md)

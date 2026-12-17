# Self-installing first start

**Symptom:** A fresh clone starts containers but Drupal is not installed; `lando drush status --field=bootstrap` does not report `Successful`.

**Cause:** The database is empty even though exported configuration is present. Composer dependencies and local writable paths must also be ready before Drupal can bootstrap.

**Fix:** Copy [install.sh](../examples/install.sh) to the project root and use this appserver configuration in `.lando.yml`:

```yaml
services:
  appserver:
    run:
      - bash /app/install.sh
tooling:
  reinstall:
    service: appserver
    cmd: bash /app/install.sh --force
```

The script creates `private/files` and a hash salt file if missing, installs Composer dependencies, and installs from existing configuration only when the bootstrap status is not `Successful`. It then rebuilds caches. Configure Drupal to use these files in the local settings, using a path appropriate to the project. For the example's project-root `private` directory, add the following to `settings.lando.php`:

```php
$settings['file_private_path'] = '../private/files';
$settings['hash_salt'] = trim(file_get_contents('../private/hash_salt.txt'));
```

These relative paths assume Drupal runs with the webroot as its working directory; adjust them if the project runs from elsewhere. Ensure the database settings and installable exported configuration are present before starting. The `--force` option first runs `drush sql:drop -y --extra=--skip-ssl`, deleting the selected database's tables, then follows the same installation check. Export data before using `lando reinstall` if it must be retained.

**Check it worked:** Run `lando drush status --field=bootstrap` after `lando start`. The expected output is `Successful`. A later ordinary start should skip `site:install` when bootstrap succeeds.

**Watch out:** An unsuccessful bootstrap can have causes other than an empty database; inspect the cause before running the installation against existing data.

[Back to README](../README.md)

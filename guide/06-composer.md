# Composer inside the container

**Symptom:** Composer reports platform requirement errors on the host, or an update crashes partway through. For example, a dependency can require a PHP extension that is available in the container but absent from the host.

**Cause:** Host PHP and extensions may differ from those used by the appserver. A project copy of `vendor/bin/composer` can also shadow the global Composer and be replaced during an update that includes Composer itself.

**Fix:** Run Composer in the appserver so it uses the container's PHP. If a project copy shadows the global executable, call the container's global executable by its full path:

```sh
lando composer install
lando ssh -c "/usr/local/bin/composer update"
```

Use `install` for a checkout with an existing lock file. It installs the locked dependencies; it is the normal starting point for a fresh project. `update` resolves dependencies and can change the lock file, so use it only when dependency updates are intended and review the resulting changes. The full path shown is inside the container, not a path on the host. The first-start example also calls that executable before it tries Drush.

**Check it worked:** Run `lando composer --version`. It should print a Composer version from the appserver. After an install, run `lando drush status --field=bootstrap` on an installed site; it should report `Successful` if Drupal and its settings are working.

**Watch out:** Running `update` to repair a missing vendor directory can change dependency versions; use `install` when the lock file should be preserved.

[Back to README](../README.md)

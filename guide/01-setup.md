# Setup

**Symptom:** A fresh checkout has no consistent local PHP, database or development services. A command may use the host's PHP instead of the version expected by the project, or Drupal may report that it cannot connect to its database.

**Cause:** Host tools and credentials differ between machines. The project needs a consistent container configuration and Drupal settings that match its services.

**Fix:** Copy [the example configuration](../examples/.lando.yml), [installation script](../examples/install.sh) and [settings example](../examples/settings.lando.php) into the project. Place `.lando.yml` and `install.sh` in the project root, and place `settings.lando.php` beside Drupal's `settings.php`. Follow [Settings from LANDO_INFO](04-settings.md) and [Self-installing first start](08-first-start.md) to include the settings and prepare exported configuration before starting. Adapt the configuration to the project rather than treating it as an existing installation.

```sh
lando start
lando info
```

The example uses the Drupal 11 recipe, Apache, MariaDB, MailHog, phpMyAdmin and a separate test database. It also defines Drush and Xdebug tooling. It targets PHP 8.4; check the project's requirements before using it or adapting the recipe for Drupal 10. The first start installs Composer dependencies and, when Drupal cannot bootstrap, attempts an installation from existing configuration. Read the script and ensure the selected database is suitable first.

**Check it worked:** Run `lando info`. The output should list the appserver and configured database services, with connection details and URLs where available. Then run `lando drush status` and check that Drupal reports a successful bootstrap.

**Watch out:** A running container does not mean Drupal was installed successfully; inspect the installation output and Drupal status as well.

[Back to README](../README.md)

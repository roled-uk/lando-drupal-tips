# Troubleshooting checklist

**Symptom:** Services fail to start, a page does not load, or Drupal reports that it cannot connect to a service. The visible error may only identify the failed request, not the service that caused it.

**Cause:** The problem can be in service configuration, startup logs, ports, Drupal settings or the application itself. A running appserver does not guarantee that its database or Drupal bootstrap is healthy.

**Fix:** Start with service details and logs, then rebuild after a configuration change:

```sh
lando info
lando logs -s appserver -f
# Stop following logs with Ctrl+C, then rebuild if configuration changed:
lando rebuild -y
```

Use `lando info` to check service names, connection details and reported URLs. Inspect the relevant service logs as well as appserver logs when the failure points elsewhere. Compare database settings with the actual database service, and check the specific error before changing configuration. If local ports clash, `lando poweroff` can stop Lando services before starting again; it affects running Lando apps, so consider other work first. Export the database before destructive operations. Use `lando destroy` only when you intend to remove the app's containers and database.

**Check it worked:** Run `lando drush status --field=bootstrap` after the site is installed. The expected result is `Successful`; also retry the original failing request to verify the particular issue is resolved.

**Watch out:** Rebuilding does not diagnose every application error, and destroying an app can remove its database.

[Back to README](../README.md)

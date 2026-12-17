# Performance on Windows and macOS

**Symptom:** Drupal requests or dependency operations feel slow when a project lives in a folder shared between the host and containers. Operations touching many small files can take noticeably longer than expected.

**Cause:** Sharing files across the host and container boundary has a cost. Drupal and Composer can read many files for a single operation, so that cost can accumulate.

**Fix:** On Windows, consider keeping the project in WSL2's own filesystem and accessing it through the WSL workflow. On Windows and macOS, Lando sync exclusions may help where their visibility trade-off suits the project. For example, configure exclusions in `.lando.yml`:

```yaml
excludes:
  - vendor
  - node_modules
```

Install the excluded dependencies in the container. Excluded folders are not visible to the host IDE, which can affect navigation and tooling; decide whether that trade-off works before applying it. Rebuild the app after changing its configuration and compare the same operation before and after the change. The appropriate choice depends on the development environment and project, so do not assume exclusions will fix every slow request. Drupal caches, debugging extensions and external services can also affect the result.

**Check it worked:** Run `lando composer install` before and after a configuration change, using the same project and lock file. Confirm that the command completes and compare its elapsed time; improvements depend on the files and environment.

**Watch out:** Excluding `vendor` can prevent a host IDE from indexing dependencies, even though they exist inside the container.

[Back to README](../README.md)

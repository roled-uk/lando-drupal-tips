# Database dumps

**Symptom:** A database dump appears among files ready to commit, or there is no backup available before a destructive reset. A local database can contain content that is difficult to recreate.

**Cause:** `lando db-export` writes a dump to the chosen path, and a path inside the project may be tracked unless it is ignored. Resetting or importing a database can replace existing data.

**Fix:** Keep local dumps in a git-ignored folder and export before replacing or destroying the database:

```sh
mkdir -p private
lando db-export private/local.sql.gz
# Import only when you intend to replace the current database:
lando db-import private/local.sql.gz
```

This repository's `.gitignore` excludes `/private/`; check the ignore rules in your own project before relying on that location. The export and import commands above are separate actions: inspect the dump and the selected local database before importing. Keep a backup of any data you need to retain. Dumps can contain site content and personal data, so restrict access and remove copies when they are no longer needed. Do not place them in a public web directory or commit them with the project.

**Check it worked:** After export, run `ls -l private/local.sql.gz`. The file should exist and have a non-zero size. A file's presence alone does not prove it can be restored; verify a restore separately in a suitable disposable database when that assurance is needed.

**Watch out:** Importing replaces database contents; do not run the import line merely to check that the export exists.

[Back to README](../README.md)

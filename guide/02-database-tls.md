# Database clients and TLS

**Symptom:** A local database command fails with `ERROR 2026` and a TLS or SSL connection error. The command may fail before it can show a SQL prompt or complete a database operation.

**Cause:** Some MySQL and MariaDB clients attempt TLS by default, while the local Lando database may not have a certificate configured. Drush SQL commands supply their own `--defaults-file`, so relying on another client option file may not give the intended result.

**Fix:** Pass the client option through Drush explicitly. The first command opens a SQL client; the second drops tables and is included only for an intentional reset:

```sh
lando drush sql:cli --extra=--skip-ssl
# Only when you intend to delete the selected database's tables:
lando drush sql:drop -y --extra=--skip-ssl
```

For a direct database client invocation, pass `--skip-ssl` to that client instead. Check the client's supported options if its error differs. These examples disable TLS for the connection and are intended for the local environment only. Do not carry the option into staging or production, where transport security and certificate configuration need their own treatment. Confirm which database Drupal is configured to use before any drop, and keep a usable backup if the data matters.

**Check it worked:** Run `lando drush sql:cli --extra=--skip-ssl`. You should reach the SQL client prompt without the TLS error; enter `exit` to leave it. This checks the connection without dropping tables.

**Watch out:** `sql:drop` deletes tables in the selected database; it is not a connection test.

[Back to README](../README.md)

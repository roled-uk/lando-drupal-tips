# Internal hostnames

**Symptom:** Drupal cannot connect to a service when its configured internal hostname contains the dash from the app name. A mail or database connection can fail because the hostname cannot be resolved from the appserver.

**Cause:** The project component of `<service>.<project>.internal` has punctuation removed. Lando exposes that component in `LANDO_APP_PROJECT`; it is not necessarily identical to the app name written in `.lando.yml`.

**Fix:** Construct the internal hostname from the environment variable within the container. For an app named `my-site`, the MailHog hostname is `mailhog.mysite.internal`:

```php
<?php
$project = getenv('LANDO_APP_PROJECT');
$mailhog_host = 'mailhog.' . $project . '.internal';
```

Use the resulting hostname in the configuration for the service you are connecting to. The service name must match the one in your Lando configuration. This snippet is PHP intended to run inside Lando, where the environment variable is available; it is not a hostname to paste unchanged into a host application. For a different app name, inspect the variable rather than guessing how punctuation is transformed. See [Capturing email with MailHog](05-mailhog.md) for an SMTP example.

**Check it worked:** Run `lando ssh -c 'echo "$LANDO_APP_PROJECT"'`. For the example app `my-site`, the expected output is `mysite`. Combine that output with the service name and confirm your application uses the resulting hostname.

**Watch out:** Do not use `mailhog.my-site.internal` simply because the app is named `my-site`.

[Back to README](../README.md)

# Xdebug on demand

**Symptom:** Normal requests are slower while debugging is not needed, or the IDE receives a connection but cannot match a stopped file to the project. A breakpoint may remain unresolved when container and host paths differ.

**Cause:** Xdebug can add overhead when enabled, and PHP sees project files under `/app` inside the container rather than under the host's project directory.

**Fix:** Start with `xdebug: false` and add these appserver tooling entries to `.lando.yml`, as in [the example](../examples/.lando.yml):

```yaml
tooling:
  xon:
    service: appserver
    cmd: docker-php-ext-enable xdebug && /etc/init.d/apache2 reload && echo "Xdebug enabled"
    user: root
  xoff:
    service: appserver
    cmd: rm -f /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini && /etc/init.d/apache2 reload && echo "Xdebug disabled"
    user: root
```

The example sets `via: apache`; the reload commands above apply to Apache. With `via: nginx`, use `pkill -o -USR2 php-fpm` for the reload instead. Rebuild after changing the Lando configuration. In PhpStorm or VS Code, map the container path `/app` to the project root on your computer. Start the IDE's debug listener and trigger a request with `XDEBUG_SESSION`, for example by adding `?XDEBUG_SESSION=1` to a local page URL. Set a breakpoint in code that the request runs.

**Check it worked:** Run `lando xon`; expect `Xdebug enabled`. Make the triggered request and confirm the IDE stops at the breakpoint. Run `lando xoff` afterwards and expect `Xdebug disabled`.

**Watch out:** A correct path mapping cannot make a breakpoint fire if the request never executes that line.

[Back to README](../README.md)

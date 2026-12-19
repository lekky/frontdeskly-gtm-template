# Frontdeskly Chat Widget for Google Tag Manager

A Google Tag Manager tag template that adds the
[Frontdeskly](https://frontdeskly.com) chat assistant to your website, with no
code to paste.

## Set it up

1. In Google Tag Manager, open Tags and click New.
2. Choose Tag Configuration and pick "Frontdeskly Chat Widget".
3. Enter your client code. You will find it on the Install screen of your
   Frontdeskly portal.
4. Optionally choose a corner. Leave it on "Use my Frontdeskly setting" to keep
   the corner you picked in the portal.
5. Set the trigger to All Pages, save, then Submit and Publish your container.

The chat button appears on your site as soon as the container is published.

## Before it appears in the Community Template Gallery

Download `template.tpl` from this repository. In Google Tag Manager go to
Templates, then Tag Templates, click New, open the menu in the top right and
choose Import. Pick the file, save it, then follow the steps above.

## What it loads

The tag loads one script, `https://widget.frontdeskly.com/embed.js`, with your
client code (and corner, if you chose one) in its address. It needs no other
permissions.

## Support

Email support@frontdeskly.com.

## Licence

Copyright 2026 Fennec Consulting. Licensed under the Apache License 2.0; see
[LICENSE](LICENSE).

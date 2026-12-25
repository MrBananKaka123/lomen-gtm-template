# Lomen Analytics for Google Tag Manager

We make Lomen Analytics. This template loads its script on your site through Google Tag Manager.

1. Add the template from the Community Template Gallery.
2. Create a tag from it and enter your site ID, the `data-site-id` value in your Lomen snippet.
3. Use the **Initialization - All Pages** or **All Pages** trigger.
4. Publish the container.

To check it, open your site with `?lomen_check=1` at the end of the address. The browser console says that Lomen has loaded.

Don't add the Lomen script tag to the site as well. Page changes without a reload are counted automatically, so no History Change trigger is needed.

The script sets no cookies, and IP addresses are never stored. Google Tag Manager and your other tags may work differently. Whether you need consent depends on the rules where you operate.

If you can edit your site's HTML, the plain script tag is simpler: https://lomenanalytics.com/docs?utm_source=gtm-gallery&utm_medium=referral&utm_campaign=launch-directories

Questions: https://lomenanalytics.com/contact

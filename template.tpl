___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Lomen Analytics",
  "categories": [
    "ANALYTICS"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Lomen"
  },
  "description": "Adds Lomen Analytics, hosted website analytics from the makers of this template. The script sets no cookies, and IP addresses are never stored. You need a Lomen account and your site ID.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "siteId",
    "displayName": "Lomen site ID",
    "simpleValueType": true,
    "help": "The ID Lomen gives your website, such as 3f2b8c1e-4a5d-4e6f-9a7b-1c2d3e4f5a6b. You find it in Lomen when you add the site, and under Settings → Site → Tracking snippet.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^\\s*[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}\\s*$"
        ],
        "errorMessage": "That doesn't look like a Lomen site ID. Copy it again from Lomen."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

// Loads Lomen's script once per page. GTM's injectScript cannot set
// data-site-id on the tag it adds, so the ID goes on the address
// (track.js?site=<id>), which the script reads the same way. The script
// counts single-page-app route changes itself, so this tag only needs to
// fire on All Pages; the cache token keeps a second firing from loading it
// twice.
const injectScript = require('injectScript');
const encodeUriComponent = require('encodeUriComponent');
const makeString = require('makeString');

const siteId = makeString(data.siteId).trim().toLowerCase();
const url = 'https://lomenanalytics.com/api/public/track.js?site=' + encodeUriComponent(siteId);

injectScript(url, data.gtmOnSuccess, data.gtmOnFailure, 'lomen-analytics');


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://lomenanalytics.com/api/public/track.js*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Loads the script with the site ID on its address
  code: |-
    let injected;
    mock('injectScript', (url, onSuccess, onFailure, cacheToken) => {
      injected = url;
      onSuccess();
    });
    runCode({ siteId: ' F0CB6F7D-FFFD-49D3-95F1-2E4EAEACFC90 ' });
    assertThat(injected).isEqualTo('https://lomenanalytics.com/api/public/track.js?site=f0cb6f7d-fffd-49d3-95f1-2e4eaeacfc90');
    assertApi('gtmOnSuccess').wasCalled();
- name: Reports a failure when the script cannot load (an ad blocker, say)
  code: |-
    mock('injectScript', (url, onSuccess, onFailure) => {
      onFailure();
    });
    runCode({ siteId: 'f0cb6f7d-fffd-49d3-95f1-2e4eaeacfc90' });
    assertApi('gtmOnFailure').wasCalled();


___NOTES___

Lomen Analytics tag template, made by the team behind Lomen.
Support: https://lomenanalytics.com/contact

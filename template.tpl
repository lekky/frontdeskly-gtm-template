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
  "displayName": "Frontdeskly Chat Widget",
  "categories": ["CHAT", "LEAD_GENERATION"],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Frontdeskly"
  },
  "description": "Adds the Frontdeskly chat assistant to your website. Enter the client code from your Frontdeskly portal, fire it on All Pages, and publish.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "clientCode",
    "displayName": "Client code",
    "simpleValueType": true,
    "help": "Your client code is on the Install screen of your Frontdeskly portal.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^_?[a-z0-9][a-z0-9-]{0,38}$"
        ],
        "errorMessage": "Copy the client code exactly as your Frontdeskly portal shows it: lower-case letters, numbers and hyphens."
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "position",
    "displayName": "Corner",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "",
        "displayValue": "Use my Frontdeskly setting"
      },
      {
        "value": "bottom-right",
        "displayValue": "Bottom right"
      },
      {
        "value": "bottom-left",
        "displayValue": "Bottom left"
      }
    ],
    "simpleValueType": true,
    "defaultValue": "",
    "help": "Which corner of the page the chat button sits in. Leave it on your Frontdeskly setting unless it clashes with something on this site."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

// GTM can set a script's address but no attributes, so the client code and
// corner ride in the address (docs/spec/07 WG-1.1.1).
const injectScript = require('injectScript');
const encodeUriComponent = require('encodeUriComponent');

let url = 'https://widget.frontdeskly.com/embed.js?client=' + encodeUriComponent(data.clientCode);
if (data.position === 'bottom-right' || data.position === 'bottom-left') {
  url = url + '&position=' + data.position;
}

injectScript(url, data.gtmOnSuccess, data.gtmOnFailure, url);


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
                "string": "https://widget.frontdeskly.com/"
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
- name: Loads the widget with the client code
  code: |-
    let injected;
    mock('injectScript', (url, onSuccess) => { injected = url; onSuccess(); });
    runCode({ clientCode: 'acme-plumbing', position: '' });
    assertThat(injected).isEqualTo('https://widget.frontdeskly.com/embed.js?client=acme-plumbing');
    assertApi('gtmOnSuccess').wasCalled();
- name: Adds the corner when one is picked
  code: |-
    let injected;
    mock('injectScript', (url, onSuccess) => { injected = url; onSuccess(); });
    runCode({ clientCode: 'acme-plumbing', position: 'bottom-left' });
    assertThat(injected).isEqualTo('https://widget.frontdeskly.com/embed.js?client=acme-plumbing&position=bottom-left');
- name: Reports failure when the script cannot load
  code: |-
    mock('injectScript', (url, onSuccess, onFailure) => { onFailure(); });
    runCode({ clientCode: 'acme-plumbing', position: '' });
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();


___NOTES___

Source of truth: integrations/gtm/ in the frontdesk repository. The public
gallery repository is a copy of this file; change it here first.

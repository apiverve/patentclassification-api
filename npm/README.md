# Patent Classification Lookup API

Patent Classification Lookup explains Cooperative Patent Classification (CPC) codes: pass a section, class, subclass or group (H, H01, H01M, H01M10/613) and get its title, its parents up to the section, how many US patents use it and the codes below it. Or search subclass and main-group titles by keyword (search=battery, search=machine learning) to find the codes for a technology.

[![npm version](https://img.shields.io/npm/v/@apiverve/patentclassification.svg)](https://www.npmjs.com/package/@apiverve/patentclassification)

This is a JavaScript wrapper for the [Patent Classification Lookup API](https://apiverve.com/marketplace/patentclassification?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/patentclassification
```

Using yarn:
```shell
yarn add @apiverve/patentclassification
```

---

## Configuration

Before using the Patent Classification Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Patent Classification Lookup API documentation is found here: [https://docs.apiverve.com/ref/patentclassification](https://docs.apiverve.com/ref/patentclassification?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const patentclassificationAPI = require('@apiverve/patentclassification');
const api = new patentclassificationAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  code: "H01M10/613",
  search: "battery"
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  code: "H01M10/613",
  search: "battery"
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  code: "H01M10/613",
  search: "battery"
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "code": "H01M10/613",
    "level": "group",
    "title": "Secondary cells; Manufacture thereof-Heating or cooling; Temperature control-Types of temperature control-Cooling or keeping cold",
    "patents": 5578,
    "section": {
      "code": "H",
      "title": "Electricity"
    },
    "class": {
      "code": "H01",
      "title": "Electric elements"
    },
    "subclass": {
      "code": "H01M",
      "title": "Processes or means, e.g. batteries, for the direct conversion of chemical energy into electrical energy",
      "patents": 108972
    },
    "mainGroup": {
      "code": "H01M10/00",
      "title": "Secondary cells; Manufacture thereof",
      "patents": 60769
    },
    "children": []
  }
}
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

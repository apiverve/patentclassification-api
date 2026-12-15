# [Patent Classification Lookup API](https://apiverve.com/marketplace/patentclassification?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Patent Classification Lookup explains Cooperative Patent Classification (CPC) codes: pass a section, class, subclass or group (H, H01, H01M, H01M10/613) and get its title, its parents up to the section, how many US patents use it and the codes below it. Or search subclass and main-group titles by keyword (search&#x3D;battery, search&#x3D;machine learning) to find the codes for a technology.

The Patent Classification Lookup API provides a simple, reliable way to integrate patent classification lookup functionality into your applications. Built for developers who need production-ready patent classification lookup capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/patentclassification?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/patentclassification?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/patentclassification)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.PatentClassificationLookup)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-patentclassification/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_patentclassification)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/patentclassification)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_patentclassification)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callPatentClassificationLookupAPI() {
    try {
        const params = new URLSearchParams({
            code: 'H01M10/613',
            search: 'battery'
        });

        const response = await fetch(`https://api.apiverve.com/v1/patentclassification?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callPatentClassificationLookupAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/patentclassification?code=H01M10%2F613&search=battery" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/patentclassification
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/patentclassification) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.PatentClassificationLookup
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.PatentClassificationLookup) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-patentclassification
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-patentclassification/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_patentclassification
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_patentclassification) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/patentclassification
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/patentclassification) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_patentclassification
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_patentclassification) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:patentclassification-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/patentclassification-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Patent Classification Lookup API](https://apiverve.com/marketplace/patentclassification?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/patentclassification](https://docs.apiverve.com/ref/patentclassification)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Patent Classification Lookup API is commonly used for:

- **Web Applications** - Add patent classification lookup features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with patent classification lookup capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Patent Classification Lookup API:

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

## Support & Community

- 🏠 **API Home**: [Patent Classification Lookup API](https://apiverve.com/marketplace/patentclassification?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.

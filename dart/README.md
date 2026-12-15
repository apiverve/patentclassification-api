# Patent Classification Lookup API - Dart/Flutter Client

Patent Classification Lookup explains Cooperative Patent Classification (CPC) codes: pass a section, class, subclass or group (H, H01, H01M, H01M10/613) and get its title, its parents up to the section, how many US patents use it and the codes below it. Or search subclass and main-group titles by keyword (search=battery, search=machine learning) to find the codes for a technology.

[![pub package](https://img.shields.io/pub/v/apiverve_patentclassification.svg)](https://pub.dev/packages/apiverve_patentclassification)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Patent Classification Lookup API](https://apiverve.com/marketplace/patentclassification?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_patentclassification: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_patentclassification/apiverve_patentclassification.dart';

void main() async {
  final client = PatentclassificationClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'code': 'H01M10/613',
      'search': 'battery'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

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

## API Reference

- **API Home:** [Patent Classification Lookup API](https://apiverve.com/marketplace/patentclassification?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/patentclassification](https://docs.apiverve.com/ref/patentclassification?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)

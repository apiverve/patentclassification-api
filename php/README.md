# Patent Classification Lookup API - PHP Package

Patent Classification Lookup explains Cooperative Patent Classification (CPC) codes: pass a section, class, subclass or group (H, H01, H01M, H01M10/613) and get its title, its parents up to the section, how many US patents use it and the codes below it. Or search subclass and main-group titles by keyword (search=battery, search=machine learning) to find the codes for a technology.

## Installation

Install via Composer:

```bash
composer require apiverve/patentclassification
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Patentclassification\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'code' => 'H01M10/613',
    'search' => 'battery'
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Patentclassification\Client;
use APIVerve\Patentclassification\Exceptions\APIException;
use APIVerve\Patentclassification\Exceptions\ValidationException;

try {
    $response = $client->execute(['code' => 'H01M10/613', 'search' => 'battery']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/patentclassification?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/patentclassification?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/patentclassification?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).

# Patent Classification Lookup API - Ruby Gem

Patent Classification Lookup explains Cooperative Patent Classification (CPC) codes: pass a section, class, subclass or group (H, H01, H01M, H01M10/613) and get its title, its parents up to the section, how many US patents use it and the codes below it. Or search subclass and main-group titles by keyword (search=battery, search=machine learning) to find the codes for a technology.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_patentclassification'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_patentclassification
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_patentclassification'

# Initialize the client
client = APIVerve::Patentclassification::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  code: "H01M10/613",
  search: "battery"
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ code: "H01M10/613", search: "battery" })
  puts response["data"]
rescue APIVerve::Patentclassification::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Patentclassification::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Patentclassification::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/patentclassification?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/patentclassification?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/patentclassification?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).

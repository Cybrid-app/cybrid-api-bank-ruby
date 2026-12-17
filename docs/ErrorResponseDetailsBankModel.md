# CybridApiBank::ErrorResponseDetailsBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **allowed_values** | **Array&lt;String&gt;** | The values accepted, any one of which is enough. Optional when message_code is invalid_subject. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::ErrorResponseDetailsBankModel.new(
  allowed_values: null
)
```


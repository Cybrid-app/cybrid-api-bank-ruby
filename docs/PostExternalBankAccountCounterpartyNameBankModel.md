# CybridApiBank::PostExternalBankAccountCounterpartyNameBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **first** | **String** | The holder&#39;s first name; used for individuals. | [optional] |
| **middle** | **String** | The holder&#39;s middle name; used for individuals. | [optional] |
| **last** | **String** | The holder&#39;s last name; used for individuals. | [optional] |
| **full** | **String** | The holder&#39;s full name; used for businesses. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostExternalBankAccountCounterpartyNameBankModel.new(
  first: null,
  middle: null,
  last: null,
  full: null
)
```


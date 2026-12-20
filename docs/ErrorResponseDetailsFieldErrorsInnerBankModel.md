# CybridApiBank::ErrorResponseDetailsFieldErrorsInnerBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **String** | What is wrong, e.g. missing or invalid_format. |  |
| **fields** | **Array&lt;String&gt;** | The request fields the problem concerns. |  |
| **message** | **String** | The problem, in words. |  |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::ErrorResponseDetailsFieldErrorsInnerBankModel.new(
  code: null,
  fields: null,
  message: null
)
```


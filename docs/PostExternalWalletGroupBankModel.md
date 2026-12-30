# CybridApiBank::PostExternalWalletGroupBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_guid** | **String** | The customer identifier. |  |
| **account_type** | **String** | The purpose of the external wallet group. |  |
| **account_kind** | **String** | The provider flavour of the external wallet group. |  |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostExternalWalletGroupBankModel.new(
  customer_guid: null,
  account_type: null,
  account_kind: null
)
```


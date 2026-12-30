# CybridApiBank::ExternalWalletGroupBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **guid** | **String** | Auto-generated unique identifier for the external wallet group. |  |
| **bank_guid** | **String** | The unique identifier for the bank. |  |
| **customer_guid** | **String** | The unique identifier for the customer. |  |
| **account_type** | **String** | The purpose of the external wallet group; one of non_custodial_external_wallets. |  |
| **account_kind** | **String** | The provider flavour of the group; one of coinbase_smart_account. |  |
| **state** | **String** | The state of the external wallet group; one of storing, pending, completed, failed, deleting, and deleted. |  |
| **failure_code** | **String** | The failure code for failed external wallet groups. | [optional] |
| **created_at** | **Time** | ISO8601 datetime the record was created at. |  |
| **updated_at** | **Time** | ISO8601 datetime the record was last updated at. |  |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::ExternalWalletGroupBankModel.new(
  guid: null,
  bank_guid: null,
  customer_guid: null,
  account_type: null,
  account_kind: null,
  state: null,
  failure_code: null,
  created_at: null,
  updated_at: null
)
```


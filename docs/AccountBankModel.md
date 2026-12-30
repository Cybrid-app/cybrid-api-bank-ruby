# CybridApiBank::AccountBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | The account type; one of trading, fee, fiat, gas, reserve, invoice_operations, or storage. | [optional] |
| **guid** | **String** | Auto-generated unique identifier for the account. | [optional] |
| **external_id** | **String** | Your identifier for the record, set on create; null when none was set. | [optional] |
| **created_at** | **Time** | ISO8601 datetime the record was created at. | [optional] |
| **updated_at** | **Time** | ISO8601 datetime the record was last updated at. | [optional] |
| **asset** | **String** | The asset code. | [optional] |
| **name** | **String** | The name of the account. | [optional] |
| **bank_guid** | **String** | The bank identifier associated with the account. | [optional] |
| **customer_guid** | **String** | The customer identifier associated with the account. | [optional] |
| **platform_balance** | **Integer** | The amount of funds that are in the account, in base units of the asset. | [optional] |
| **minimum_balance_funding_pull** | **Integer** | The minimum balance for no-hold ACH pulls, in base units of the account asset. Only returned for reserve accounts. | [optional] |
| **platform_available** | **Integer** | The amount of funds that are in the account, in base units of the asset, that are available for use on the platform. | [optional] |
| **state** | **String** | The state of the account; one of storing or created. | [optional] |
| **labels** | **Array&lt;String&gt;** | The labels associated with the account. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::AccountBankModel.new(
  type: null,
  guid: null,
  external_id: null,
  created_at: null,
  updated_at: null,
  asset: null,
  name: null,
  bank_guid: null,
  customer_guid: null,
  platform_balance: null,
  minimum_balance_funding_pull: null,
  platform_available: null,
  state: null,
  labels: null
)
```


# CybridApiBank::PostAccountBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | The account type. |  |
| **customer_guid** | **String** | The customer identifier associated with the account. | [optional] |
| **asset** | **String** | The asset code. |  |
| **name** | **String** | The name of the account. |  |
| **labels** | **Array&lt;String&gt;** | The labels associated with the account. | [optional] |
| **external_id** | **String** | Your own identifier for the record, set once; must match the regex &#x60;^[A-Za-z0-9_:.-]+$&#x60;. Use a value no one can guess (a random UUID, or a UUIDv5 or HMAC from a secret namespace), never a sequence. Send an &#x60;Idempotency-Key&#x60; with it. After a &#x60;409&#x60;, fetch the record by &#x60;external_id&#x60; and check it matches your request before treating the create as done. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostAccountBankModel.new(
  type: null,
  customer_guid: null,
  asset: null,
  name: null,
  labels: null,
  external_id: null
)
```


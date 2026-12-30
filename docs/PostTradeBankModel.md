# CybridApiBank::PostTradeBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **trade_type** | **String** | The type of trade. | [optional][default to &#39;platform&#39;] |
| **quote_guid** | **String** | The associated quote&#39;s identifier. |  |
| **fiat_account_guid** | **String** | The identifier for the fiat account to use for the trade. Required if the customer or bank has multiple fiat accounts. | [optional] |
| **expected_error** | **String** | The optional expected error to simulate trade failure. | [optional] |
| **labels** | **Array&lt;String&gt;** | The labels associated with the trade. | [optional] |
| **external_id** | **String** | Your own identifier for the record, set once; must match the regex &#x60;^[A-Za-z0-9_:.-]+$&#x60;. Use a value no one can guess (a random UUID, or a UUIDv5 or HMAC from a secret namespace), never a sequence. Send an &#x60;Idempotency-Key&#x60; with it. After a &#x60;409&#x60;, fetch the record by &#x60;external_id&#x60; and check it matches your request before treating the create as done. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostTradeBankModel.new(
  trade_type: null,
  quote_guid: null,
  fiat_account_guid: null,
  expected_error: null,
  labels: null,
  external_id: null
)
```


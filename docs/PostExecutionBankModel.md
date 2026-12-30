# CybridApiBank::PostExecutionBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **plan_guid** | **String** | The unique identifier for the plan. |  |
| **sardine_session_guid** | **String** | The GUID of a previously created Sardine session. Used to correlate device signals from the Sardine SDK with the execution screening. | [optional] |
| **external_id** | **String** | Your own identifier for the record, set once; must match the regex &#x60;^[A-Za-z0-9_:.-]+$&#x60;. Use a value no one can guess (a random UUID, or a UUIDv5 or HMAC from a secret namespace), never a sequence. Send an &#x60;Idempotency-Key&#x60; with it. After a &#x60;409&#x60;, fetch the record by &#x60;external_id&#x60; and check it matches your request before treating the create as done. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostExecutionBankModel.new(
  plan_guid: null,
  sardine_session_guid: null,
  external_id: null
)
```


# CybridApiBank::PostWorkflowBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | The workflow type. |  |
| **external_id** | **String** | Your own identifier for the record, set once; must match the regex &#x60;^[A-Za-z0-9_:.-]+$&#x60;. Use a value no one can guess (a random UUID, or a UUIDv5 or HMAC from a secret namespace), never a sequence. Send an &#x60;Idempotency-Key&#x60; with it. After a &#x60;409&#x60;, fetch the record by &#x60;external_id&#x60; and check it matches your request before treating the create as done. | [optional] |
| **kind** | **String** | The Plaid workflow kind. Required when type is plaid. | [optional] |
| **customer_guid** | **String** | The customer identifier associated with the workflow. Optional when type is plaid and kind is link_token_create. | [optional] |
| **external_bank_account_guid** | **String** | The external bank account identifier associated with the workflow. Required when type is plaid and kind is link_token_update. | [optional] |
| **language** | **String** | The language to initialize Plaid link. Required when type is plaid. | [optional] |
| **link_customization_name** | **String** | The customization name for Plaid link. For English, use \&quot;default\&quot;. For Spanish, use \&quot;spanish_customization\&quot;. Required when type is plaid. | [optional] |
| **redirect_uri** | **String** | The redirect URI for Plaid link. Optional when type is plaid. | [optional] |
| **android_package_name** | **String** | The Android package name for Plaid link. Optional when type is plaid. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostWorkflowBankModel.new(
  type: null,
  external_id: null,
  kind: null,
  customer_guid: null,
  external_bank_account_guid: null,
  language: null,
  link_customization_name: null,
  redirect_uri: null,
  android_package_name: null
)
```


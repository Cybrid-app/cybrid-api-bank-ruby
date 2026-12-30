# CybridApiBank::PostCustomerBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | The type of customer. |  |
| **bank_guid** | **String** | The unique identifier for the bank. Required for organization tokens; ignored for bank tokens. | [optional] |
| **address** | [**PostCustomerAddressBankModel**](PostCustomerAddressBankModel.md) |  | [optional] |
| **phone_number** | **String** | The customer&#39;s phone number. | [optional] |
| **email_address** | **String** | The customer&#39;s email address. | [optional] |
| **identification_numbers** | [**Array&lt;PostIdentificationNumberBankModel&gt;**](PostIdentificationNumberBankModel.md) | The customer&#39;s identification numbers. | [optional] |
| **name** | [**PostCustomerNameBankModel**](PostCustomerNameBankModel.md) |  | [optional] |
| **date_of_birth** | **Date** | The customer&#39;s date of birth. Optional when type is individual. | [optional] |
| **aliases** | [**Array&lt;PostCustomerAliasesInnerBankModel&gt;**](PostCustomerAliasesInnerBankModel.md) | The aliases of the customer. Optional when type is business. | [optional] |
| **website** | **String** | The customer&#39;s website. Optional when type is business. | [optional] |
| **labels** | **Array&lt;String&gt;** | The labels associated with the customer. | [optional] |
| **external_id** | **String** | Your own identifier for the record, set once; must match the regex &#x60;^[A-Za-z0-9_:.-]+$&#x60;. Use a value no one can guess (a random UUID, or a UUIDv5 or HMAC from a secret namespace), never a sequence. Send an &#x60;Idempotency-Key&#x60; with it. After a &#x60;409&#x60;, fetch the record by &#x60;external_id&#x60; and check it matches your request before treating the create as done. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostCustomerBankModel.new(
  type: null,
  bank_guid: null,
  address: null,
  phone_number: null,
  email_address: null,
  identification_numbers: null,
  name: null,
  date_of_birth: null,
  aliases: null,
  website: null,
  labels: null,
  external_id: null
)
```


# CybridApiBank::PostCounterpartyBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | The counterparty&#39;s type. |  |
| **customer_guid** | **String** | The owning customer&#39;s identifier. | [optional] |
| **customer_relationship** | **String** | The counterparty&#39;s relationship to the owning customer. | [optional] |
| **address** | [**PostCounterpartyAddressBankModel**](PostCounterpartyAddressBankModel.md) |  |  |
| **name** | [**PostCounterpartyNameBankModel**](PostCounterpartyNameBankModel.md) |  | [optional] |
| **aliases** | [**Array&lt;PostCounterpartyAliasesInnerBankModel&gt;**](PostCounterpartyAliasesInnerBankModel.md) | The aliases of the counterparty. Optional when type is business. | [optional] |
| **date_of_birth** | **Date** | The counterparty&#39;s date of birth. Optional when type is individual. | [optional] |
| **email_address** | **String** | The counterparty&#39;s email address. | [optional] |
| **phone_number** | **String** | The counterparty&#39;s phone number. | [optional] |
| **identification_numbers** | [**Array&lt;PostIdentificationNumberBankModel&gt;**](PostIdentificationNumberBankModel.md) | The counterparty&#39;s identification numbers. | [optional] |
| **labels** | **Array&lt;String&gt;** | The labels associated with the counterparty. | [optional] |
| **external_id** | **String** | Your own identifier for the record, set once; must match the regex &#x60;^[A-Za-z0-9_:.-]+$&#x60;. Use a value no one can guess (a random UUID, or a UUIDv5 or HMAC from a secret namespace), never a sequence. Send an &#x60;Idempotency-Key&#x60; with it. After a &#x60;409&#x60;, fetch the record by &#x60;external_id&#x60; and check it matches your request before treating the create as done. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostCounterpartyBankModel.new(
  type: null,
  customer_guid: null,
  customer_relationship: null,
  address: null,
  name: null,
  aliases: null,
  date_of_birth: null,
  email_address: null,
  phone_number: null,
  identification_numbers: null,
  labels: null,
  external_id: null
)
```


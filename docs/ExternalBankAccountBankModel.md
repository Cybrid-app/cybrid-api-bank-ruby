# CybridApiBank::ExternalBankAccountBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **guid** | **String** | Auto-generated unique identifier for the account. | [optional] |
| **external_id** | **String** | Your identifier for the record, set on create; null when none was set. | [optional] |
| **name** | **String** | The name of the account. | [optional] |
| **asset** | **String** | The asset code. | [optional] |
| **account_kind** | **String** | The type of account; one of plaid, plaid_processor_token, or raw_routing_details. | [optional] |
| **environment** | **String** | The environment that the external bank account is operating in; one of sandbox or production. | [optional] |
| **bank_guid** | **String** | The bank identifier. | [optional] |
| **customer_guid** | **String** | The customer identifier. | [optional] |
| **counterparty_guid** | **String** | The counterparty identifier. | [optional] |
| **created_at** | **Time** | ISO8601 datetime the record was created at. | [optional] |
| **updated_at** | **Time** | ISO8601 datetime the record was last updated at. | [optional] |
| **usable_at** | **Time** | ISO8601 datetime from which the destination can be used for a withdrawal. Null when no minimum age applies. | [optional] |
| **plaid_institution_id** | **String** | The Plaid institution ID for the account. Not returned (null) for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;). | [optional] |
| **plaid_account_mask** | **String** | The account number mask for the account. Not returned (null) for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;). | [optional] |
| **plaid_account_name** | **String** | The name for the account. Not returned (null) for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;). | [optional] |
| **state** | **String** | The state of the external bank account; one of storing, completed, failed, refresh_required, unverified, deleting, deleted, pending, reviewing, or expired. | [optional] |
| **failure_code** | **String** | The failure code for the failed external bank account. | [optional] |
| **balance_updated_at** | **Time** | The timestamp that the balance information was last updated at. Not returned (null) for accounts linked through Plaid (account_kind &#x60;plaid&#x60;). | [optional] |
| **balances** | [**ExternalBankAccountBalancesBankModel**](ExternalBankAccountBalancesBankModel.md) |  | [optional] |
| **pii** | [**Array&lt;ExternalBankAccountPiiInnerBankModel&gt;**](ExternalBankAccountPiiInnerBankModel.md) | The account holder information. Not returned (null) for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;). | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::ExternalBankAccountBankModel.new(
  guid: null,
  external_id: null,
  name: null,
  asset: null,
  account_kind: null,
  environment: null,
  bank_guid: null,
  customer_guid: null,
  counterparty_guid: null,
  created_at: null,
  updated_at: null,
  usable_at: null,
  plaid_institution_id: null,
  plaid_account_mask: null,
  plaid_account_name: null,
  state: null,
  failure_code: null,
  balance_updated_at: null,
  balances: null,
  pii: null
)
```


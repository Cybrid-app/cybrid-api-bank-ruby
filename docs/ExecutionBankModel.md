# CybridApiBank::ExecutionBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **guid** | **String** | Auto-generated unique identifier for the quote. |  |
| **external_id** | **String** | Your identifier for the record, set on create; null when none was set. | [optional] |
| **type** | **String** | The type of product the plan is for; one of remittance, bill_pay, disbursement, invoice_pay, deposit, withdrawal, conversion, rebalance, deposit_return, withdrawal_return, or payout_return. |  |
| **plan_guid** | **String** | The unique identifier for the plan. |  |
| **bank_guid** | **String** | The unique identifier for the bank. | [optional] |
| **customer_guid** | **String** | The unique identifier for the customer. | [optional] |
| **created_at** | **Time** | ISO8601 datetime the record was created at. |  |
| **updated_at** | **Time** | ISO8601 datetime the record was last updated at. |  |
| **state** | **String** | The state of the execution; one of storing, executing, completed, failed, or reviewing. |  |
| **failure_code** | **String** | The failure code for failed executions. Failures without a documented code are reported as internal_error. | [optional] |
| **source_account** | [**AccountAssociationBankModel**](AccountAssociationBankModel.md) |  |  |
| **destination_account** | [**AccountAssociationBankModel**](AccountAssociationBankModel.md) |  |  |
| **intermediate_accounts** | [**Array&lt;IntermediateAccountBankModel&gt;**](IntermediateAccountBankModel.md) | Intermediate accounts explicitly requested by the caller that were actually used to disambiguate the plan. | [optional] |
| **stages** | [**Array&lt;StageBankModel&gt;**](StageBankModel.md) | The stages of the execution. |  |
| **fees** | [**Array&lt;FeeAssociationBankModel&gt;**](FeeAssociationBankModel.md) | The fees associated with the execution. |  |
| **effective_rate** | [**EffectiveRateBankModel**](EffectiveRateBankModel.md) |  | [optional] |
| **holds** | [**Array&lt;HoldDetailBankModel&gt;**](HoldDetailBankModel.md) | The holds placed on the execution. | [optional] |
| **travel_rule_info** | [**ExecutionTravelRuleInfoBankModel**](ExecutionTravelRuleInfoBankModel.md) |  |  |
| **purpose_of_transaction** | **String** | The purpose of transaction for the execution. | [optional] |
| **supporting_documents** | [**Array&lt;SupportingDocumentBankModel&gt;**](SupportingDocumentBankModel.md) | Supporting documents attached to the execution&#39;s plan. Optional when type is remittance or type is invoice_pay. | [optional] |
| **references** | [**Array&lt;PlanReferenceBankModel&gt;**](PlanReferenceBankModel.md) | Objects this execution references. A return execution references the returned execution and stage; a returned execution references the return execution(s) that returned it. | [optional] |
| **labels** | **Array&lt;String&gt;** | The labels associated with the execution. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::ExecutionBankModel.new(
  guid: null,
  external_id: null,
  type: null,
  plan_guid: null,
  bank_guid: null,
  customer_guid: null,
  created_at: null,
  updated_at: null,
  state: null,
  failure_code: null,
  source_account: null,
  destination_account: null,
  intermediate_accounts: null,
  stages: null,
  fees: null,
  effective_rate: null,
  holds: null,
  travel_rule_info: null,
  purpose_of_transaction: null,
  supporting_documents: null,
  references: null,
  labels: null
)
```


# CybridApiBank::ExternalBankAccountPiiInnerRoutingDetailsInnerBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **routing_number_type** | **String** | The type of routing number; one of CPA, ABA, or IFSC. Null for an identifier-only account, such as an Interac e-Transfer email or phone number. |  |
| **routing_number** | **String** | The routing number. Null for an identifier-only account, such as an Interac e-Transfer email or phone number. |  |
| **payment_rail** | **String** | The payment rail this routing entry is configured for; one of EFT, ACH, RTP, FEDNOW, WIRE, SPEI, PIX, TED, COELSA, PSE, ETRANSFER, IFSC, UPI, SBP, BEFTN, NGBANK, LBTR, SEPA, EASY_PAISA, FINJA, JAZZ_CASH, NAYA_PAY, SADA_PAY, KEBANK, HKBANK, MPESA, CNBANK, FPS, ALIPAY, BKASH, NAGAD, UNSPECIFIED, or BOOK. Null for accounts that did not specify a rail. | [optional] |
| **account_designation** | **String** | Account designation for India IFSC and UPI accounts; one of NRE, NRO, RESIDENT_INDIVIDUAL, RESIDENT_CORPORATE, or CORPORATE_NRO. Null for non-India accounts. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::ExternalBankAccountPiiInnerRoutingDetailsInnerBankModel.new(
  routing_number_type: null,
  routing_number: null,
  payment_rail: null,
  account_designation: null
)
```


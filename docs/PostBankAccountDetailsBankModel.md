# CybridApiBank::PostBankAccountDetailsBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bank_code** | **String** | The bank code. | [optional] |
| **account_identifier** | **String** | The account number or unique identifier for the account. |  |
| **account_identifier_type** | **String** | The type of account identifier. Must be VPA for UPI rails, CPF, CNPJ, PHONE_NUMBER, EMAIL, or RANDOM for PIX rails, EMAIL or PHONE_NUMBER for Interac e-Transfer rails, and PHONE_NUMBER for mobile wallet rails. Required when payment_rail is UPI, payment_rail is PIX, payment_rail is ETRANSFER, payment_rail is EASY_PAISA, payment_rail is FINJA, payment_rail is JAZZ_CASH, payment_rail is NAYA_PAY, payment_rail is SADA_PAY, payment_rail is MPESA, payment_rail is ALIPAY, payment_rail is BKASH, or payment_rail is NAGAD. | [optional] |
| **payment_rail** | **String** | The payment rail used for the account. BOOK pays an account held at the same bank by an in-bank transfer. |  |
| **bank_code_type** | **String** | The type of bank code. Required when payment_rail is EFT, payment_rail is ACH, payment_rail is RTP, payment_rail is FEDNOW, payment_rail is WIRE, payment_rail is SPEI, payment_rail is TED, payment_rail is COELSA, payment_rail is PSE, payment_rail is IFSC, payment_rail is SBP, payment_rail is BEFTN, payment_rail is NGBANK, payment_rail is LBTR, payment_rail is SEPA, payment_rail is KEBANK, payment_rail is HKBANK, payment_rail is CNBANK, payment_rail is FPS, or payment_rail is UNSPECIFIED. | [optional] |
| **account_type** | **String** | The type of account. Required when payment_rail is PSE, payment_rail is LBTR, or payment_rail is TED. Optional when payment_rail is ACH or payment_rail is WIRE. | [optional] |
| **branch_code** | **String** | The bank branch code for accounts on the TED payment rail. Required when payment_rail is TED. | [optional] |
| **account_designation** | **String** | Account designation for India IFSC and UPI accounts (NRE, NRO, RESIDENT_INDIVIDUAL, RESIDENT_CORPORATE, or CORPORATE_NRO). Resident individual is for individual holders; resident corporate and corporate NRO are for business holders. Defaults to NRE when omitted. Optional when payment_rail is IFSC or payment_rail is UPI. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostBankAccountDetailsBankModel.new(
  bank_code: null,
  account_identifier: null,
  account_identifier_type: null,
  payment_rail: null,
  bank_code_type: null,
  account_type: null,
  branch_code: null,
  account_designation: null
)
```


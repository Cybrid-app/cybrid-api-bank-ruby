# CybridApiBank::PostBankBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | The type of bank. |  |
| **name** | **String** | The name of the bank. |  |
| **supported_trading_symbols** | **Array&lt;String&gt;** | The trading symbols supported by the bank. |  |
| **supported_payout_symbols** | [**Array&lt;PostSupportedPayoutSymbolsBankModel&gt;**](PostSupportedPayoutSymbolsBankModel.md) | The payout symbols supported by the bank. This is not yet supported and should be nil or empty. | [optional] |
| **supported_fiat_account_assets** | **Array&lt;String&gt;** | The fiat account assets supported by the bank. |  |
| **supported_country_codes** | **Array&lt;String&gt;** | The country codes supported by the bank. |  |
| **features** | **Array&lt;String&gt;** | The features supported by the bank. |  |
| **cors_allowed_origins** | **Array&lt;String&gt;** | The list of allowed CORS origin URIs. | [optional] |
| **external_id** | **String** | Your own identifier for the record, set once; must match the regex &#x60;^[A-Za-z0-9_:.-]+$&#x60;. Use a value no one can guess (a random UUID, or a UUIDv5 or HMAC from a secret namespace), never a sequence. Send an &#x60;Idempotency-Key&#x60; with it. After a &#x60;409&#x60;, fetch the record by &#x60;external_id&#x60; and check it matches your request before treating the create as done. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostBankBankModel.new(
  type: null,
  name: null,
  supported_trading_symbols: null,
  supported_payout_symbols: null,
  supported_fiat_account_assets: null,
  supported_country_codes: null,
  features: null,
  cors_allowed_origins: null,
  external_id: null
)
```


# CybridApiBank::PostExternalWalletBankModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the external wallet. |  |
| **customer_guid** | **String** | The customer identifier. | [optional] |
| **counterparty_guid** | **String** | The counterparty identifier. | [optional] |
| **asset** | **String** | The asset code. |  |
| **external_wallet_group_guid** | **String** | The external wallet group identifier. Links the wallet to a completed group of the same customer. Not allowed with a tag or counterparty. A create that names a group returns 501 while external wallet groups are not enabled for the bank. | [optional] |
| **address** | **String** | The blockchain wallet address for the wallet. |  |
| **tag** | **String** | The blockchain tag to use when transferring crypto to the wallet. | [optional] |
| **expected_behaviours** | **Array&lt;String&gt;** | The optional expected behaviour to simulate. Only applicable wallets under sandbox banks. | [optional] |

## Example

```ruby
require 'cybrid_api_bank_ruby'

instance = CybridApiBank::PostExternalWalletBankModel.new(
  name: null,
  customer_guid: null,
  counterparty_guid: null,
  asset: null,
  external_wallet_group_guid: null,
  address: null,
  tag: null,
  expected_behaviours: null
)
```


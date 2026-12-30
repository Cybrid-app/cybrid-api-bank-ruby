# CybridApiBank::ExternalWalletGroupsBankApi

All URIs are relative to *https://bank.sandbox.cybrid.app*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_external_wallet_group**](ExternalWalletGroupsBankApi.md#create_external_wallet_group) | **POST** /api/external_wallet_groups | Create ExternalWalletGroup |
| [**get_external_wallet_group**](ExternalWalletGroupsBankApi.md#get_external_wallet_group) | **GET** /api/external_wallet_groups/{external_wallet_group_guid} | Get External Wallet Group |
| [**list_external_wallet_groups**](ExternalWalletGroupsBankApi.md#list_external_wallet_groups) | **GET** /api/external_wallet_groups | Get external wallet groups list |


## create_external_wallet_group

> <ExternalWalletGroupBankModel> create_external_wallet_group(post_external_wallet_group_bank_model, opts)

Create ExternalWalletGroup

Create an ExternalWalletGroup.  ## External wallet group creation  An external wallet group holds a customer's non-custodial external wallets at a provider. The request names the customer; the group is returned in the `storing` state.  ## State  | State | Description | |-------|-------------| | storing | The Platform is storing the external wallet group | | pending | The Platform is waiting for the wallet owner to enrol | | completed | The wallet owner has enrolled | | failed | The group did not complete | | deleting | The Platform is deleting the external wallet group | | deleted | The Platform has deleted the external wallet group |  ## Failure Codes  | Code | Description | |-------|-------------| | enrolment_expired | The enrolment window ended before the wallet owner enrolled |  An external wallet is created under a `completed` group by naming the group when the wallet is created.  It returns 501 while external wallet groups are not enabled for the bank.  Required scope: **external_wallet_groups:execute**

### Examples

```ruby
require 'time'
require 'cybrid_api_bank_ruby'
# setup authorization
CybridApiBank.configure do |config|
  # Configure OAuth2 access token for authorization: oauth2
  config.access_token = 'YOUR ACCESS TOKEN'

  # Configure Bearer authorization (JWT): BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = CybridApiBank::ExternalWalletGroupsBankApi.new
post_external_wallet_group_bank_model = CybridApiBank::PostExternalWalletGroupBankModel.new({customer_guid: 'customer_guid_example', account_type: 'non_custodial_external_wallets', account_kind: 'coinbase_smart_account'}) # PostExternalWalletGroupBankModel | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key, such as a UUID, that identifies this request and any retries of it.
}

begin
  # Create ExternalWalletGroup
  result = api_instance.create_external_wallet_group(post_external_wallet_group_bank_model, opts)
  p result
rescue CybridApiBank::ApiError => e
  puts "Error when calling ExternalWalletGroupsBankApi->create_external_wallet_group: #{e}"
end
```

#### Using the create_external_wallet_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExternalWalletGroupBankModel>, Integer, Hash)> create_external_wallet_group_with_http_info(post_external_wallet_group_bank_model, opts)

```ruby
begin
  # Create ExternalWalletGroup
  data, status_code, headers = api_instance.create_external_wallet_group_with_http_info(post_external_wallet_group_bank_model, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExternalWalletGroupBankModel>
rescue CybridApiBank::ApiError => e
  puts "Error when calling ExternalWalletGroupsBankApi->create_external_wallet_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **post_external_wallet_group_bank_model** | [**PostExternalWalletGroupBankModel**](PostExternalWalletGroupBankModel.md) |  |  |
| **idempotency_key** | **String** | A unique key, such as a UUID, that identifies this request and any retries of it. | [optional] |

### Return type

[**ExternalWalletGroupBankModel**](ExternalWalletGroupBankModel.md)

### Authorization

[oauth2](../README.md#oauth2), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_external_wallet_group

> <ExternalWalletGroupBankModel> get_external_wallet_group(external_wallet_group_guid)

Get External Wallet Group

Retrieves an external wallet group. It returns 501 while external wallet groups are not enabled for the bank.  Required scope: **external_wallet_groups:read**

### Examples

```ruby
require 'time'
require 'cybrid_api_bank_ruby'
# setup authorization
CybridApiBank.configure do |config|
  # Configure OAuth2 access token for authorization: oauth2
  config.access_token = 'YOUR ACCESS TOKEN'

  # Configure Bearer authorization (JWT): BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = CybridApiBank::ExternalWalletGroupsBankApi.new
external_wallet_group_guid = 'external_wallet_group_guid_example' # String | Identifier for the external wallet group.

begin
  # Get External Wallet Group
  result = api_instance.get_external_wallet_group(external_wallet_group_guid)
  p result
rescue CybridApiBank::ApiError => e
  puts "Error when calling ExternalWalletGroupsBankApi->get_external_wallet_group: #{e}"
end
```

#### Using the get_external_wallet_group_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExternalWalletGroupBankModel>, Integer, Hash)> get_external_wallet_group_with_http_info(external_wallet_group_guid)

```ruby
begin
  # Get External Wallet Group
  data, status_code, headers = api_instance.get_external_wallet_group_with_http_info(external_wallet_group_guid)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExternalWalletGroupBankModel>
rescue CybridApiBank::ApiError => e
  puts "Error when calling ExternalWalletGroupsBankApi->get_external_wallet_group_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **external_wallet_group_guid** | **String** | Identifier for the external wallet group. |  |

### Return type

[**ExternalWalletGroupBankModel**](ExternalWalletGroupBankModel.md)

### Authorization

[oauth2](../README.md#oauth2), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_external_wallet_groups

> <ExternalWalletGroupListBankModel> list_external_wallet_groups(opts)

Get external wallet groups list

Retrieves a listing of external wallet groups. Records are sorted by creation date in descending order. It returns 501 while external wallet groups are not enabled for the bank.  Required scope: **external_wallet_groups:read**

### Examples

```ruby
require 'time'
require 'cybrid_api_bank_ruby'
# setup authorization
CybridApiBank.configure do |config|
  # Configure OAuth2 access token for authorization: oauth2
  config.access_token = 'YOUR ACCESS TOKEN'

  # Configure Bearer authorization (JWT): BearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = CybridApiBank::ExternalWalletGroupsBankApi.new
opts = {
  page: 56, # Integer | The page index to retrieve.
  per_page: 56, # Integer | The number of entities per page to return.
  guid: 'guid_example', # String | Comma separated external_wallet_group_guids to list external wallet groups for.
  customer_guid: 'customer_guid_example', # String | Comma separated customer_guids to list external wallet groups for.
  state: 'state_example' # String | Comma separated states to list external wallet groups for.
}

begin
  # Get external wallet groups list
  result = api_instance.list_external_wallet_groups(opts)
  p result
rescue CybridApiBank::ApiError => e
  puts "Error when calling ExternalWalletGroupsBankApi->list_external_wallet_groups: #{e}"
end
```

#### Using the list_external_wallet_groups_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExternalWalletGroupListBankModel>, Integer, Hash)> list_external_wallet_groups_with_http_info(opts)

```ruby
begin
  # Get external wallet groups list
  data, status_code, headers = api_instance.list_external_wallet_groups_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExternalWalletGroupListBankModel>
rescue CybridApiBank::ApiError => e
  puts "Error when calling ExternalWalletGroupsBankApi->list_external_wallet_groups_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page** | **Integer** | The page index to retrieve. | [optional] |
| **per_page** | **Integer** | The number of entities per page to return. | [optional] |
| **guid** | **String** | Comma separated external_wallet_group_guids to list external wallet groups for. | [optional] |
| **customer_guid** | **String** | Comma separated customer_guids to list external wallet groups for. | [optional] |
| **state** | **String** | Comma separated states to list external wallet groups for. | [optional] |

### Return type

[**ExternalWalletGroupListBankModel**](ExternalWalletGroupListBankModel.md)

### Authorization

[oauth2](../README.md#oauth2), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


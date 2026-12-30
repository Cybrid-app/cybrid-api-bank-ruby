# CybridApiBank::DepositBankAccountsBankApi

All URIs are relative to *https://bank.sandbox.cybrid.app*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_deposit_bank_account**](DepositBankAccountsBankApi.md#create_deposit_bank_account) | **POST** /api/deposit_bank_accounts | Create Deposit Bank Account |
| [**delete_deposit_bank_account**](DepositBankAccountsBankApi.md#delete_deposit_bank_account) | **DELETE** /api/deposit_bank_accounts/{deposit_bank_account_guid} | Delete Deposit Bank Account |
| [**get_deposit_bank_account**](DepositBankAccountsBankApi.md#get_deposit_bank_account) | **GET** /api/deposit_bank_accounts/{deposit_bank_account_guid} | Get Deposit Bank Account |
| [**list_deposit_bank_accounts**](DepositBankAccountsBankApi.md#list_deposit_bank_accounts) | **GET** /api/deposit_bank_accounts | List Deposit Bank Accounts |
| [**update_deposit_bank_account**](DepositBankAccountsBankApi.md#update_deposit_bank_account) | **PATCH** /api/deposit_bank_accounts/{deposit_bank_account_guid} | Patch Deposit Bank Account |


## create_deposit_bank_account

> <DepositBankAccountBankModel> create_deposit_bank_account(post_deposit_bank_account_bank_model, opts)

Create Deposit Bank Account

Creates a deposit bank account.  ## State  | State | Description | |-------|-------------| | storing | The Platform is storing the deposit bank account details in our private store | | created | The Platform has created the deposit bank account |  Required scope: **deposit_bank_accounts:execute**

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

api_instance = CybridApiBank::DepositBankAccountsBankApi.new
post_deposit_bank_account_bank_model = CybridApiBank::PostDepositBankAccountBankModel.new({type: 'main', account_guid: 'account_guid_example'}) # PostDepositBankAccountBankModel | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key, such as a UUID, that identifies this request and any retries of it.
}

begin
  # Create Deposit Bank Account
  result = api_instance.create_deposit_bank_account(post_deposit_bank_account_bank_model, opts)
  p result
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->create_deposit_bank_account: #{e}"
end
```

#### Using the create_deposit_bank_account_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DepositBankAccountBankModel>, Integer, Hash)> create_deposit_bank_account_with_http_info(post_deposit_bank_account_bank_model, opts)

```ruby
begin
  # Create Deposit Bank Account
  data, status_code, headers = api_instance.create_deposit_bank_account_with_http_info(post_deposit_bank_account_bank_model, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DepositBankAccountBankModel>
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->create_deposit_bank_account_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **post_deposit_bank_account_bank_model** | [**PostDepositBankAccountBankModel**](PostDepositBankAccountBankModel.md) |  |  |
| **idempotency_key** | **String** | A unique key, such as a UUID, that identifies this request and any retries of it. | [optional] |

### Return type

[**DepositBankAccountBankModel**](DepositBankAccountBankModel.md)

### Authorization

[oauth2](../README.md#oauth2), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_deposit_bank_account

> <DepositBankAccountBankModel> delete_deposit_bank_account(deposit_bank_account_guid)

Delete Deposit Bank Account

Deletes a deposit bank account.  ## State  | State | Description | |-------|-------------| | deleting | The Platform is deleting the deposit bank account and closing the associated provider account | | deleted | The Platform has deleted the deposit bank account |  Required scope: **deposit_bank_accounts:execute**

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

api_instance = CybridApiBank::DepositBankAccountsBankApi.new
deposit_bank_account_guid = 'deposit_bank_account_guid_example' # String | Identifier for the deposit bank account.

begin
  # Delete Deposit Bank Account
  result = api_instance.delete_deposit_bank_account(deposit_bank_account_guid)
  p result
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->delete_deposit_bank_account: #{e}"
end
```

#### Using the delete_deposit_bank_account_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DepositBankAccountBankModel>, Integer, Hash)> delete_deposit_bank_account_with_http_info(deposit_bank_account_guid)

```ruby
begin
  # Delete Deposit Bank Account
  data, status_code, headers = api_instance.delete_deposit_bank_account_with_http_info(deposit_bank_account_guid)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DepositBankAccountBankModel>
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->delete_deposit_bank_account_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deposit_bank_account_guid** | **String** | Identifier for the deposit bank account. |  |

### Return type

[**DepositBankAccountBankModel**](DepositBankAccountBankModel.md)

### Authorization

[oauth2](../README.md#oauth2), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_deposit_bank_account

> <DepositBankAccountBankModel> get_deposit_bank_account(deposit_bank_account_guid)

Get Deposit Bank Account

Retrieves a deposit bank account.  Required scope: **deposit_bank_accounts:read**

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

api_instance = CybridApiBank::DepositBankAccountsBankApi.new
deposit_bank_account_guid = 'deposit_bank_account_guid_example' # String | Identifier for the deposit bank account.

begin
  # Get Deposit Bank Account
  result = api_instance.get_deposit_bank_account(deposit_bank_account_guid)
  p result
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->get_deposit_bank_account: #{e}"
end
```

#### Using the get_deposit_bank_account_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DepositBankAccountBankModel>, Integer, Hash)> get_deposit_bank_account_with_http_info(deposit_bank_account_guid)

```ruby
begin
  # Get Deposit Bank Account
  data, status_code, headers = api_instance.get_deposit_bank_account_with_http_info(deposit_bank_account_guid)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DepositBankAccountBankModel>
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->get_deposit_bank_account_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deposit_bank_account_guid** | **String** | Identifier for the deposit bank account. |  |

### Return type

[**DepositBankAccountBankModel**](DepositBankAccountBankModel.md)

### Authorization

[oauth2](../README.md#oauth2), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_deposit_bank_accounts

> <DepositBankAccountListBankModel> list_deposit_bank_accounts(opts)

List Deposit Bank Accounts

Retrieves a list of deposit bank accounts. Records are sorted by creation date in descending order.  Required scope: **deposit_bank_accounts:read**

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

api_instance = CybridApiBank::DepositBankAccountsBankApi.new
opts = {
  page: 56, # Integer | The page index to retrieve.
  per_page: 56, # Integer | The number of entities per page to return.
  guid: 'guid_example', # String | Comma separated guids to list deposit bank accounts for.
  external_id: 'external_id_example', # String | Comma separated external_ids to list deposit bank accounts for.
  bank_guid: 'bank_guid_example', # String | Comma separated bank_guids to list deposit bank accounts for.
  customer_guid: 'customer_guid_example', # String | Comma separated customer_guids to list deposit bank accounts for.
  label: 'label_example', # String | Comma separated labels to list deposit bank accounts for.
  unique_memo_id: 'unique_memo_id_example', # String | Comma separated unique memo ids to list deposit bank accounts for.
  type: 'type_example', # String | Comma separated types to list deposit bank accounts for.
  state: 'state_example', # String | Comma separated states to list deposit bank accounts for.
  parent_deposit_bank_account_guid: 'parent_deposit_bank_account_guid_example' # String | Comma separated guids for parent accounts to list deposit bank accounts for.
}

begin
  # List Deposit Bank Accounts
  result = api_instance.list_deposit_bank_accounts(opts)
  p result
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->list_deposit_bank_accounts: #{e}"
end
```

#### Using the list_deposit_bank_accounts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DepositBankAccountListBankModel>, Integer, Hash)> list_deposit_bank_accounts_with_http_info(opts)

```ruby
begin
  # List Deposit Bank Accounts
  data, status_code, headers = api_instance.list_deposit_bank_accounts_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DepositBankAccountListBankModel>
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->list_deposit_bank_accounts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page** | **Integer** | The page index to retrieve. | [optional] |
| **per_page** | **Integer** | The number of entities per page to return. | [optional] |
| **guid** | **String** | Comma separated guids to list deposit bank accounts for. | [optional] |
| **external_id** | **String** | Comma separated external_ids to list deposit bank accounts for. | [optional] |
| **bank_guid** | **String** | Comma separated bank_guids to list deposit bank accounts for. | [optional] |
| **customer_guid** | **String** | Comma separated customer_guids to list deposit bank accounts for. | [optional] |
| **label** | **String** | Comma separated labels to list deposit bank accounts for. | [optional] |
| **unique_memo_id** | **String** | Comma separated unique memo ids to list deposit bank accounts for. | [optional] |
| **type** | **String** | Comma separated types to list deposit bank accounts for. | [optional] |
| **state** | **String** | Comma separated states to list deposit bank accounts for. | [optional] |
| **parent_deposit_bank_account_guid** | **String** | Comma separated guids for parent accounts to list deposit bank accounts for. | [optional] |

### Return type

[**DepositBankAccountListBankModel**](DepositBankAccountListBankModel.md)

### Authorization

[oauth2](../README.md#oauth2), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## update_deposit_bank_account

> <DepositBankAccountBankModel> update_deposit_bank_account(deposit_bank_account_guid, patch_deposit_bank_account_bank_model)

Patch Deposit Bank Account

Updates a deposit bank account.  Required scope: **deposit_bank_accounts:write**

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

api_instance = CybridApiBank::DepositBankAccountsBankApi.new
deposit_bank_account_guid = 'deposit_bank_account_guid_example' # String | Identifier for the deposit bank account.
patch_deposit_bank_account_bank_model = CybridApiBank::PatchDepositBankAccountBankModel.new # PatchDepositBankAccountBankModel | 

begin
  # Patch Deposit Bank Account
  result = api_instance.update_deposit_bank_account(deposit_bank_account_guid, patch_deposit_bank_account_bank_model)
  p result
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->update_deposit_bank_account: #{e}"
end
```

#### Using the update_deposit_bank_account_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DepositBankAccountBankModel>, Integer, Hash)> update_deposit_bank_account_with_http_info(deposit_bank_account_guid, patch_deposit_bank_account_bank_model)

```ruby
begin
  # Patch Deposit Bank Account
  data, status_code, headers = api_instance.update_deposit_bank_account_with_http_info(deposit_bank_account_guid, patch_deposit_bank_account_bank_model)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DepositBankAccountBankModel>
rescue CybridApiBank::ApiError => e
  puts "Error when calling DepositBankAccountsBankApi->update_deposit_bank_account_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deposit_bank_account_guid** | **String** | Identifier for the deposit bank account. |  |
| **patch_deposit_bank_account_bank_model** | [**PatchDepositBankAccountBankModel**](PatchDepositBankAccountBankModel.md) |  |  |

### Return type

[**DepositBankAccountBankModel**](DepositBankAccountBankModel.md)

### Authorization

[oauth2](../README.md#oauth2), [BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


=begin
#Cybrid Bank API

## Cybrid API documentation  Welcome to Cybrid, an all-in-one crypto platform that enables you to easily **build** and **launch** white-label crypto products or services.  In these documents, you'll find details on how our REST API operates and generally how our platform functions.  If you're looking for our UI SDK Widgets for Web or Mobile (iOS/Android), generated API clients, or demo applications, head over to our [Github repo](https://github.com/Cybrid-app).  💡 We recommend bookmarking the [Cybrid LinkTree](https://linktr.ee/cybridtechnologies) which contains many helpful links to platform resources.  ## Getting Started  This is Cybrid's public interactive API documentation, which allows you to fully test our APIs. If you'd like to use a different tool to exercise our APIs, you can download the [Open API 3.0 yaml](https://docs.cybrid.xyz/reference) for import.  If you're new to our APIs and the Cybrid Platform, follow the below guides to get set up and familiar with the platform:  1. [Introduction](https://docs.cybrid.xyz/docs/introduction) 2. [Platform Overview](https://docs.cybrid.xyz/docs/platform-overview) 3. [Testing with Hosted Web Demo App](https://docs.cybrid.xyz/docs/hosted-demo-app)  In [Getting Started in the Cybrid Sandbox](https://docs.cybrid.xyz/docs/cybrid-sandbox), we walk you through how to use the [Cybrid Sandbox](https://id.sandbox.cybrid.app/) to create a test bank and generate API keys. In [Getting Ready for Trading](https://docs.cybrid.xyz/docs/trade-process), we walk through creating customers, customer identities, accounts, as well as executing quotes and trades.  ## Working with the Cybrid Platform  There are two primary ways you can interact with the Cybrid platform:  1. Directly via our RESTful API (this documentation) 2. Using our API clients available in a variety of languages ([Python](https://github.com/Cybrid-app/cybrid-api-bank-python), [Ruby](https://github.com/Cybrid-app/cybrid-api-bank-ruby) or [Typescript](https://github.com/Cybrid-app/cybrid-api-bank-typescript))  Our complete set of APIs allows you to manage resources across three distinct areas: your `Organization`, your `Banks` and your `Identities`. For most of your testing and interaction you'll be using the `Bank` API, which is where the majority of APIs reside.  *The complete set of APIs can be found on the following pages:*  | API                                                              | Description                                                 | |------------------------------------------------------------------|-------------------------------------------------------------| | [Organization API](https://docs.cybrid.xyz/reference)   | APIs to manage organizations                                | | [Bank API](https://docs.cybrid.xyz/reference)                   | APIs to manage banks (and all downstream customer activity) | | [Identities API](https://docs.cybrid.xyz/reference)                       | APIs to manage organization and bank identities             |  For questions please contact [Support](mailto:support@cybrid.xyz) at any time for assistance, or contact the [Product Team](mailto:product@cybrid.xyz) for product suggestions.  ## Authenticating with the API  The Cybrid Platform uses OAuth 2.0 Bearer Tokens to authenticate requests to the platform. Credentials to create `Organization` and `Bank` tokens can be generated via the [Cybrid Sandbox](https://id.production.cybrid.app). Access tokens can be generated for a `Customer` as well via the [Cybrid IdP](https://id.production.cybrid.app) as well.  An `Organization` access token applies broadly to the whole Organization and all of its `Banks`, whereas, a `Bank` access token is specific to an individual Bank. `Customer` tokens, similarly, are scoped to a specific customer in a bank.  Both `Organization` and `Bank` tokens can be created using the OAuth Client Credential Grant flow. Each Organization and Bank has its own unique `Client ID` and `Secret` that allows for machine-to-machine authentication.  A `Bank` can then generate `Customer` access tokens via API using our [Identities API](https://docs.cybrid.xyz/reference).  <font color=\"orange\">**⚠️ Never share your Client ID or Secret publicly or in your source code repository.**</font>  Your `Client ID` and `Secret` can be exchanged for a time-limited `Bearer Token` by interacting with the Cybrid Identity Provider or through interacting with the **Authorize** button in this document.  The following curl command can be used to quickly generate a `Bearer Token` for use in testing the API or demo applications.  ``` # Example request when using Bank credentials curl -X POST https://id.production.cybrid.app/oauth/token -d '{     \"grant_type\": \"client_credentials\",     \"client_id\": \"<Your Client ID>\",     \"client_secret\": \"<Your Secret>\",     \"scope\": \"banks:read banks:write bank_applications:read accounts:read accounts:write accounts:execute counterparties:read counterparties:pii:read counterparties:write counterparties:execute customers:read customers:pii:read customers:write customers:execute prices:read quotes:execute quotes:read trades:execute trades:read transactions:read transfers:execute transfers:read transfers:write external_bank_accounts:read external_bank_accounts:pii:read transfers:pii:read external_bank_accounts:write external_bank_accounts:execute external_wallets:read external_wallets:write external_wallets:execute workflows:read workflows:execute deposit_addresses:read deposit_addresses:write deposit_addresses:execute deposit_bank_accounts:read deposit_bank_accounts:write deposit_bank_accounts:execute invoices:read invoices:write invoices:execute identity_verifications:read identity_verifications:pii:read identity_verifications:write identity_verifications:execute persona_sessions:execute sardine_sessions:execute invitations:read invitations:execute authorizations:read authorizations:execute external_wallet_groups:read external_wallet_groups:execute external_wallet_members:read external_wallet_members:execute external_wallet_authorizations:read external_wallet_authenticators:read external_wallet_authenticators:execute plans:execute plans:read executions:execute executions:read files:read files:pii:read files:execute\"   }' -H \"Content-Type: application/json\"  # When using Organization credentials set `scope` to 'organizations:read organizations:write organization_applications:read banks:read banks:write banks:execute bank_applications:read users:read counterparties:read counterparties:pii:read customers:read customers:pii:read accounts:read accounts:write prices:read quotes:execute quotes:read trades:execute trades:read transactions:read transfers:read transfers:write transfers:execute external_bank_accounts:read external_bank_accounts:pii:read transfers:pii:read external_bank_accounts:write external_wallets:read external_wallets:write workflows:read deposit_addresses:read deposit_addresses:write deposit_bank_accounts:read deposit_bank_accounts:write deposit_bank_accounts:execute invoices:read subscription_events:read subscription_events:execute identity_verifications:read identity_verifications:pii:read identity_verifications:execute persona_sessions:execute sardine_sessions:execute plans:execute plans:read executions:execute executions:read files:read files:pii:read files:execute' ``` <font color=\"orange\">**⚠️ Note: The above curl will create a bearer token with full scope access. Delete scopes if you'd like to restrict access.**</font>  ## Authentication Scopes  The Cybrid platform supports the use of scopes to control the level of access a token is limited to. Scopes do not grant access to resources; instead, they provide limits, in support of the least privilege principal.  The following scopes are available on the platform and can be requested when generating either an Organization, Bank or Customer token. Generally speaking, the _Read_ scope is required to read and list resources, the _Write_ scope is required to update a resource and the _Execute_ scope is required to create a resource.  An API key created with a subset of scopes can only be used to request tokens for scopes it holds. Requesting a scope the key does not hold returns `invalid_scope`, and a customer token request for a scope the bank API key does not hold is rejected as an invalid parameter.  | Resource              | Read scope (Token Type)                                    | Write scope (Token Type)                      | Execute scope (Token Type)                       | |-----------------------|------------------------------------------------------------|-----------------------------------------------|--------------------------------------------------| | Account               | accounts:read (Organization, Bank, Customer)               |                                               | accounts:execute (Bank, Customer)                | | Bank                  | banks:read (Organization, Bank)                            | banks:write (Organization, Bank)              | banks:execute (Organization)                     | | Bank Application      | bank_applications:read (Organization, Bank)                |                                               |                                                  | | Customer              | customers:read (Organization, Bank, Customer)              | customers:write (Bank, Customer)              | customers:execute (Bank)                         | | Counterparty          | counterparties:read (Organization, Bank, Customer)         | counterparties:write (Bank, Customer)         | counterparties:execute (Bank)                    | | Deposit Address       | deposit_addresses:read (Organization, Bank, Customer)      | deposit_addresses:write (Bank, Customer)      | deposit_addresses:execute (Bank, Customer)       | | External Bank Account | external_bank_accounts:read (Organization, Bank, Customer) | external_bank_accounts:write (Bank, Customer) | external_bank_accounts:execute (Bank, Customer)  | | External Wallet       | external_wallet:read (Organization, Bank, Customer)        |                                               | external_wallet:execute (Bank, Customer)         | | Organization Application | organization_applications:read (Organization)              |                                               |                                                  | | Organization          | organizations:read (Organization)                          | organizations:write (Organization)            |                                                  | | User                  | users:read (Organization)                                  |                                               |                                                  | | Price                 | prices:read (Bank, Customer)                               |                                               |                                                  | | Quote                 | quotes:read (Organization, Bank, Customer)                 |                                               | quotes:execute (Organization, Bank, Customer)    | | Trade                 | trades:read (Organization, Bank, Customer)                 |                                               | trades:execute (Organization, Bank, Customer)    | | Transfer              | transfers:read (Organization, Bank, Customer)              |                                               | transfers:execute (Organization, Bank, Customer) | | Workflow              | workflows:read (Organization, Bank, Customer)              |                                               | workflows:execute (Bank, Customer)               | | Invoice               | invoices:read (Organization, Bank, Customer)               | invoices:write (Bank, Customer)               | invoices:execute (Bank, Customer)                |  API keys and organization users are created, updated and deleted only in the Partner Portal, and subscriptions are managed there exclusively. Tokens issued for an organization API key can list and get organization applications, bank applications and users, and tokens issued for a bank API key can list and get bank applications; neither can create, update or delete them, and neither can reach subscriptions at all. Requesting the `organization_applications:write`, `organization_applications:execute`, `bank_applications:write`, `bank_applications:execute`, `users:write`, `users:execute`, `subscriptions:read`, `subscriptions:write` or `subscriptions:execute` scopes alongside other scopes is tolerated: they are dropped and the token is issued with the rest.  ## Available Endpoints  The available APIs for the [Identity](https://docs.cybrid.xyz/reference), [Organization](https://docs.cybrid.xyz/reference) and [Bank](https://docs.cybrid.xyz/reference) API services are listed below:  | API Service  | Model                | API Endpoint Path              | Description                                                                                       | |--------------|----------------------|--------------------------------|---------------------------------------------------------------------------------------------------| | Identity     | Bank                 | /api/bank_applications         | Get and list bank API keys                                                                        | | Identity     | CustomerToken        | /api/customer_tokens           | Create customer JWT access tokens                                                                 | | Identity     | Organization         | /api/organization_applications | Get and list organization API keys                                                                | | Identity     | Organization         | /api/users                     | Get and list organization users                                                                   | | Organization | Organization         | /api/organizations             | APIs to retrieve and update organization name                                                     | | Bank         | Account              | /api/accounts                  | Create and list accounts, which hold a specific asset for a customers                             | | Bank         | Asset                | /api/assets                    | Get a list of assets supported by the platform (ex: BTC, ETH)                                     | | Bank         | Bank                 | /api/banks                     | Create, update and list banks, the parent to customers, accounts, etc                             | | Bank         | Customer             | /api/customers                 | Create and list customers                                                                         | | Bank         | Counterparty         | /api/counterparties            | Create and list counterparties                                                                    | | Bank         | DepositAddress       | /api/deposit_addresses         | Create, get and list deposit addresses                                                            | | Bank         | ExternalBankAccount  | /api/external_bank_accounts    | Create, get and list external bank accounts, which connect customer bank accounts to the platform | | Bank         | ExternalWallet       | /api/external_wallets          | Create, get, list and delete external wallets, which connect customer wallets to the platform     | | Bank         | IdentityVerification | /api/identity_verifications    | Create and list identity verifications, which are performed on customers for KYC                  | | Bank         | Invoice              | /api/invoices                  | Get and list invoices                                                                             | | Bank         | PaymentInstruction   | /api/payment_instructions      | Get and list payment instructions for invoices                                                    | | Bank         | Price                | /api/prices                    | Get the current prices for assets on the platform                                                 | | Bank         | Quote                | /api/quotes                    | Create and list quotes, which are required to execute trades                                      | | Bank         | Symbol               | /api/symbols                   | Get a list of symbols supported for trade (ex: BTC-USD)                                           | | Bank         | Trade                | /api/trades                    | Create and list trades, which buy or sell cryptocurrency                                          | | Bank         | Transfer             | /api/transfers                 | Create, get and list transfers (e.g., funding, book)                                              | | Bank         | Workflow             | /api/workflows                 | Create, get and list workflows                                                                    |  ## Understanding Object Models & Endpoints  **Organizations**  An `Organization` is meant to represent the organization partnering with Cybrid to use our platform.  An `Organization` typically does not directly interact with `customers`. Instead, an Organization has one or more `banks`, which encompass the financial service offerings of the platform.  **Banks**  A `Bank` is owned by an `Organization` and can be thought of as an environment or container for `customers` and product offerings. Banks are created in either `Sandbox` or `Production` mode, where `Sandbox` is the environment that you would test, prototype and build in prior to moving to `Production`.  An `Organization` can have multiple `banks`, in either `Sandbox` or `Production` environments. A `Sandbox Bank` will be backed by stubbed data and process flows. For instance, funding source transfer processes as well as trades will be simulated rather than performed, however asset prices are representative of real-world values. You have an unlimited amount of simulated fiat currency for testing purposes.  **Customers**  `Customers` represent your banking users on the platform. At present, we offer support for `Individuals` as Customers.  `Customers` must be verified (i.e., KYC'd) in our system before they can play any part on the platform, which means they must have an associated and a passing `Identity Verification`. See the Identity Verifications section for more details on how a customer can be verified.  `Customers` must also have an `Account` to be able to transact, in the desired asset class. See the Accounts APIs for more details on setting up accounts for the customer. 

The version of the OpenAPI document: v0.129.1925
Contact: support@cybrid.app
Generated by: https://openapi-generator.tech
Generator version: 7.28.0

=end

require 'cgi/escape'

module CybridApiBank
  class ExternalBankAccountsBankApi
    attr_accessor :api_client

    def initialize(api_client = ApiClient.default)
      @api_client = api_client
    end
    # Create ExternalBankAccount
    # Create an ExternalBankAccount.  ## Account creation  Accounts can be created for a Bank or a Customer.  To create accounts for your Bank, omit the `customer_guid` parameter in the request body. To create accounts for your Customers, include the `customer_guid` parameter in the request body.  ## State  | State | Description | |-------|-------------| | storing | The Platform is storing the external bank account details in our private store | | completed | The Platform has created the external bank account | | unverified | The external bank account is created, but it has not yet been verified | | failed | The Platform was not able to successfully create the external bank account | | refresh_required | The Platform has created the external bank account, but needs to be refreshed | | deleting | The Platform is deleting the external bank account | | deleted | The Platform has deleted the external bank account | | pending | The Platform is verifying that the account holder owns the external bank account | | reviewing | Ownership could not be confirmed automatically and the verification is under review | | expired | The ownership verification or compliance review lapsed before it was completed, so the account was never verified |  ## Failure codes  | Code | Description | |------|-------------| | invalid_routing_number | The provided routing number is invalid | | invalid_account_number | The account number is invalid | | invalid_account_type | The account type is invalid | | duplicate | An account with the same details already exists | | plaid_processor_token | An account could not be created due to an invalid Plaid processor token or an error with Plaid | | plaid_multiple_accounts | The supplied Plaid token is associated with multiple accounts. Must only be a single account. | | create_failed | The bank account and associated holder could not be created correctly | | unverified_counterparty | The counterparty account is unverified | | legal_entity_incomplete_pii | The financial institution could not create the account because the information held for the account holder is insufficient. For a counterparty-owned account, re-create the counterparty with the required information; for a customer-owned or bank-owned account, contact Cybrid Support -- those records cannot be corrected through the API. | | missing_holder_info | The account holder's details could not be determined. On a `plaid` account the linked financial institution did not return an account holder name; re-link the account or create it with `account_kind: raw_routing_details`. On a customer- or bank-owned `raw_routing_details` account, `counterparty_name` or `counterparty_address` was omitted; supply both and retry. | | ownership_mismatch | The account holder could not be shown to own the external bank account, either because the holder name did not match or because a reviewer denied the verification | | compliance_rejection | Compliance reviewed the account holder and declined the external bank account; contact Cybrid Support |  ## Sandbox simulation  On `2026-09-01`+, in sandbox only, `expected_behaviours` lets you deterministically drive the holder-name-match outcome instead of aligning your KYC/KYB data with Plaid's fixed sandbox identity: `passed_immediately` or `failed_immediately`. It is accepted and ignored on account kinds whose plan runs no holder-name match (for example, a bank-owned account), and on every counterparty account. Outside of sandbox the parameter is rejected with a 400.  A simulated `passed_immediately` writes the same compliance decision a real pass would, and can move a customer to Tier Basic -- it is a stand-in for the check, not a bypass of its consequences.  Required scope: **external_bank_accounts:execute**
    # @param post_external_bank_account_bank_model [PostExternalBankAccountBankModel] 
    # @param [Hash] opts the optional parameters
    # @option opts [String] :idempotency_key A unique key, such as a UUID, that identifies this request and any retries of it.
    # @return [ExternalBankAccountBankModel]
    def create_external_bank_account(post_external_bank_account_bank_model, opts = {})
      data, _status_code, _headers = create_external_bank_account_with_http_info(post_external_bank_account_bank_model, opts)
      data
    end

    # Create ExternalBankAccount
    # Create an ExternalBankAccount.  ## Account creation  Accounts can be created for a Bank or a Customer.  To create accounts for your Bank, omit the &#x60;customer_guid&#x60; parameter in the request body. To create accounts for your Customers, include the &#x60;customer_guid&#x60; parameter in the request body.  ## State  | State | Description | |-------|-------------| | storing | The Platform is storing the external bank account details in our private store | | completed | The Platform has created the external bank account | | unverified | The external bank account is created, but it has not yet been verified | | failed | The Platform was not able to successfully create the external bank account | | refresh_required | The Platform has created the external bank account, but needs to be refreshed | | deleting | The Platform is deleting the external bank account | | deleted | The Platform has deleted the external bank account | | pending | The Platform is verifying that the account holder owns the external bank account | | reviewing | Ownership could not be confirmed automatically and the verification is under review | | expired | The ownership verification or compliance review lapsed before it was completed, so the account was never verified |  ## Failure codes  | Code | Description | |------|-------------| | invalid_routing_number | The provided routing number is invalid | | invalid_account_number | The account number is invalid | | invalid_account_type | The account type is invalid | | duplicate | An account with the same details already exists | | plaid_processor_token | An account could not be created due to an invalid Plaid processor token or an error with Plaid | | plaid_multiple_accounts | The supplied Plaid token is associated with multiple accounts. Must only be a single account. | | create_failed | The bank account and associated holder could not be created correctly | | unverified_counterparty | The counterparty account is unverified | | legal_entity_incomplete_pii | The financial institution could not create the account because the information held for the account holder is insufficient. For a counterparty-owned account, re-create the counterparty with the required information; for a customer-owned or bank-owned account, contact Cybrid Support -- those records cannot be corrected through the API. | | missing_holder_info | The account holder&#39;s details could not be determined. On a &#x60;plaid&#x60; account the linked financial institution did not return an account holder name; re-link the account or create it with &#x60;account_kind: raw_routing_details&#x60;. On a customer- or bank-owned &#x60;raw_routing_details&#x60; account, &#x60;counterparty_name&#x60; or &#x60;counterparty_address&#x60; was omitted; supply both and retry. | | ownership_mismatch | The account holder could not be shown to own the external bank account, either because the holder name did not match or because a reviewer denied the verification | | compliance_rejection | Compliance reviewed the account holder and declined the external bank account; contact Cybrid Support |  ## Sandbox simulation  On &#x60;2026-09-01&#x60;+, in sandbox only, &#x60;expected_behaviours&#x60; lets you deterministically drive the holder-name-match outcome instead of aligning your KYC/KYB data with Plaid&#39;s fixed sandbox identity: &#x60;passed_immediately&#x60; or &#x60;failed_immediately&#x60;. It is accepted and ignored on account kinds whose plan runs no holder-name match (for example, a bank-owned account), and on every counterparty account. Outside of sandbox the parameter is rejected with a 400.  A simulated &#x60;passed_immediately&#x60; writes the same compliance decision a real pass would, and can move a customer to Tier Basic -- it is a stand-in for the check, not a bypass of its consequences.  Required scope: **external_bank_accounts:execute**
    # @param post_external_bank_account_bank_model [PostExternalBankAccountBankModel] 
    # @param [Hash] opts the optional parameters
    # @option opts [String] :idempotency_key A unique key, such as a UUID, that identifies this request and any retries of it.
    # @return [Array<(ExternalBankAccountBankModel, Integer, Hash)>] ExternalBankAccountBankModel data, response status code and response headers
    def create_external_bank_account_with_http_info(post_external_bank_account_bank_model, opts = {})
      if @api_client.config.debugging
        @api_client.config.logger.debug 'Calling API: ExternalBankAccountsBankApi.create_external_bank_account ...'
      end
      # verify the required parameter 'post_external_bank_account_bank_model' is set
      if @api_client.config.client_side_validation && post_external_bank_account_bank_model.nil?
        fail ArgumentError, "Missing the required parameter 'post_external_bank_account_bank_model' when calling ExternalBankAccountsBankApi.create_external_bank_account"
      end
      if @api_client.config.client_side_validation && !opts[:'idempotency_key'].nil? && opts[:'idempotency_key'].to_s.length > 128
        fail ArgumentError, 'invalid value for "opts[:"idempotency_key"]" when calling ExternalBankAccountsBankApi.create_external_bank_account, the character length must be smaller than or equal to 128.'
      end

      if @api_client.config.client_side_validation && !opts[:'idempotency_key'].nil? && opts[:'idempotency_key'].to_s.length < 1
        fail ArgumentError, 'invalid value for "opts[:"idempotency_key"]" when calling ExternalBankAccountsBankApi.create_external_bank_account, the character length must be greater than or equal to 1.'
      end

      pattern = Regexp.new(/^[A-Za-z0-9_:.-]+$/)
      if @api_client.config.client_side_validation && !opts[:'idempotency_key'].nil? && opts[:'idempotency_key'] !~ pattern
        fail ArgumentError, "invalid value for 'opts[:\"idempotency_key\"]' when calling ExternalBankAccountsBankApi.create_external_bank_account, must conform to the pattern #{pattern}."
      end

      # resource path
      local_var_path = '/api/external_bank_accounts'

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      # HTTP header 'Accept' (if needed)
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      # HTTP header 'Content-Type'
      content_type = @api_client.select_header_content_type(['application/json'])
      if !content_type.nil?
          header_params['Content-Type'] = content_type
      end
      header_params[:'Idempotency-Key'] = opts[:'idempotency_key'] if !opts[:'idempotency_key'].nil?

      # form parameters
      form_params = opts[:form_params] || {}

      # http body (model)
      post_body = opts[:debug_body] || @api_client.object_to_http_body(post_external_bank_account_bank_model)

      # return_type
      return_type = opts[:debug_return_type] || 'ExternalBankAccountBankModel'

      # auth_names
      auth_names = opts[:debug_auth_names] || ['oauth2', 'BearerAuth']

      new_options = opts.merge(
        :operation => :"ExternalBankAccountsBankApi.create_external_bank_account",
        :header_params => header_params,
        :query_params => query_params,
        :form_params => form_params,
        :body => post_body,
        :auth_names => auth_names,
        :return_type => return_type
      )

      data, status_code, headers = @api_client.call_api(:POST, local_var_path, new_options)
      if @api_client.config.debugging
        @api_client.config.logger.debug "API called: ExternalBankAccountsBankApi#create_external_bank_account\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      end
      return data, status_code, headers
    end

    # Delete External Bank Account
    # Deletes an external bank account.  Required scope: **external_bank_accounts:execute**
    # @param external_bank_account_guid [String] Identifier for the external bank account.
    # @param [Hash] opts the optional parameters
    # @return [ExternalBankAccountBankModel]
    def delete_external_bank_account(external_bank_account_guid, opts = {})
      data, _status_code, _headers = delete_external_bank_account_with_http_info(external_bank_account_guid, opts)
      data
    end

    # Delete External Bank Account
    # Deletes an external bank account.  Required scope: **external_bank_accounts:execute**
    # @param external_bank_account_guid [String] Identifier for the external bank account.
    # @param [Hash] opts the optional parameters
    # @return [Array<(ExternalBankAccountBankModel, Integer, Hash)>] ExternalBankAccountBankModel data, response status code and response headers
    def delete_external_bank_account_with_http_info(external_bank_account_guid, opts = {})
      if @api_client.config.debugging
        @api_client.config.logger.debug 'Calling API: ExternalBankAccountsBankApi.delete_external_bank_account ...'
      end
      # verify the required parameter 'external_bank_account_guid' is set
      if @api_client.config.client_side_validation && external_bank_account_guid.nil?
        fail ArgumentError, "Missing the required parameter 'external_bank_account_guid' when calling ExternalBankAccountsBankApi.delete_external_bank_account"
      end
      # resource path
      local_var_path = '/api/external_bank_accounts/{external_bank_account_guid}'.sub('{external_bank_account_guid}', CGI.escape(external_bank_account_guid.to_s))

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      # HTTP header 'Accept' (if needed)
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      # form parameters
      form_params = opts[:form_params] || {}

      # http body (model)
      post_body = opts[:debug_body]

      # return_type
      return_type = opts[:debug_return_type] || 'ExternalBankAccountBankModel'

      # auth_names
      auth_names = opts[:debug_auth_names] || ['oauth2', 'BearerAuth']

      new_options = opts.merge(
        :operation => :"ExternalBankAccountsBankApi.delete_external_bank_account",
        :header_params => header_params,
        :query_params => query_params,
        :form_params => form_params,
        :body => post_body,
        :auth_names => auth_names,
        :return_type => return_type
      )

      data, status_code, headers = @api_client.call_api(:DELETE, local_var_path, new_options)
      if @api_client.config.debugging
        @api_client.config.logger.debug "API called: ExternalBankAccountsBankApi#delete_external_bank_account\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      end
      return data, status_code, headers
    end

    # Get External Bank Account
    # Retrieves an external bank account.  ## ExternalBankAccount retrieval  When retrieving an external bank account and include_balances is set to true, the Platform will attempt to retrieve the balance from the account's financial institution.  If force_balance_refresh is set to true, the Platform will always attempt to retrieve the most up to date balance from the account's financial institution. If force_balance_refresh is set to false, the Platform will return the cached balance.  If while getting the balance the Platform determines that the account needs to be refreshed, the Platform will return a 422 status code with the message \"Bank account refresh required\" and the ExternalBankAccount will be put into the refresh_required state.  If while getting the balance the Platform determines that the account is no longer valid, the Platform will return a 422 status code with the message \"Bank account can no longer be used and is being deleted. It must be re-added\" and the ExternalBankAccount will be deleted.  When retrieving an external bank account and include_pii is set to true, the Platform will include the account holder's information in the response.  Account holder information and the Plaid account details (`plaid_institution_id`, `plaid_account_mask`, `plaid_account_name`) are not returned (null) for accounts linked through Plaid (account_kind `plaid` or `plaid_processor_token`). Balances are not returned (null) for `plaid` accounts, and no balance is retrieved or refreshed for them; balances are not supported for other account kinds.  Required scope: **external_bank_accounts:read** Optional scope: **external_bank_accounts:pii:read**.
    # @param external_bank_account_guid [String] Identifier for the external bank account.
    # @param [Hash] opts the optional parameters
    # @option opts [Boolean] :force_balance_refresh Force the balance on the account to be retrieved. Has no effect for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;).
    # @option opts [Boolean] :include_balances Include balance information in the response. If &#x60;force_balance_refresh&#x60; is &#x60;true&#x60;, the most up to date balance will be returned. If &#x60;force_balance_refresh&#x60; is &#x60;false&#x60;, the cached balance will be returned. &#x60;balance_updated_at&#x60; in the response will provide the timestamp the balance was last updated. Not returned (null) for &#x60;plaid&#x60; accounts and not supported for other account kinds.
    # @option opts [Boolean] :include_pii Include the account holder&#39;s PII in the response (requires **external_bank_accounts:pii:read** scope). Not returned for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;).
    # @return [ExternalBankAccountBankModel]
    def get_external_bank_account(external_bank_account_guid, opts = {})
      data, _status_code, _headers = get_external_bank_account_with_http_info(external_bank_account_guid, opts)
      data
    end

    # Get External Bank Account
    # Retrieves an external bank account.  ## ExternalBankAccount retrieval  When retrieving an external bank account and include_balances is set to true, the Platform will attempt to retrieve the balance from the account&#39;s financial institution.  If force_balance_refresh is set to true, the Platform will always attempt to retrieve the most up to date balance from the account&#39;s financial institution. If force_balance_refresh is set to false, the Platform will return the cached balance.  If while getting the balance the Platform determines that the account needs to be refreshed, the Platform will return a 422 status code with the message \&quot;Bank account refresh required\&quot; and the ExternalBankAccount will be put into the refresh_required state.  If while getting the balance the Platform determines that the account is no longer valid, the Platform will return a 422 status code with the message \&quot;Bank account can no longer be used and is being deleted. It must be re-added\&quot; and the ExternalBankAccount will be deleted.  When retrieving an external bank account and include_pii is set to true, the Platform will include the account holder&#39;s information in the response.  Account holder information and the Plaid account details (&#x60;plaid_institution_id&#x60;, &#x60;plaid_account_mask&#x60;, &#x60;plaid_account_name&#x60;) are not returned (null) for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;). Balances are not returned (null) for &#x60;plaid&#x60; accounts, and no balance is retrieved or refreshed for them; balances are not supported for other account kinds.  Required scope: **external_bank_accounts:read** Optional scope: **external_bank_accounts:pii:read**.
    # @param external_bank_account_guid [String] Identifier for the external bank account.
    # @param [Hash] opts the optional parameters
    # @option opts [Boolean] :force_balance_refresh Force the balance on the account to be retrieved. Has no effect for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;).
    # @option opts [Boolean] :include_balances Include balance information in the response. If &#x60;force_balance_refresh&#x60; is &#x60;true&#x60;, the most up to date balance will be returned. If &#x60;force_balance_refresh&#x60; is &#x60;false&#x60;, the cached balance will be returned. &#x60;balance_updated_at&#x60; in the response will provide the timestamp the balance was last updated. Not returned (null) for &#x60;plaid&#x60; accounts and not supported for other account kinds.
    # @option opts [Boolean] :include_pii Include the account holder&#39;s PII in the response (requires **external_bank_accounts:pii:read** scope). Not returned for accounts linked through Plaid (account_kind &#x60;plaid&#x60; or &#x60;plaid_processor_token&#x60;).
    # @return [Array<(ExternalBankAccountBankModel, Integer, Hash)>] ExternalBankAccountBankModel data, response status code and response headers
    def get_external_bank_account_with_http_info(external_bank_account_guid, opts = {})
      if @api_client.config.debugging
        @api_client.config.logger.debug 'Calling API: ExternalBankAccountsBankApi.get_external_bank_account ...'
      end
      # verify the required parameter 'external_bank_account_guid' is set
      if @api_client.config.client_side_validation && external_bank_account_guid.nil?
        fail ArgumentError, "Missing the required parameter 'external_bank_account_guid' when calling ExternalBankAccountsBankApi.get_external_bank_account"
      end
      # resource path
      local_var_path = '/api/external_bank_accounts/{external_bank_account_guid}'.sub('{external_bank_account_guid}', CGI.escape(external_bank_account_guid.to_s))

      # query parameters
      query_params = opts[:query_params] || {}
      query_params[:'force_balance_refresh'] = opts[:'force_balance_refresh'] if !opts[:'force_balance_refresh'].nil?
      query_params[:'include_balances'] = opts[:'include_balances'] if !opts[:'include_balances'].nil?
      query_params[:'include_pii'] = opts[:'include_pii'] if !opts[:'include_pii'].nil?

      # header parameters
      header_params = opts[:header_params] || {}
      # HTTP header 'Accept' (if needed)
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      # form parameters
      form_params = opts[:form_params] || {}

      # http body (model)
      post_body = opts[:debug_body]

      # return_type
      return_type = opts[:debug_return_type] || 'ExternalBankAccountBankModel'

      # auth_names
      auth_names = opts[:debug_auth_names] || ['oauth2', 'BearerAuth']

      new_options = opts.merge(
        :operation => :"ExternalBankAccountsBankApi.get_external_bank_account",
        :header_params => header_params,
        :query_params => query_params,
        :form_params => form_params,
        :body => post_body,
        :auth_names => auth_names,
        :return_type => return_type
      )

      data, status_code, headers = @api_client.call_api(:GET, local_var_path, new_options)
      if @api_client.config.debugging
        @api_client.config.logger.debug "API called: ExternalBankAccountsBankApi#get_external_bank_account\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      end
      return data, status_code, headers
    end

    # Get external bank accounts list
    # Retrieves a listing of external bank accounts. Records are sorted by creation date in descending order.  Required scope: **external_bank_accounts:read**
    # @param [Hash] opts the optional parameters
    # @option opts [Integer] :page The page index to retrieve.
    # @option opts [Integer] :per_page The number of entities per page to return.
    # @option opts [String] :guid Comma separated external_bank_account_guids to list external_bank_accounts for.
    # @option opts [String] :external_id Comma separated external_ids to list external bank accounts for.
    # @option opts [String] :bank_guid Comma separated bank_guids to list external_bank_accounts for.
    # @option opts [String] :customer_guid Comma separated customer_guids to list external_bank_accounts for.
    # @option opts [String] :counterparty_guid Comma separated counterparty_guids to list external_bank_accounts for.
    # @option opts [String] :holder_guid Comma separated guids of the direct holder (customer, counterparty or bank) to list external_bank_accounts for. A customer guid matches only the external_bank_accounts the customer holds itself, not those of its counterparties.
    # @option opts [String] :asset Comma separated assets to list external_bank_accounts for.
    # @option opts [String] :state Comma separated states to list external_bank_accounts for. Filtering by \&quot;completed\&quot; and \&quot;unverified\&quot; states is only supported for individual customer accounts.
    # @return [ExternalBankAccountListBankModel]
    def list_external_bank_accounts(opts = {})
      data, _status_code, _headers = list_external_bank_accounts_with_http_info(opts)
      data
    end

    # Get external bank accounts list
    # Retrieves a listing of external bank accounts. Records are sorted by creation date in descending order.  Required scope: **external_bank_accounts:read**
    # @param [Hash] opts the optional parameters
    # @option opts [Integer] :page The page index to retrieve.
    # @option opts [Integer] :per_page The number of entities per page to return.
    # @option opts [String] :guid Comma separated external_bank_account_guids to list external_bank_accounts for.
    # @option opts [String] :external_id Comma separated external_ids to list external bank accounts for.
    # @option opts [String] :bank_guid Comma separated bank_guids to list external_bank_accounts for.
    # @option opts [String] :customer_guid Comma separated customer_guids to list external_bank_accounts for.
    # @option opts [String] :counterparty_guid Comma separated counterparty_guids to list external_bank_accounts for.
    # @option opts [String] :holder_guid Comma separated guids of the direct holder (customer, counterparty or bank) to list external_bank_accounts for. A customer guid matches only the external_bank_accounts the customer holds itself, not those of its counterparties.
    # @option opts [String] :asset Comma separated assets to list external_bank_accounts for.
    # @option opts [String] :state Comma separated states to list external_bank_accounts for. Filtering by \&quot;completed\&quot; and \&quot;unverified\&quot; states is only supported for individual customer accounts.
    # @return [Array<(ExternalBankAccountListBankModel, Integer, Hash)>] ExternalBankAccountListBankModel data, response status code and response headers
    def list_external_bank_accounts_with_http_info(opts = {})
      if @api_client.config.debugging
        @api_client.config.logger.debug 'Calling API: ExternalBankAccountsBankApi.list_external_bank_accounts ...'
      end
      if @api_client.config.client_side_validation && !opts[:'page'].nil? && opts[:'page'] > 1000000
        fail ArgumentError, 'invalid value for "opts[:"page"]" when calling ExternalBankAccountsBankApi.list_external_bank_accounts, must be smaller than or equal to 1000000.'
      end

      if @api_client.config.client_side_validation && !opts[:'page'].nil? && opts[:'page'] < 0
        fail ArgumentError, 'invalid value for "opts[:"page"]" when calling ExternalBankAccountsBankApi.list_external_bank_accounts, must be greater than or equal to 0.'
      end

      if @api_client.config.client_side_validation && !opts[:'per_page'].nil? && opts[:'per_page'] > 100
        fail ArgumentError, 'invalid value for "opts[:"per_page"]" when calling ExternalBankAccountsBankApi.list_external_bank_accounts, must be smaller than or equal to 100.'
      end

      if @api_client.config.client_side_validation && !opts[:'per_page'].nil? && opts[:'per_page'] < 1
        fail ArgumentError, 'invalid value for "opts[:"per_page"]" when calling ExternalBankAccountsBankApi.list_external_bank_accounts, must be greater than or equal to 1.'
      end

      # resource path
      local_var_path = '/api/external_bank_accounts'

      # query parameters
      query_params = opts[:query_params] || {}
      query_params[:'page'] = opts[:'page'] if !opts[:'page'].nil?
      query_params[:'per_page'] = opts[:'per_page'] if !opts[:'per_page'].nil?
      query_params[:'guid'] = opts[:'guid'] if !opts[:'guid'].nil?
      query_params[:'external_id'] = opts[:'external_id'] if !opts[:'external_id'].nil?
      query_params[:'bank_guid'] = opts[:'bank_guid'] if !opts[:'bank_guid'].nil?
      query_params[:'customer_guid'] = opts[:'customer_guid'] if !opts[:'customer_guid'].nil?
      query_params[:'counterparty_guid'] = opts[:'counterparty_guid'] if !opts[:'counterparty_guid'].nil?
      query_params[:'holder_guid'] = opts[:'holder_guid'] if !opts[:'holder_guid'].nil?
      query_params[:'asset'] = opts[:'asset'] if !opts[:'asset'].nil?
      query_params[:'state'] = opts[:'state'] if !opts[:'state'].nil?

      # header parameters
      header_params = opts[:header_params] || {}
      # HTTP header 'Accept' (if needed)
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      # form parameters
      form_params = opts[:form_params] || {}

      # http body (model)
      post_body = opts[:debug_body]

      # return_type
      return_type = opts[:debug_return_type] || 'ExternalBankAccountListBankModel'

      # auth_names
      auth_names = opts[:debug_auth_names] || ['oauth2', 'BearerAuth']

      new_options = opts.merge(
        :operation => :"ExternalBankAccountsBankApi.list_external_bank_accounts",
        :header_params => header_params,
        :query_params => query_params,
        :form_params => form_params,
        :body => post_body,
        :auth_names => auth_names,
        :return_type => return_type
      )

      data, status_code, headers = @api_client.call_api(:GET, local_var_path, new_options)
      if @api_client.config.debugging
        @api_client.config.logger.debug "API called: ExternalBankAccountsBankApi#list_external_bank_accounts\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      end
      return data, status_code, headers
    end

    # Patch ExternalBankAccount
    # Patch an external bank account.  Required scope: **external_bank_accounts:write**
    # @param external_bank_account_guid [String] Identifier for the external bank account.
    # @param patch_external_bank_account_bank_model [PatchExternalBankAccountBankModel] 
    # @param [Hash] opts the optional parameters
    # @return [ExternalBankAccountBankModel]
    def patch_external_bank_account(external_bank_account_guid, patch_external_bank_account_bank_model, opts = {})
      data, _status_code, _headers = patch_external_bank_account_with_http_info(external_bank_account_guid, patch_external_bank_account_bank_model, opts)
      data
    end

    # Patch ExternalBankAccount
    # Patch an external bank account.  Required scope: **external_bank_accounts:write**
    # @param external_bank_account_guid [String] Identifier for the external bank account.
    # @param patch_external_bank_account_bank_model [PatchExternalBankAccountBankModel] 
    # @param [Hash] opts the optional parameters
    # @return [Array<(ExternalBankAccountBankModel, Integer, Hash)>] ExternalBankAccountBankModel data, response status code and response headers
    def patch_external_bank_account_with_http_info(external_bank_account_guid, patch_external_bank_account_bank_model, opts = {})
      if @api_client.config.debugging
        @api_client.config.logger.debug 'Calling API: ExternalBankAccountsBankApi.patch_external_bank_account ...'
      end
      # verify the required parameter 'external_bank_account_guid' is set
      if @api_client.config.client_side_validation && external_bank_account_guid.nil?
        fail ArgumentError, "Missing the required parameter 'external_bank_account_guid' when calling ExternalBankAccountsBankApi.patch_external_bank_account"
      end
      # verify the required parameter 'patch_external_bank_account_bank_model' is set
      if @api_client.config.client_side_validation && patch_external_bank_account_bank_model.nil?
        fail ArgumentError, "Missing the required parameter 'patch_external_bank_account_bank_model' when calling ExternalBankAccountsBankApi.patch_external_bank_account"
      end
      # resource path
      local_var_path = '/api/external_bank_accounts/{external_bank_account_guid}'.sub('{external_bank_account_guid}', CGI.escape(external_bank_account_guid.to_s))

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      # HTTP header 'Accept' (if needed)
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      # HTTP header 'Content-Type'
      content_type = @api_client.select_header_content_type(['application/json'])
      if !content_type.nil?
          header_params['Content-Type'] = content_type
      end

      # form parameters
      form_params = opts[:form_params] || {}

      # http body (model)
      post_body = opts[:debug_body] || @api_client.object_to_http_body(patch_external_bank_account_bank_model)

      # return_type
      return_type = opts[:debug_return_type] || 'ExternalBankAccountBankModel'

      # auth_names
      auth_names = opts[:debug_auth_names] || ['oauth2', 'BearerAuth']

      new_options = opts.merge(
        :operation => :"ExternalBankAccountsBankApi.patch_external_bank_account",
        :header_params => header_params,
        :query_params => query_params,
        :form_params => form_params,
        :body => post_body,
        :auth_names => auth_names,
        :return_type => return_type
      )

      data, status_code, headers = @api_client.call_api(:PATCH, local_var_path, new_options)
      if @api_client.config.debugging
        @api_client.config.logger.debug "API called: ExternalBankAccountsBankApi#patch_external_bank_account\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      end
      return data, status_code, headers
    end
  end
end

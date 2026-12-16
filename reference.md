# Reference
## VehicleLookups
<details><summary><code>client.vehicle_lookups.<a href="/lib/yasminaai/vehicle_lookups/client.rb">list_vehicle_makers</a>() -> Internal::Types::Array[Yasminaai::Types::VehicleLookupItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns vehicle makers that have at least one model. Use the returned code when requesting a quote with a customs number.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.vehicle_lookups.list_vehicle_makers(q: "Toyota")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**q:** `String` — Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::VehicleLookups::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.vehicle_lookups.<a href="/lib/yasminaai/vehicle_lookups/client.rb">list_vehicle_models</a>() -> Internal::Types::Array[Yasminaai::Types::VehicleLookupItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns models belonging to the selected maker. The model code submitted in a customs-number quote must belong to its maker code.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.vehicle_lookups.list_vehicle_models(
  maker_code: 101,
  q: "Toyota"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**maker_code:** `Integer` — Maker code returned by GET /vehicle-makers.
    
</dd>
</dl>

<dl>
<dd>

**q:** `String` — Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::VehicleLookups::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.vehicle_lookups.<a href="/lib/yasminaai/vehicle_lookups/client.rb">list_vehicle_body_types</a>() -> Internal::Types::Array[Yasminaai::Types::VehicleLookupItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns body types accepted when requesting a quote with a customs number.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.vehicle_lookups.list_vehicle_body_types(q: "Toyota")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**q:** `String` — Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::VehicleLookups::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Quotes
<details><summary><code>client.quotes.<a href="/lib/yasminaai/quotes/client.rb">show_quote</a>(id) -> Yasminaai::Types::QuoteResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.quotes.show_quote(id: 1)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::Quotes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/lib/yasminaai/quotes/client.rb">delete_quote</a>(id) -> Yasminaai::Quotes::Types::DeleteQuoteRequestsIDResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.quotes.delete_quote(id: 1)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::Quotes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/lib/yasminaai/quotes/client.rb">list_quotes</a>() -> Yasminaai::Types::PaginatedQuoteResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.quotes.list_quotes(
  owner_id: "1234567890",
  date_from: "2026-06-01",
  date_to: "2026-06-30",
  per_page: 10,
  include_aggregates: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**owner_id:** `String` — Returns only the quote requests of this owner: the `owner_id` you sent when you requested the quotes.
    
</dd>
</dl>

<dl>
<dd>

**date_from:** `String` — Inclusive lower bound for quote request creation date.
    
</dd>
</dl>

<dl>
<dd>

**date_to:** `String` — Inclusive upper bound for quote request creation date.
    
</dd>
</dl>

<dl>
<dd>

**per_page:** `Integer` — Number of quote requests to return per page.
    
</dd>
</dl>

<dl>
<dd>

**include_aggregates:** `Internal::Types::Boolean` — When true, includes quote request totals and monthly buckets for the filtered result set.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::Quotes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/lib/yasminaai/quotes/client.rb">request_quotes</a>(request) -> Yasminaai::Types::QuoteResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

For getting prices with benefits. 
The Quote IDs can be used later to issue a policy
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.quotes.request_quotes(
  otp: "1234",
  owner_id: "7001234567",
  authorized_person_id: "1012345678",
  email: "fleet@example.com",
  phone: "0500000000",
  car_sequence_number: "123456789",
  is_ownership_transfer: false,
  car_estimated_cost: 45000,
  car_model_year: 2024,
  drivers: [{
    owner_id: "2345678901",
    birthdate: "1990-03-15",
    driving_percentage: 100
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**accept_language:** `Yasminaai::Quotes::Types::PostQuoteRequestsRequestAcceptLanguage` — Set to ar to receive Arabic-localized quote content.
    
</dd>
</dl>

<dl>
<dd>

**otp:** `String` — The OTP received by the customer from the Request OTP API
    
</dd>
</dl>

<dl>
<dd>

**owner_id:** `String` — The buyer's ID, 10 digits. For a person: a national ID (starts with 1 for Saudi nationals) or an Iqama ID (starts with 2 for residents). For a company (SME Motor): its Commercial Registration number (starts with 7), together with authorized_person_id and drivers.
    
</dd>
</dl>

<dl>
<dd>

**authorized_person_id:** `String` — Company buyer only (owner_id starts with 7), and required then: the national ID or Iqama ID of the person authorized to act for the company, who verifies by OTP and signs. Not accepted for an individual buyer.
    
</dd>
</dl>

<dl>
<dd>

**email:** `String` — Email address must be valid and belongs to the customer
    
</dd>
</dl>

<dl>
<dd>

**phone:** `String` — Phone number must start with 05 and be 10 digits
    
</dd>
</dl>

<dl>
<dd>

**birthdate:** `String` — Individual buyer only, and required then: the owner's birthdate in YYYY-MM-DD format. For a Saudi national ID (starts with 1) give the Hijri (Umm al-Qura) date printed on the ID, for example 1409-09-14; for an Iqama ID (starts with 2) give a Gregorian date. The owner must be between 18 and 110 years old. A company buyer (owner_id starts with 7) has no birthdate: each of its drivers carries their own, and one sent for a company is ignored.
    
</dd>
</dl>

<dl>
<dd>

**car_sequence_number:** `String` — Car sequence number must be 5 to 10 digits
    
</dd>
</dl>

<dl>
<dd>

**custom_number:** `String` — Customs card number between 100000 and 9999999999 for an imported vehicle. When provided, maker_code, model_code, and body_type_code are required, and car_sequence_number must be omitted.
    
</dd>
</dl>

<dl>
<dd>

**maker_code:** `Integer` — Required with custom_number. Use a code returned by GET /vehicle-makers.
    
</dd>
</dl>

<dl>
<dd>

**model_code:** `Integer` — Required with custom_number. Use a code returned by GET /vehicle-models for the selected maker_code.
    
</dd>
</dl>

<dl>
<dd>

**body_type_code:** `Integer` — Required with custom_number. Use a code returned by GET /vehicle-body-types.
    
</dd>
</dl>

<dl>
<dd>

**is_ownership_transfer:** `Internal::Types::Boolean` — Indicates if the ownership is being transferred
    
</dd>
</dl>

<dl>
<dd>

**current_car_owner_id:** `String` — Required if is_ownership_transfer is true; the current owner's national ID (starts with 1) or Iqama ID (starts with 2). Must be exactly 10 digits.
    
</dd>
</dl>

<dl>
<dd>

**car_estimated_cost:** `Integer` — Estimated cost of the car
    
</dd>
</dl>

<dl>
<dd>

**car_model_year:** `Integer` — Car model year between 1950 and next year
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Desired policy start date in YYYY-MM-DD. Must be between tomorrow and 28 days from today (inclusive). The platform validates this range server-side.
    
</dd>
</dl>

<dl>
<dd>

**drivers:** `Internal::Types::Array[Yasminaai::Quotes::Types::PostQuoteRequestsRequestDriversItem]` — List of drivers for the vehicle, up to four. Optional for an individual buyer: when provided, the owner must be among the drivers with at least 25%; when omitted, the owner is the sole driver at 100%. Required for a company buyer (owner_id starts with 7), with at least one driver: a company cannot drive, and its authorized person is not assumed to drive, so list exactly who does. In both cases the driving_percentage values must add up to 100.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::Quotes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/lib/yasminaai/quotes/client.rb">upload_vehicle_photos</a>(id, request) -> Yasminaai::Quotes::Types::PostQuoteRequestsIDAttachmentsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Uploads the five vehicle photos required for comprehensive cover and registers them with the insurance provider against the selected quote. Call it before requesting the payment OTP: the provider downloads and checks every image during this call, so a photo it cannot read is rejected while the customer can still retake it, rather than after they have paid. All five are required together — a partial set is rejected. The provider keeps the first set of photos it accepts for a vehicle, so a later upload for the same vehicle still returns 200 with `already_registered: true` and leaves the registered photos as they are. The quote_price_id must belong to a comprehensive quote. In the embedded flow, photos stored with Store vehicle photos for an embed session are registered by the embed itself; you do not call this endpoint.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.quotes.upload_vehicle_photos(id: 11)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `Integer` — ID of the quote request the photos belong to
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::Quotes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## EmbedSessions
<details><summary><code>client.embed_sessions.<a href="/lib/yasminaai/embed_sessions/client.rb">create_embed_session</a>(request) -> Yasminaai::Types::EmbedSession</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Requests quotes and opens an embeddable session on them in one call, and returns a URL to put in an iframe or a WebView. Takes everything Request Quotes takes, plus where the session will run.

The customer compares quotes, chooses add-ons, gives a payout account, uploads vehicle photos and verifies by OTP inside the embed. The issued policy and its payment link are handed back to your page or your app.

To show the quotes again after the hour is up, call this again with the same payload. The quote OTP stays valid for hours, so the customer is not asked to verify twice.

Register the sites and app links a session may be opened for in API Management first.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.embed_sessions.create_embed_session(
  otp: "1234",
  owner_id: "7001234567",
  authorized_person_id: "1012345678",
  email: "fleet@example.com",
  phone: "0500000000",
  car_sequence_number: "123456789",
  is_ownership_transfer: false,
  car_estimated_cost: 45000,
  car_model_year: 2024,
  drivers: [{
    owner_id: "2345678901",
    birthdate: "1990-03-15",
    driving_percentage: 100
  }],
  platform: "web",
  parent_origin: "https://www.example.com"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**otp:** `String` — The OTP received by the customer from the Request OTP API
    
</dd>
</dl>

<dl>
<dd>

**owner_id:** `String` — The buyer's ID, 10 digits. For a person: a national ID (starts with 1 for Saudi nationals) or an Iqama ID (starts with 2 for residents). For a company (SME Motor): its Commercial Registration number (starts with 7), together with authorized_person_id and drivers.
    
</dd>
</dl>

<dl>
<dd>

**authorized_person_id:** `String` — Company buyer only (owner_id starts with 7), and required then: the national ID or Iqama ID of the person authorized to act for the company, who verifies by OTP and signs. Not accepted for an individual buyer.
    
</dd>
</dl>

<dl>
<dd>

**email:** `String` — Email address must be valid and belongs to the customer
    
</dd>
</dl>

<dl>
<dd>

**phone:** `String` — Phone number must start with 05 and be 10 digits
    
</dd>
</dl>

<dl>
<dd>

**birthdate:** `String` — Individual buyer only, and required then: the owner's birthdate in YYYY-MM-DD format. For a Saudi national ID (starts with 1) give the Hijri (Umm al-Qura) date printed on the ID, for example 1409-09-14; for an Iqama ID (starts with 2) give a Gregorian date. The owner must be between 18 and 110 years old. A company buyer (owner_id starts with 7) has no birthdate: each of its drivers carries their own, and one sent for a company is ignored.
    
</dd>
</dl>

<dl>
<dd>

**car_sequence_number:** `String` — Car sequence number must be 5 to 10 digits
    
</dd>
</dl>

<dl>
<dd>

**custom_number:** `String` — Customs card number between 100000 and 9999999999 for an imported vehicle. When provided, maker_code, model_code, and body_type_code are required, and car_sequence_number must be omitted.
    
</dd>
</dl>

<dl>
<dd>

**maker_code:** `Integer` — Required with custom_number. Use a code returned by GET /vehicle-makers.
    
</dd>
</dl>

<dl>
<dd>

**model_code:** `Integer` — Required with custom_number. Use a code returned by GET /vehicle-models for the selected maker_code.
    
</dd>
</dl>

<dl>
<dd>

**body_type_code:** `Integer` — Required with custom_number. Use a code returned by GET /vehicle-body-types.
    
</dd>
</dl>

<dl>
<dd>

**is_ownership_transfer:** `Internal::Types::Boolean` — Indicates if the ownership is being transferred
    
</dd>
</dl>

<dl>
<dd>

**current_car_owner_id:** `String` — Required if is_ownership_transfer is true; the current owner's national ID (starts with 1) or Iqama ID (starts with 2). Must be exactly 10 digits.
    
</dd>
</dl>

<dl>
<dd>

**car_estimated_cost:** `Integer` — Estimated cost of the car
    
</dd>
</dl>

<dl>
<dd>

**car_model_year:** `Integer` — Car model year between 1950 and next year
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Desired policy start date in YYYY-MM-DD. Must be between tomorrow and 28 days from today (inclusive). The platform validates this range server-side.
    
</dd>
</dl>

<dl>
<dd>

**drivers:** `Internal::Types::Array[Yasminaai::EmbedSessions::Types::PostEmbedSessionsRequestDriversItem]` — List of drivers for the vehicle, up to four. Optional for an individual buyer: when provided, the owner must be among the drivers with at least 25%; when omitted, the owner is the sole driver at 100%. Required for a company buyer (owner_id starts with 7), with at least one driver: a company cannot drive, and its authorized person is not assumed to drive, so list exactly who does. In both cases the driving_percentage values must add up to 100.
    
</dd>
</dl>

<dl>
<dd>

**platform:** `Yasminaai::EmbedSessions::Types::PostEmbedSessionsRequestPlatform` — Where the session will run. `web` for an iframe, `webview` for a mobile app. There is no default: each one requires a different field below.
    
</dd>
</dl>

<dl>
<dd>

**parent_origin:** `String` — Web only, and required there. The site the iframe will sit on: scheme and domain with nothing after it. Must be one of the iframe hosts registered in API Management. Prohibited for a webview, which has no origin.
    
</dd>
</dl>

<dl>
<dd>

**deep_link:** `String` — WebView only, and required there. Where your app is reopened once the policy is issued, with `?yasmina_policy_id=` added. Must be one of the deep links registered in API Management. Prohibited for the web, which is handed the policy by postMessage instead.
    
</dd>
</dl>

<dl>
<dd>

**redirect_url:** `String` — Optional. Where the customer gets redirected once a successful purchase is made. Include policyID in a query string and it is replaced with the policy's id. Must be on one of your iframe hosts, or one of your deep links for a WebView. Left out, the customer is redirected to the Yasmina confirmation page.
    
</dd>
</dl>

<dl>
<dd>

**locale:** `Yasminaai::EmbedSessions::Types::PostEmbedSessionsRequestLocale` — The language the embed opens in. Defaults to the customer's browser.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::EmbedSessions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.embed_sessions.<a href="/lib/yasminaai/embed_sessions/client.rb">show_embed_session</a>(id) -> Yasminaai::EmbedSessions::Types::GetEmbedSessionsIDResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a session you created earlier, including its URL and whether it has expired.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.embed_sessions.show_embed_session(id: 1)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `Integer` — The session id returned when it was created.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::EmbedSessions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.embed_sessions.<a href="/lib/yasminaai/embed_sessions/client.rb">store_vehicle_photos_for_an_embed_session</a>(id, request) -> Yasminaai::EmbedSessions::Types::PostEmbedSessionsIDPhotosResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

**Embedded flow only.** If your site or app already holds the five vehicle photos comprehensive cover needs, hand them over here after opening the session and before the customer opens the embed. The customer is then not asked to upload photos inside the frame: Yasmina registers this set with the insurance provider itself, against whichever quotation the customer picks.

Same files and limits as Upload vehicle photos, without a `quote_price_id`. The photos are checked and stored only; nothing is sent to the provider by this call. All five are required together, and calling it again replaces the stored set.

Do not use this from a server-to-server integration: there, upload the photos against the selected quote with Upload vehicle photos.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.embed_sessions.store_vehicle_photos_for_an_embed_session(id: 1)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `Integer` — The session id returned when it was created.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::EmbedSessions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Policies
<details><summary><code>client.policies.<a href="/lib/yasminaai/policies/client.rb">show_policy</a>(car_policy) -> Yasminaai::Types::Policy</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Show a specific policy
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.policies.show_policy(car_policy: 1)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**car_policy:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::Policies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.policies.<a href="/lib/yasminaai/policies/client.rb">list_policies</a>() -> Yasminaai::Types::PaginatedPolicyResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Listing requested policies
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.policies.list_policies(
  date_from: "2026-06-01",
  date_to: "2026-06-30",
  include_aggregates: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**quote_request_id:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**quote_price_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**provider_policy_id:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**car_sequence_number:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**new_owner_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**previous_owner_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**status:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**min_price:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**max_price:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**per_page:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**date_from:** `String` — Inclusive lower bound for the policy date. For issued policies (`status=1`), this filters by `uploaded_at` (the provider policy issue timestamp) and falls back to `created_at` when `uploaded_at` is unavailable. For other statuses, this filters by `created_at`.
    
</dd>
</dl>

<dl>
<dd>

**date_to:** `String` — Inclusive upper bound for the policy date. For issued policies (`status=1`), this filters by `uploaded_at` (the provider policy issue timestamp) and falls back to `created_at` when `uploaded_at` is unavailable. For other statuses, this filters by `created_at`.
    
</dd>
</dl>

<dl>
<dd>

**include_aggregates:** `Internal::Types::Boolean` — When true, includes policy totals, total price, and monthly buckets for the filtered result set.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::Policies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.policies.<a href="/lib/yasminaai/policies/client.rb">issue_policy</a>(request) -> Yasminaai::Types::Policy</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

For issuing a new policy
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.policies.issue_policy(
  otp: "1234",
  quote_request_id: 123,
  quote_reference_id: "550e8400-e29b-41d4-a716-446655440000",
  quote_price_id: "550e8400-e29b-41d4-a716-446655440001"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**otp:** `String` — The OTP received by the customer from the Issue OTP API
    
</dd>
</dl>

<dl>
<dd>

**quote_request_id:** `Integer` — ID of the car quote request
    
</dd>
</dl>

<dl>
<dd>

**quote_reference_id:** `String` — Unique identifier for the quote reference ID (coming from POST /quote-requests)
    
</dd>
</dl>

<dl>
<dd>

**quote_price_id:** `String` — Unique identifier for the quote price ID that exists inside a quote item (coming from POST /quote-requests)
    
</dd>
</dl>

<dl>
<dd>

**benefits:** `Internal::Types::Array[String]` — List of benefit UUIDs
    
</dd>
</dl>

<dl>
<dd>

**extra_fields:** `Internal::Types::Hash[String, Object]` — Optional free-form object with additional fields. Total JSON-encoded size must not exceed 255 characters.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::Policies::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## OtPs
<details><summary><code>client.ot_ps.<a href="/lib/yasminaai/ot_ps/client.rb">request_otp_for_quote_verification</a>(request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sends a quote verification OTP to the provided email and phone number. The OTP remains valid for 8 hours and can be reused for multiple quote requests during that period. Requesting a new quote OTP invalidates the previous one.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.ot_ps.request_otp_for_quote_verification(
  email: "someone@example.com",
  phone: "0501234567",
  owner_id: "1012345678"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**email:** `String` — Email address of the car owner
    
</dd>
</dl>

<dl>
<dd>

**phone:** `String` — Phone number starting with 05 and containing 10 digits
    
</dd>
</dl>

<dl>
<dd>

**owner_id:** `String` — National ID or Iqama ID of the car owner (10 digits). For a company buyer, the authorized person's ID: they receive and enter the code.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::OtPs::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.ot_ps.<a href="/lib/yasminaai/ot_ps/client.rb">request_otp_for_issuing_policy</a>(request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sends a separate policy issuance OTP. This OTP is valid for 15 minutes and must be submitted to POST /policies before it expires. The 8-hour quote OTP validity does not apply to policy issuance.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.ot_ps.request_otp_for_issuing_policy(
  email: "someone@example.com",
  phone: "0501234567",
  owner_id: "1012345678",
  quote_request_id: 123,
  quote_reference_id: "550e8400-e29b-41d4-a716-446655440000",
  quote_price_id: "550e8400-e29b-41d4-a716-446655440001",
  iban: "SA0380000000608010167519"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**email:** `String` — Email address of the car owner
    
</dd>
</dl>

<dl>
<dd>

**phone:** `String` — Phone number starting with 05 and containing 10 digits
    
</dd>
</dl>

<dl>
<dd>

**owner_id:** `String` — National ID or Iqama ID of the car owner (10 digits)
    
</dd>
</dl>

<dl>
<dd>

**quote_request_id:** `Integer` — ID of the car quote request
    
</dd>
</dl>

<dl>
<dd>

**quote_reference_id:** `String` — Unique identifier for the quote reference ID (coming from POST /quote-requests)
    
</dd>
</dl>

<dl>
<dd>

**quote_price_id:** `String` — Unique identifier for the quote price ID that exists inside a quote item (coming from POST /quote-requests)
    
</dd>
</dl>

<dl>
<dd>

**iban:** `String` — The customer's Saudi IBAN: SA followed by 22 alphanumeric characters, no spaces. It must be a valid Saudi IBAN (correct check digits), so made-up values are rejected. It is sent to the insurance provider with the payment OTP request and used to transfer claim settlements and refunds to the customer; the account is never charged.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Yasminaai::OtPs::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>


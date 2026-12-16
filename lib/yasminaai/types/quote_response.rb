# frozen_string_literal: true

module Yasminaai
  module Types
    # The quote request as stored by Yasmina. It echoes the values you sent — so a stored response is enough to
    # re-render the customer's page later — and adds the top-level `id` and the `quotes` array of provider offers.
    # Policy issuance points back at one exact selection inside this response: the top-level `id`, one
    # `quotes[].quote_reference_id`, one `quotes[].prices[].quote_price_id` from that same quote, and the
    # `quote_benefit_id` of each paid benefit the customer chose.
    class QuoteResponse < Internal::Types::Model
      field :id, -> { Integer }, optional: true, nullable: false

      field :quotes, -> { Internal::Types::Array[Yasminaai::Types::CompanyQuote] }, optional: true, nullable: false

      field :client_id, -> { String }, optional: true, nullable: false

      field :attachments, -> { Yasminaai::Types::QuoteResponseAttachments }, optional: true, nullable: false

      field :created_at, -> { String }, optional: true, nullable: false

      field :updated_at, -> { String }, optional: true, nullable: false

      field :owner_id, -> { String }, optional: true, nullable: false

      field :phone, -> { String }, optional: true, nullable: false

      field :birthdate, -> { String }, optional: true, nullable: false

      field :car_sequence_number, -> { Integer }, optional: true, nullable: false

      field :custom_number, -> { String }, optional: true, nullable: false

      field :maker_code, -> { Integer }, optional: true, nullable: false

      field :model_code, -> { Integer }, optional: true, nullable: false

      field :body_type_code, -> { Integer }, optional: true, nullable: false

      field :is_ownership_transfer, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :car_estimated_cost, -> { Integer }, optional: true, nullable: false

      field :car_model_year, -> { Integer }, optional: true, nullable: false

      field :start_date, -> { String }, optional: true, nullable: false

      field :drivers, -> { Internal::Types::Array[Yasminaai::Types::QuoteResponseDriversItem] }, optional: true, nullable: false

      field :email, -> { String }, optional: true, nullable: false

      field :current_car_owner_id, -> { String }, optional: true, nullable: false
    end
  end
end

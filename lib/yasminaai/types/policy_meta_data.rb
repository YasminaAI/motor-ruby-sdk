# frozen_string_literal: true

module Yasminaai
  module Types
    # The details the policy was issued on.
    class PolicyMetaData < Internal::Types::Model
      field :insurance_type, -> { String }, optional: true, nullable: false

      field :insurance_company, -> { String }, optional: true, nullable: false

      field :quote_request_id, -> { Integer }, optional: true, nullable: false

      field :quote_reference_id, -> { String }, optional: true, nullable: false

      field :quote_price_id, -> { String }, optional: true, nullable: false

      field :quote_expiry_date, -> { String }, optional: true, nullable: false

      field :policy_start_date, -> { String }, optional: true, nullable: false

      field :new_owner_id, -> { String }, optional: true, nullable: false

      field :previous_owner_id, -> { String }, optional: true, nullable: false

      field :car_sequence_number, -> { Integer }, optional: true, nullable: false

      field :custom_number, -> { String }, optional: true, nullable: false

      field :iban, -> { String }, optional: true, nullable: false

      field :benefits, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end

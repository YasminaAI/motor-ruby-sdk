# frozen_string_literal: true

module Yasminaai
  module Quotes
    module Types
      class PostQuoteRequestsRequest < Internal::Types::Model
        field :accept_language, -> { Yasminaai::Quotes::Types::PostQuoteRequestsRequestAcceptLanguage }, optional: true, nullable: false, api_name: "Accept-Language"

        field :otp, -> { String }, optional: false, nullable: false

        field :owner_id, -> { String }, optional: false, nullable: false

        field :authorized_person_id, -> { String }, optional: true, nullable: false

        field :email, -> { String }, optional: false, nullable: false

        field :phone, -> { String }, optional: false, nullable: false

        field :birthdate, -> { String }, optional: true, nullable: false

        field :car_sequence_number, -> { String }, optional: true, nullable: false

        field :custom_number, -> { String }, optional: true, nullable: false

        field :maker_code, -> { Integer }, optional: true, nullable: false

        field :model_code, -> { Integer }, optional: true, nullable: false

        field :body_type_code, -> { Integer }, optional: true, nullable: false

        field :is_ownership_transfer, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :current_car_owner_id, -> { String }, optional: true, nullable: false

        field :car_estimated_cost, -> { Integer }, optional: false, nullable: false

        field :car_model_year, -> { Integer }, optional: true, nullable: false

        field :start_date, -> { String }, optional: true, nullable: false

        field :drivers, -> { Internal::Types::Array[Yasminaai::Quotes::Types::PostQuoteRequestsRequestDriversItem] }, optional: true, nullable: false
      end
    end
  end
end

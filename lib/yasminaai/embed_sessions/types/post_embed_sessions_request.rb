# frozen_string_literal: true

module Yasminaai
  module EmbedSessions
    module Types
      class PostEmbedSessionsRequest < Internal::Types::Model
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

        field :drivers, -> { Internal::Types::Array[Yasminaai::EmbedSessions::Types::PostEmbedSessionsRequestDriversItem] }, optional: true, nullable: false

        field :platform, -> { Yasminaai::EmbedSessions::Types::PostEmbedSessionsRequestPlatform }, optional: false, nullable: false

        field :parent_origin, -> { String }, optional: true, nullable: false

        field :deep_link, -> { String }, optional: true, nullable: false

        field :redirect_url, -> { String }, optional: true, nullable: false

        field :locale, -> { Yasminaai::EmbedSessions::Types::PostEmbedSessionsRequestLocale }, optional: true, nullable: false
      end
    end
  end
end

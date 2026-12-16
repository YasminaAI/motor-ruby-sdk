# frozen_string_literal: true

module Yasminaai
  module EmbedSessions
    module Types
      class GetEmbedSessionsIDResponse < Internal::Types::Model
        field :id, -> { Integer }, optional: true, nullable: false

        field :quote_request_id, -> { Integer }, optional: true, nullable: false

        field :platform, -> { Yasminaai::EmbedSessions::Types::GetEmbedSessionsIDResponsePlatform }, optional: true, nullable: false

        field :embed_url, -> { String }, optional: true, nullable: false

        field :expires_at, -> { String }, optional: true, nullable: false

        field :parent_origin, -> { String }, optional: true, nullable: false

        field :deep_link, -> { String }, optional: true, nullable: false

        field :locale, -> { String }, optional: true, nullable: false

        field :expired, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :first_opened_at, -> { String }, optional: true, nullable: false

        field :redirect_url, -> { String }, optional: true, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Yasminaai
  module Types
    class EmbedSession < Internal::Types::Model
      field :id, -> { Integer }, optional: true, nullable: false

      field :quote_request_id, -> { Integer }, optional: true, nullable: false

      field :platform, -> { Yasminaai::Types::EmbedSessionPlatform }, optional: true, nullable: false

      field :embed_url, -> { String }, optional: true, nullable: false

      field :expires_at, -> { String }, optional: true, nullable: false
    end
  end
end

# frozen_string_literal: true

module Yasminaai
  module EmbedSessions
    module Types
      class PostEmbedSessionsIDPhotosResponse < Internal::Types::Model
        field :id, -> { Integer }, optional: true, nullable: false

        field :quote_request_id, -> { Integer }, optional: true, nullable: false

        field :attachments, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false
      end
    end
  end
end

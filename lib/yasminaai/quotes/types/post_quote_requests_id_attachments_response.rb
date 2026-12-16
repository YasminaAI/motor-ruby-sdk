# frozen_string_literal: true

module Yasminaai
  module Quotes
    module Types
      class PostQuoteRequestsIDAttachmentsResponse < Internal::Types::Model
        field :attachments, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

        field :already_registered, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end

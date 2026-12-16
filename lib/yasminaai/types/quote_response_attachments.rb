# frozen_string_literal: true

module Yasminaai
  module Types
    # The five vehicle photos once uploaded, keyed by position. `null` until the Upload Vehicle Photos API is called.
    class QuoteResponseAttachments < Internal::Types::Model
      field :front, -> { String }, optional: true, nullable: false

      field :back, -> { String }, optional: true, nullable: false

      field :right, -> { String }, optional: true, nullable: false

      field :left, -> { String }, optional: true, nullable: false

      field :chassis, -> { String }, optional: true, nullable: false
    end
  end
end

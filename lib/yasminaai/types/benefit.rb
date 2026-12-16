# frozen_string_literal: true

module Yasminaai
  module Types
    # An add-on attached to a provider quote. `amount` tells the two kinds apart: `0` means the benefit is already
    # included in the cover at no extra cost and must not be sent when issuing; a value greater than `0` means it is
    # optional and is only added if you send its `quote_benefit_id` in the `benefits` array of the Issue Policy API.
    class Benefit < Internal::Types::Model
      field :quote_benefit_id, -> { String }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :name_ar, -> { String }, optional: true, nullable: false

      field :amount, -> { Integer }, optional: true, nullable: false

      field :vat, -> { Integer }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false
    end
  end
end

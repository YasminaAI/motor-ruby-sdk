# frozen_string_literal: true

module Yasminaai
  module Types
    class VehicleLookupItem < Internal::Types::Model
      field :code, -> { Integer }, optional: false, nullable: false

      field :name_en, -> { String }, optional: false, nullable: true

      field :name_ar, -> { String }, optional: false, nullable: true
    end
  end
end

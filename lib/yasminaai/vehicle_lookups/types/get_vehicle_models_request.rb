# frozen_string_literal: true

module Yasminaai
  module VehicleLookups
    module Types
      class GetVehicleModelsRequest < Internal::Types::Model
        field :maker_code, -> { Integer }, optional: false, nullable: false

        field :q, -> { String }, optional: true, nullable: false
      end
    end
  end
end

# frozen_string_literal: true

module Yasminaai
  module VehicleLookups
    module Types
      class GetVehicleMakersRequest < Internal::Types::Model
        field :q, -> { String }, optional: true, nullable: false
      end
    end
  end
end

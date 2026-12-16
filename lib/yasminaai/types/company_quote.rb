# frozen_string_literal: true

module Yasminaai
  module Types
    # One offer from one insurance provider. The same company can appear several times in `quotes`: each entry is a
    # distinct combination of cover type (`type`) and repair type (`fix_type`), with its own reference, prices and
    # benefits. Group by `company_name` if you want one card per company.
    class CompanyQuote < Internal::Types::Model
      field :quote_reference_id, -> { String }, optional: true, nullable: false

      field :company_name, -> { String }, optional: true, nullable: false

      field :company_name_ar, -> { String }, optional: true, nullable: false

      field :company_logo_url, -> { String }, optional: true, nullable: false

      field :square_company_logo_url, -> { String }, optional: true, nullable: false

      field :company_logo, -> { String }, optional: true, nullable: false

      field :type, -> { Yasminaai::Types::CompanyQuoteType }, optional: true, nullable: false

      field :insurance_type_display, -> { String }, optional: true, nullable: false

      field :insurance_type_display_ar, -> { String }, optional: true, nullable: false

      field :fix_type, -> { String }, optional: true, nullable: false

      field :vehicle_estimated_value, -> { Integer }, optional: true, nullable: false

      field :quote_expiry_date, -> { String }, optional: true, nullable: false

      field :prices, -> { Internal::Types::Array[Yasminaai::Types::QuotePrice] }, optional: true, nullable: false

      field :benefits, -> { Internal::Types::Array[Yasminaai::Types::Benefit] }, optional: true, nullable: false
    end
  end
end

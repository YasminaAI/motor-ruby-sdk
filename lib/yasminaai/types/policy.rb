# frozen_string_literal: true

module Yasminaai
  module Types
    # A motor policy. The same object is returned by Issue policy and Show policy, and is what the webhooks carry.
    class Policy < Internal::Types::Model
      field :id, -> { Integer }, optional: true, nullable: false

      field :status, -> { Integer }, optional: true, nullable: false

      field :price, -> { Integer }, optional: true, nullable: false

      field :product_id, -> { Integer }, optional: true, nullable: false

      field :provider_policy_id, -> { String }, optional: true, nullable: false

      field :provider_policy, -> { String }, optional: true, nullable: false

      field :policy_url, -> { String }, optional: true, nullable: false

      field :invoice_url, -> { String }, optional: true, nullable: false

      field :payment_link, -> { String }, optional: true, nullable: false

      field :redirect_url, -> { String }, optional: true, nullable: false

      field :start_date, -> { String }, optional: true, nullable: false

      field :expiration_date, -> { String }, optional: true, nullable: false

      field :created_at, -> { String }, optional: true, nullable: false

      field :purchased_at, -> { String }, optional: true, nullable: false

      field :uploaded_at, -> { String }, optional: true, nullable: false

      field :meta_data, -> { Yasminaai::Types::PolicyMetaData }, optional: true, nullable: false
    end
  end
end

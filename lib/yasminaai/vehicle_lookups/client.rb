# frozen_string_literal: true

module Yasminaai
  module VehicleLookups
    class Client
      # @param client [Yasminaai::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns vehicle makers that have at least one model. Use the returned code when requesting a quote with a
      # customs number.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :q
      #
      # @return [Array[Yasminaai::Types::VehicleLookupItem]]
      def list_vehicle_makers(request_options: {}, **params)
        params = Yasminaai::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["q"] = params[:q] if params.key?(:q)

        request = Yasminaai::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "vehicle-makers",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Yasminaai::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Yasminaai::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Returns models belonging to the selected maker. The model code submitted in a customs-number quote must belong
      # to its maker code.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :maker_code
      # @option params [String, nil] :q
      #
      # @return [Array[Yasminaai::Types::VehicleLookupItem]]
      def list_vehicle_models(request_options: {}, **params)
        params = Yasminaai::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["maker_code"] = params[:maker_code] if params.key?(:maker_code)
        query_params["q"] = params[:q] if params.key?(:q)

        request = Yasminaai::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "vehicle-models",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Yasminaai::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Yasminaai::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Returns body types accepted when requesting a quote with a customs number.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :q
      #
      # @return [Array[Yasminaai::Types::VehicleLookupItem]]
      def list_vehicle_body_types(request_options: {}, **params)
        params = Yasminaai::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["q"] = params[:q] if params.key?(:q)

        request = Yasminaai::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "vehicle-body-types",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Yasminaai::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Yasminaai::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end
    end
  end
end

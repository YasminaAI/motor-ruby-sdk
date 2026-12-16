# frozen_string_literal: true

module Yasminaai
  module EmbedSessions
    class Client
      # @param client [Yasminaai::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Requests quotes and opens an embeddable session on them in one call, and returns a URL to put in an iframe or a
      # WebView. Takes everything Request Quotes takes, plus where the session will run.
      #
      # The customer compares quotes, chooses add-ons, gives a payout account, uploads vehicle photos and verifies by
      # OTP inside the embed. The issued policy and its payment link are handed back to your page or your app.
      #
      # To show the quotes again after the hour is up, call this again with the same payload. The quote OTP stays valid
      # for hours, so the customer is not asked to verify twice.
      #
      # Register the sites and app links a session may be opened for in API Management first.
      #
      # @param request_options [Hash]
      # @param params [Yasminaai::EmbedSessions::Types::PostEmbedSessionsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Yasminaai::Types::EmbedSession]
      def create_embed_session(request_options: {}, **params)
        params = Yasminaai::Internal::Types::Utils.normalize_keys(params)
        request = Yasminaai::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "embed-sessions",
          body: Yasminaai::EmbedSessions::Types::PostEmbedSessionsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Yasminaai::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Yasminaai::Types::EmbedSession.load(response.body)
        else
          error_class = Yasminaai::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns a session you created earlier, including its URL and whether it has expired.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id
      #
      # @return [Yasminaai::EmbedSessions::Types::GetEmbedSessionsIDResponse]
      def show_embed_session(request_options: {}, **params)
        params = Yasminaai::Internal::Types::Utils.normalize_keys(params)
        request = Yasminaai::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "embed-sessions/#{URI.encode_uri_component(params[:id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Yasminaai::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Yasminaai::EmbedSessions::Types::GetEmbedSessionsIDResponse.load(response.body)
        else
          error_class = Yasminaai::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # **Embedded flow only.** If your site or app already holds the five vehicle photos comprehensive cover needs,
      # hand them over here after opening the session and before the customer opens the embed. The customer is then not
      # asked to upload photos inside the frame: Yasmina registers this set with the insurance provider itself, against
      # whichever quotation the customer picks.
      #
      # Same files and limits as Upload vehicle photos, without a `quote_price_id`. The photos are checked and stored
      # only; nothing is sent to the provider by this call. All five are required together, and calling it again
      # replaces the stored set.
      #
      # Do not use this from a server-to-server integration: there, upload the photos against the selected quote with
      # Upload vehicle photos.
      #
      # @param request_options [Hash]
      # @param params [void]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id
      #
      # @return [Yasminaai::EmbedSessions::Types::PostEmbedSessionsIDPhotosResponse]
      def store_vehicle_photos_for_an_embed_session(request_options: {}, **params)
        params = Yasminaai::Internal::Types::Utils.normalize_keys(params)
        body = Internal::Multipart::FormData.new

        body.add_part(params[:front].to_form_data_part(name: "front")) if params[:front]
        body.add_part(params[:back].to_form_data_part(name: "back")) if params[:back]
        body.add_part(params[:right].to_form_data_part(name: "right")) if params[:right]
        body.add_part(params[:left].to_form_data_part(name: "left")) if params[:left]
        body.add_part(params[:chassis].to_form_data_part(name: "chassis")) if params[:chassis]

        request = Yasminaai::Internal::Multipart::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "embed-sessions/#{URI.encode_uri_component(params[:id].to_s)}/photos",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Yasminaai::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Yasminaai::EmbedSessions::Types::PostEmbedSessionsIDPhotosResponse.load(response.body)
        else
          error_class = Yasminaai::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end

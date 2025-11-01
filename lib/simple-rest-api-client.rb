require 'faraday'
require 'faraday/detailed_logger'
require 'faraday/follow_redirects'
require 'hashstruct'
require 'json'

module Simple

  class RestAPIClient

    class Error < StandardError; end

    def initialize(base_uri:, default_query: {})
      @default_query = default_query
      @client = Faraday.new(url: base_uri, request: {
        open_timeout: 600,
        timeout: 600
      }) do |faraday|
        faraday.request :json
        faraday.response :raise_error
        faraday.response :follow_redirects
        # faraday.response :detailed_logger
        faraday.response :json
        faraday.adapter Faraday.default_adapter
      end
    end

    def get(uri, **params)
      send_request(method: 'get', uri:, **params)
    end

    def put(uri, **params)
      send_request(method: 'put', uri:, **params)
    end

    def post(uri, **params)
      send_request(method: 'post', uri:, **params)
    end

    def delete(uri, **params)
      send_request(method: 'delete', uri:, **params)
    end

    private

    def send_request(method:, uri:, query: {}, body: nil)
# ;;pp(method:, uri:, query:, body:)
      @client.send(method, uri) do |req|
        params = @default_query.merge(query)
        req.params.update(params) unless params.empty?
        req.body = body
      end
    rescue Faraday::ClientError => e
      raise Error, "API request for '#{method.upcase} #{uri.inspect}' failed: #{e.response[:body].inspect}"
    rescue Faraday::Error => e
      raise Error, "API request for '#{method.upcase} #{uri.inspect}' failed: #{e}"
    end

  end

end
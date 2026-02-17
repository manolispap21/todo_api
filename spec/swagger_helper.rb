# frozen_string_literal: true

require 'rails_helper'

RSpec.configure do |config|
  config.openapi_root = Rails.root.join('swagger').to_s

  config.openapi_specs = {
    'v1/swagger.yaml' => {
      openapi: '3.0.1',
      info: {
        title: 'Todo API',
        version: 'v1',
        description: 'REST API για διαχείριση Todo λιστών και Items με JWT Authentication'
      },
      servers: [
        {
          url: 'http://localhost:3000'
        }
      ],
      components: {
        securitySchemes: {
          bearerAuth: {
            type: :http,
            scheme: :bearer,
            bearerFormat: :JWT
          }
        }
      },
      security: [
        { bearerAuth: [] }
      ],
      paths: {}
    }
  }

  config.openapi_format = :yaml
end

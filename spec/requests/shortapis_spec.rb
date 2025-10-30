require 'swagger_helper'

RSpec.describe 'shortapis', type: :request do

  path '/shortapis' do

    post('create shortapi') do
      response(200, 'successful') do

        after do |example|
          example.metadata[:response][:content] = {
            'application/json' => {
              example: JSON.parse(response.body, symbolize_names: true)
            }
          }
        end
        run_test!
      end
    end
  end

  path '/shortapis/new' do

    get('new shortapi') do
      response(200, 'successful') do

        after do |example|
          example.metadata[:response][:content] = {
            'application/json' => {
              example: JSON.parse(response.body, symbolize_names: true)
            }
          }
        end
        run_test!
      end
    end
  end

  path '/shortapis/{id}' do
    # You'll want to customize the parameter types...
    parameter name: 'id', in: :path, type: :string, description: 'id'

    get('show shortapi') do
      response(200, 'successful') do
        let(:id) { '123' }

        after do |example|
          example.metadata[:response][:content] = {
            'application/json' => {
              example: JSON.parse(response.body, symbolize_names: true)
            }
          }
        end
        run_test!
      end
    end
  end

  path '/short/{code}' do
    # You'll want to customize the parameter types...
    parameter name: 'code', in: :path, type: :string, description: 'code'

    get('short shortapi') do
      response(200, 'successful') do
        let(:code) { '123' }

        after do |example|
          example.metadata[:response][:content] = {
            'application/json' => {
              example: JSON.parse(response.body, symbolize_names: true)
            }
          }
        end
        run_test!
      end
    end
  end

  path '/original/{code}' do
    # You'll want to customize the parameter types...
    parameter name: 'code', in: :path, type: :string, description: 'code'

    get('original shortapi') do
      response(200, 'successful') do
        let(:code) { '123' }

        after do |example|
          example.metadata[:response][:content] = {
            'application/json' => {
              example: JSON.parse(response.body, symbolize_names: true)
            }
          }
        end
        run_test!
      end
    end
  end
end

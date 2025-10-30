require "base64"

FactoryBot.define do
  factory :shortapi do
    original_url { "https://example.com" }
    short_code { Base64.urlsafe_encode64(self.original_url) }
  end
end

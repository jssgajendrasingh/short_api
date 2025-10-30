require "base64"

class Shortapi < ApplicationRecord

  validates :original_url, presence: true
  before_save :parse_short_code

  def parse_short_code
    self.short_url = Base64.urlsafe_encode64(self.original_url)
  end
end

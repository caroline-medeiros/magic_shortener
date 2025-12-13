class Link < ApplicationRecord
  validates :original_url, presence: true
  validates :code, uniqueness: true
  before_create :generate_short_code

  def formatted_url
    return original_url if original_url.start_with?("http")
    "http://#{original_url}"
  end

  private

  def generate_short_code
    loop do
      self.code = SecureRandom.alphanumeric(6)
      break unless Link.exists?(code: code)
    end
  end
end

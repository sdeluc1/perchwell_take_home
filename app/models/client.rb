# app/models/client.rb
# Model representing a client who owns buildings and defines custom fields
class Client < ApplicationRecord
    has_many :buildings, dependent: :destroy
    has_many :custom_fields, dependent: :destroy

    validates :name, presence: true, uniqueness: true
end
class User < ApplicationRecord
  has_secure_password   # enables password hashing & authentication
  validates :email, presence: true, uniqueness: true
end

class Tenant < ApplicationRecord
    has_many :memberships
    has_many :users, through: :memberships
    has_many :projects
    has_many :tasks
end

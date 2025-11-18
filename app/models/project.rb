class Project < ApplicationRecord
  include MultiTenantable
  belongs_to :tenant
  belongs_to :creator, class_name: 'User'
  has_many :tasks
end

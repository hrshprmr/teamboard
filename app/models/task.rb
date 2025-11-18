class Task < ApplicationRecord
  include MultiTenantable

  belongs_to :tenant
  belongs_to :project
  belongs_to :assignee, class_name: 'User'
end

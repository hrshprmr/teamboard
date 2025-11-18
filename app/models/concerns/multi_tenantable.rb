module MultiTenantable
  extend ActiveSupport::Concern

  included do
    belongs_to :tenant

    # Auto-assign current tenant
    before_validation :set_tenant, on: :create

    # Only load records belonging to current tenant
    default_scope { where(tenant_id: CurrentTenant.tenant&.id) }
  end

  private

  def set_tenant
    self.tenant_id ||= CurrentTenant.tenant&.id
  end
end

class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :set_current_tenant

  private

  def set_current_tenant
    return unless current_user.present?

    CurrentTenant.tenant = current_user.tenants.first
  end
end

module Users
  class SessionsController < Devise::SessionsController
    def create
      self.resource = warden.authenticate!(auth_options)
      sign_in(resource_name, resource, store: false)
      render json: { user: { id: resource.id, email: resource.email } }, status: :ok
    end
  end
end

module Users
  class SessionsController < Devise::SessionsController
    def create
      self.resource = warden.authenticate!(auth_options)
      sign_in(resource_name, resource, store: false)
      render json: { user: { id: resource.id, email: resource.email } }, status: :ok
    end

    private

    def respond_to_on_destroy(*)
      head :no_content
    end
  end
end

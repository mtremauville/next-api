module Users
  class RegistrationsController < Devise::RegistrationsController
    def create
      build_resource(sign_up_params)

      if resource.save
        sign_in(resource_name, resource, store: false)
        render json: { user: { id: resource.id, email: resource.email } }, status: :created
      else
        render json: { errors: resource.errors.full_messages }, status: :unprocessable_content
      end
    end
  end
end

class ApplicationController < ActionController::Base
  skip_before_action :verify_authenticity_token

  # ✅ Make Devise return JSON instead of blocking
  respond_to :json

  rescue_from CanCan::AccessDenied do |exception|
    render json: { error: "Not authorized" }, status: :forbidden
  end
end

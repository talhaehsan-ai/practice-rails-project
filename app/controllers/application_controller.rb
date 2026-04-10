class ApplicationController < ActionController::Base
  skip_before_action :verify_authenticity_token
  rescue_from CanCan::AccessDenied do |exception|
  redirect_to root_path, alert: "You are not authorized to perform this action."
  end
end

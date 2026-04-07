class Users::RegistrationsController < Devise::RegistrationsController
  def create
    super do
      flash[:notice] = "Account created successfully 🎉"
    end
  end

  def update
    super do
      flash[:notice] = "Profile updated successfully ✅"
    end
  end
end
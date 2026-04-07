class Users::SessionsController < Devise::SessionsController
  def create
    super do
      flash[:notice] = "Welcome back! 🎉"
    end
  end

  def destroy
    super do
      flash[:notice] = "Logged out successfully 👋"
    end
  end
end
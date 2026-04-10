class Ability
  include CanCan::Ability

  def initialize(user)
    # Guest users (not logged in)
    can :read, Friend
    can :create, Friend

    # Only logged-in users
    if user && user.persisted?
      can [ :update, :destroy ], Friend, user_id: user.id
    end
  end
end

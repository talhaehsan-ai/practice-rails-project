class RenameWrongColumnsInFriends < ActiveRecord::Migration[7.0]
  def change
    # only run if column exists
    rename_column :friends, :firstname, :first_name if column_exists?(:friends, :firstname)
    rename_column :friends, :Email, :email if column_exists?(:friends, :Email)
  end
end
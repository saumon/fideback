class AddDeactivationToManagers < ActiveRecord::Migration[8.1]
  def change
    # deactivated_at : compte désactivé par l'Admin tant qu'elle est renseignée.
    # reactivated_at : dernière réactivation, qui périme les sessions ouvertes avant elle.
    add_column :managers, :deactivated_at, :datetime
    add_column :managers, :reactivated_at, :datetime
  end
end

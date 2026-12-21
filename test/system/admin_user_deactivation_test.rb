require "test_helper"
require "application_system_test_case"

class AdminUserDeactivationTest < ApplicationSystemTestCase
  setup do
    visit new_manager_session_path
    fill_in "E-mail", with: "alice@example.com"
    fill_in "Mot de passe", with: "password123"
    click_on "Connexion", match: :first
    assert_selector "h1", text: "Mes campagnes"
    visit admin_users_path
  end

  test "an admin deactivates a manager after a neutral confirmation, then reactivates them" do
    within("##{dom_id(managers(:bob))}") { click_on "Désactiver" }
    wait_for_confirm_dialog

    within DIALOG do
      assert_selector "h2", text: "Désactiver Bob Manager ?"
      assert_text "Rien n'est effacé."
      assert_selector "button.btn-primary", text: "Désactiver"
    end

    dismiss_confirm_dialog
    assert_not managers(:bob).reload.deactivated?

    within("##{dom_id(managers(:bob))}") { click_on "Désactiver" }
    accept_confirm_dialog

    assert_selector ".toast", text: "Le compte de Bob Manager est désactivé."
    within("##{dom_id(managers(:bob))}") do
      assert_selector ".status-deactivated", text: "Désactivé"
      click_on "Réactiver"
    end

    assert_selector ".toast", text: "Le compte de Bob Manager est réactivé."
    within("##{dom_id(managers(:bob))}") { assert_no_selector ".status-deactivated" }
    assert_not managers(:bob).reload.deactivated?
  end
end

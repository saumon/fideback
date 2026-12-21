require "test_helper"

class DeactivatedAccountTest < ActionDispatch::IntegrationTest
  include ActionMailer::TestHelper

  DEACTIVATED = "Votre compte est désactivé.".freeze

  def bob = managers(:bob)

  def sign_in_with_password(password: "password123", remember: false)
    post manager_session_path, params: { manager: { email: bob.email, password: password, remember_me: (remember ? "1" : "0") } }
  end

  def assert_signed_out
    get campaigns_path
    assert_redirected_to new_manager_session_path
  end

  # Ne garde que le cookie « se souvenir de moi », comme après la fermeture du navigateur.
  def close_browser
    cookies.delete(Rails.application.config.session_options[:key])
  end

  test "a correct password is refused with an explicit message" do
    bob.deactivate!

    sign_in_with_password

    follow_redirect! while response.redirect?
    assert_includes response.body, DEACTIVATED
    assert_signed_out
  end

  test "a wrong password only gets the generic message" do
    bob.deactivate!

    sign_in_with_password(password: "mauvais-mot-de-passe")

    assert_not_includes response.body, DEACTIVATED
    assert_includes response.body, "mot de passe incorrect"
  end

  test "no login link is sent to a deactivated account" do
    Setting.login_link_required = true
    bob.deactivate!

    assert_no_enqueued_emails { sign_in_with_password }

    assert_signed_out
  end

  test "a login link received before the deactivation opens nothing, even after reactivation" do
    Setting.login_link_required = true
    sign_in_with_password
    token = LoginLink.last.token
    bob.deactivate!

    get manager_login_link_path(token: token)
    assert_response :not_found

    bob.reactivate!
    get manager_login_link_path(token: token)
    assert_response :not_found
    assert_signed_out
  end

  test "resetting the password opens no session" do
    token = bob.send_reset_password_instructions
    bob.reload.deactivate!

    put manager_password_path, params: { manager: { reset_password_token: token, password: "nouveau123", password_confirmation: "nouveau123" } }

    assert bob.reload.valid_password?("nouveau123")
    follow_redirect! while response.redirect?
    assert_includes response.body, DEACTIVATED
    assert_signed_out
  end

  test "an open session is cut by the deactivation" do
    sign_in_with_password
    get campaigns_path
    assert_response :success

    bob.deactivate!

    assert_signed_out
  end

  test "a session left idle until the reactivation is no longer valid" do
    sign_in_with_password
    bob.deactivate!
    bob.reactivate!

    assert_signed_out
  end

  test "the remember-me cookie restores a session for an active account" do
    sign_in_with_password(remember: true)
    close_browser

    get campaigns_path

    assert_response :success
  end

  test "the remember-me cookie is refused while deactivated" do
    sign_in_with_password(remember: true)
    bob.deactivate!
    close_browser

    assert_signed_out
  end

  test "the remember-me cookie is refused after the reactivation" do
    sign_in_with_password(remember: true)
    close_browser
    bob.deactivate!
    bob.reactivate!

    assert_signed_out
  end

  test "a reactivated account signs in again" do
    bob.deactivate!
    bob.reactivate!

    sign_in_with_password

    assert_redirected_to campaigns_path
    get campaigns_path
    assert_response :success
  end
end

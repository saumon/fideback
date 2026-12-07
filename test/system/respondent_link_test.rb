require "test_helper"
require "application_system_test_case"

class RespondentLinkSystemTest < ApplicationSystemTestCase
  BUTTON = "button[aria-label='Copier le lien de Rose Sondée']".freeze

  setup do
    visit new_manager_session_path
    fill_in "E-mail", with: "alice@example.com"
    fill_in "Mot de passe", with: "password123"
    click_on "Connexion", match: :first
    assert_selector "h1", text: "Mes campagnes"
    @respondent = respondents(:rose)
    visit campaign_path(@respondent.campaign)
  end

  test "a manager is warned, then copies the link without sending anything" do
    fake_clipboard("Promise.resolve()")
    invited_at = 2.days.ago.change(usec: 0)
    @respondent.update!(last_invited_at: invited_at)

    find(BUTTON).click
    wait_for_confirm_dialog
    within DIALOG do
      assert_selector "h2", text: "Copier le lien de Rose Sondée ?"
      assert_text "Ce lien est personnel : il permet de répondre au nom de Rose Sondée. Ne le transmettez à personne d'autre."
      assert_selector "button.btn-primary", text: "Copier le lien"
    end
    dismiss_confirm_dialog
    assert_nil evaluate_script("window.copied")
    assert_no_selector ".toast"

    find(BUTTON).click
    accept_confirm_dialog

    assert_selector ".toast.flash-notice", text: "Lien de Rose Sondée copié."
    assert_equal "http://example.com/repondre/#{@respondent.token}", evaluate_script("window.copied")
    assert_no_selector ".copy-link-field"
    assert_equal invited_at, @respondent.reload.last_invited_at
  end

  test "when the clipboard is refused, the link is shown and selected" do
    fake_clipboard("Promise.reject(new Error('refused'))")

    find(BUTTON).click
    accept_confirm_dialog

    assert_selector ".toast.flash-warning", text: "Copie impossible : copiez le lien affiché."
    assert_no_selector ".toast.flash-notice"
    field = find(".copy-link-field")
    assert_equal "http://example.com/repondre/#{@respondent.token}", field.value
    assert_equal field.value, evaluate_script("document.activeElement.value.substring(document.activeElement.selectionStart, document.activeElement.selectionEnd)")
  end

  test "the copy toast still shows on a page restored from history" do
    click_on "Mes campagnes", match: :first
    assert_selector "h1", text: "Mes campagnes"
    go_back
    assert_selector "h1", text: "Campagne en cours"
    fake_clipboard("Promise.resolve()")

    find(BUTTON).click
    accept_confirm_dialog

    assert_selector ".toast", text: "Lien de Rose Sondée copié.", count: 1
  end

  private

  def fake_clipboard(result)
    execute_script(<<~JS)
      Object.defineProperty(navigator, "clipboard", { configurable: true, value: { writeText: (text) => { window.copied = text; return #{result} } } })
    JS
  end
end

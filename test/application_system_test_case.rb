require "test_helper"
require "capybara/selenium/driver_specializations/chrome_driver"

# Entre deux tests, Capybara 3.40 vide les cookies et le stockage local de l'origine « * », que Chrome 158 refuse
# (« * is not a valid URL »), ce qui fait échouer chaque test au nettoyage. On vide les cookies par la commande prévue
# pour cela, et le stockage de l'origine du serveur de test. À retirer quand une version de Capybara le corrige.
module ChromeSessionReset
  def execute_cdp(command, params = {})
    return super unless command == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super("Network.clearBrowserCookies")
    server = Capybara.current_session.server
    super(command, params.merge(origin: server.base_url)) if server
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeSessionReset)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  SCREEN_SIZE = [ 1400, 1400 ].freeze

  driven_by :selenium, using: :headless_chrome, screen_size: SCREEN_SIZE do |options|
    options.add_argument("--no-sandbox")
    options.add_argument("--disable-dev-shm-usage")
    # Les mots de passe des fixtures (« password123 ») figurent dans les bases de fuites. Sans ce réglage, Chrome
    # affiche son alerte de mot de passe compromis après l'envoi d'un formulaire de connexion, selon l'adresse
    # saisie, et les clics suivants n'atteignent plus la page.
    options.add_preference("profile.password_manager_leak_detection", false)
  end

  # L'émulation de prefers-reduced-motion survit à un test : un test qui la demande la laisserait aux suivants, qui ne verraient
  # plus d'animation. On la remet à « aucune préférence » avant chaque test (ce qui rend aussi les tests indépendants du réglage du
  # poste) et après.
  MOTION_PREFERENCE = ->(value) { [ { name: "prefers-reduced-motion", value: value } ] }

  setup { page.driver.browser.execute_cdp("Emulation.setEmulatedMedia", features: MOTION_PREFERENCE.("no-preference")) }
  teardown { page.driver.browser.execute_cdp("Emulation.setEmulatedMedia", features: MOTION_PREFERENCE.("no-preference")) }

  DIALOG = "dialog.confirm[open]".freeze

  # Attend la boîte de confirmation ouverte et son animation d'entrée terminée : un clic pendant le rebond rate sa cible.
  def wait_for_confirm_dialog
    assert_selector DIALOG
    page.document.synchronize do
      settled = evaluate_script("document.querySelector('dialog.confirm').getAnimations().length") == 0
      raise Capybara::ElementNotFound, "la boîte de confirmation s'anime encore" unless settled
    end
  end

  # À appeler juste après le clic sur le déclencheur (remplace accept_confirm, qui ne voit que les alertes natives).
  def accept_confirm_dialog
    wait_for_confirm_dialog
    find("#{DIALOG} button[value=ok]").click
    assert_no_selector DIALOG
  end

  def dismiss_confirm_dialog
    wait_for_confirm_dialog
    find("#{DIALOG} button[value=cancel]").click
    assert_no_selector DIALOG
  end
end

import { Controller } from "@hotwired/stimulus"
import { Turbo } from "@hotwired/turbo-rails"

// Copie le lien personnel d'un sondé, après avertissement dans la boîte de confirmation du site.
// Le champ porte le lien ; il ne s'affiche que si le navigateur refuse le presse-papiers.
export default class extends Controller {
  static targets = ["button", "field"]

  buttonTargetConnected(button) {
    button.hidden = false
  }

  async copy({ currentTarget: button }) {
    const ask = Turbo.config.forms.confirm || ((message) => Promise.resolve(window.confirm(message)))
    if (!await ask(button.dataset.turboConfirm, null, button)) return

    this.reset()
    // L'écriture part tout de suite, tant que le clic de confirmation compte comme un geste de l'utilisateur.
    const copied = await this.write(this.fieldTarget.value)
    // La réponse arrive avant la fermeture de la boîte : on attend qu'elle ne bloque plus la page.
    await new Promise((resolve) => setTimeout(resolve))

    if (copied) {
      this.notify("notice", button.dataset.copiedMessage)
    } else {
      this.fieldTarget.hidden = false
      this.fieldTarget.focus()
      this.fieldTarget.select()
      this.notify("warning", "Copie impossible : copiez le lien affiché.")
    }
  }

  reset() {
    if (this.hasFieldTarget) this.fieldTarget.hidden = true
  }

  // `navigator.clipboard` n'existe pas hors contexte sécurisé (HTTPS ou localhost).
  async write(text) {
    try {
      await navigator.clipboard.writeText(text)
      return true
    } catch {
      return false
    }
  }

  notify(type, message) {
    window.dispatchEvent(new CustomEvent("toasts:add", { detail: { type, message } }))
  }
}

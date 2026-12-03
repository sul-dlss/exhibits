import { Controller } from "@hotwired/stimulus"

const SCRIPT_URL = "https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit"
let scriptPromise

// Load the Turnstile script once per page lifetime (it survives Turbo navigation).
function loadTurnstile() {
  if (window.turnstile) return Promise.resolve(window.turnstile)

  scriptPromise ||= new Promise((resolve, reject) => {
    const script = document.createElement("script")
    script.src = SCRIPT_URL
    script.async = true
    script.onload = () => resolve(window.turnstile)
    script.onerror = () => {
      scriptPromise = null
      reject(new Error("Unable to load Cloudflare Turnstile"))
    }
    document.head.appendChild(script)
  })
  return scriptPromise
}

// Renders a Cloudflare Turnstile widget into this element. The widget adds a
// hidden `cf-turnstile-response` input to the enclosing form.
// If the element is inside a collapsed panel, rendering waits until the panel
// is opened so we don't run a challenge on every page view.
export default class extends Controller {
  static values = { sitekey: String, action: String }

  connect() {
    this.collapse = this.element.closest(".collapse")
    if (this.collapse && !this.collapse.classList.contains("show")) {
      this.renderOnShow = () => this.render()
      this.collapse.addEventListener("show.bs.collapse", this.renderOnShow, { once: true })
    } else {
      this.render()
    }
  }

  disconnect() {
    if (this.renderOnShow) this.collapse.removeEventListener("show.bs.collapse", this.renderOnShow)
    if (this.widgetId !== undefined && window.turnstile) window.turnstile.remove(this.widgetId)
    this.widgetId = undefined
  }

  async render() {
    if (this.widgetId !== undefined) return

    this.setSubmitDisabled(true)
    const turnstile = await loadTurnstile()
    if (!this.element.isConnected || this.widgetId !== undefined) return

    this.widgetId = turnstile.render(this.element, {
      sitekey: this.sitekeyValue,
      action: this.actionValue,
      appearance: "interaction-only",
      callback: () => this.setSubmitDisabled(false),
      "expired-callback": () => this.setSubmitDisabled(true),
      "error-callback": () => this.setSubmitDisabled(true)
    })
  }

  // Keep the form from being submitted until Turnstile has issued a token
  setSubmitDisabled(disabled) {
    const form = this.element.closest("form")
    form?.querySelectorAll("[type=submit]").forEach((button) => { button.disabled = disabled })
  }
}

import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modal", "overlay"]

  connect() {
    // Close modal on escape key
    this.boundKeydown = this.handleKeydown.bind(this)
    document.addEventListener("keydown", this.boundKeydown)
  }

  disconnect() {
    document.removeEventListener("keydown", this.boundKeydown)
  }

  open(event) {
    event.preventDefault()
    this.modalTarget.classList.remove("hidden")
    this.modalTarget.classList.add("flex")
    document.body.classList.add("overflow-hidden")

    // Animate in
    requestAnimationFrame(() => {
      this.overlayTarget.classList.remove("opacity-0")
      this.overlayTarget.classList.add("opacity-100")
      this.modalTarget.querySelector("[data-modal-content]").classList.remove("scale-95", "opacity-0")
      this.modalTarget.querySelector("[data-modal-content]").classList.add("scale-100", "opacity-100")
    })
  }

  close(event) {
    if (event) event.preventDefault()

    // Animate out
    this.overlayTarget.classList.remove("opacity-100")
    this.overlayTarget.classList.add("opacity-0")
    this.modalTarget.querySelector("[data-modal-content]").classList.remove("scale-100", "opacity-100")
    this.modalTarget.querySelector("[data-modal-content]").classList.add("scale-95", "opacity-0")

    // Hide after animation
    setTimeout(() => {
      this.modalTarget.classList.add("hidden")
      this.modalTarget.classList.remove("flex")
      document.body.classList.remove("overflow-hidden")
    }, 200)
  }

  closeOnOverlay(event) {
    if (event.target === this.overlayTarget) {
      this.close(event)
    }
  }

  handleKeydown(event) {
    if (event.key === "Escape" && !this.modalTarget.classList.contains("hidden")) {
      this.close()
    }
  }
}

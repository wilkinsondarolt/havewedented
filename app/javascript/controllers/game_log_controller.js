import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['button', 'folded']

  unfold () {
    const [first] = this.foldedTargets
    this.foldedTargets.forEach((game) => { game.hidden = false })
    this.buttonTarget.remove()
    first.querySelector('a').focus({ preventScroll: true })
  }
}

import { Controller } from '@hotwired/stimulus'

const DELAY = 300

export default class extends Controller {
  static targets = ['input', 'id', 'list', 'shield', 'option']
  static values = { url: String, minLength: Number, pickMessage: String }

  connect () {
    this.validate()
  }

  disconnect () {
    clearTimeout(this.timer)
    this.request?.abort()
    this.close()
  }

  search () {
    this.idTarget.value = ''
    this.validate()
    clearTimeout(this.timer)
    this.request?.abort()

    const name = this.inputTarget.value.trim()
    if (name.length < this.minLengthValue) return this.close()

    this.timer = setTimeout(() => this.load(name), DELAY)
  }

  async load (name) {
    this.request = new AbortController()
    const { signal } = this.request
    const url = new URL(this.urlValue, window.location.href)
    url.searchParams.set('name', name)

    try {
      const response = await fetch(url, { signal })
      const html = await response.text()
      if (signal.aborted || !response.ok) return

      this.listTarget.innerHTML = html
      this.optionTargets.forEach((option, index) => { option.id = `${this.listTarget.id}-${index}` })
      this.open()
    } catch (error) {
      if (error.name !== 'AbortError') this.close()
    }
  }

  navigate (event) {
    if (event.key === 'Escape') return this.close()
    if (this.listTarget.hidden || !this.optionTargets.length) return

    if (event.key === 'ArrowDown' || event.key === 'ArrowUp') {
      event.preventDefault()
      this.move(event.key === 'ArrowDown' ? 1 : -1)
    } else if (event.key === 'Enter') {
      event.preventDefault()
      this.choose(this.active ?? this.optionTargets[0])
    }
  }

  move (step) {
    const options = this.optionTargets
    const index = this.active ? options.indexOf(this.active) + step : (step > 0 ? 0 : -1)
    this.activate(options.at(index % options.length))
  }

  activate (option) {
    this.optionTargets.forEach((other) => other.setAttribute('aria-selected', other === option))
    this.active = option
    this.inputTarget.setAttribute('aria-activedescendant', option.id)
    option.scrollIntoView({ block: 'nearest' })
  }

  pick (event) {
    event.preventDefault()
    this.choose(event.currentTarget)
  }

  choose (option) {
    this.idTarget.value = option.dataset.profileId
    this.inputTarget.value = option.dataset.name
    this.shieldTarget.replaceChildren(option.querySelector('svg').cloneNode(true))
    this.validate()
    this.close()
  }

  validate () {
    const unpicked = this.inputTarget.value.trim() !== '' && this.idTarget.value === ''
    this.inputTarget.setCustomValidity(unpicked ? this.pickMessageValue : '')
  }

  open () {
    this.active = null
    this.listTarget.hidden = false
    this.inputTarget.setAttribute('aria-expanded', 'true')
    this.inputTarget.removeAttribute('aria-activedescendant')
  }

  close () {
    this.active = null
    this.listTarget.hidden = true
    this.inputTarget.setAttribute('aria-expanded', 'false')
    this.inputTarget.removeAttribute('aria-activedescendant')
  }
}

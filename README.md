# Have we dented?

Pick two [Age of Empires IV](https://www.ageofempires.com/games/age-of-empires-iv/) players and see every game they
fought against each other. Each player carries a shield with their own coat of arms, and each loss leaves a dent in it.

The data comes from [AoE4 World](https://aoe4world.com/), and this tool only exists thanks to the people who maintain it.

## Stack

- Ruby 4.0 and Rails 8.1, with no database
- Phlex views and components, Interactor actions
- Turbo and Stimulus through import maps, Propshaft, plain CSS (no Node)
- RSpec, Capybara and Cuprite

## Running it

```sh
bin/setup   # installs gems and turns on local caching, which keeps repeat requests off the AoE4 World API
bin/dev     # http://localhost:3000
```

## Checking it

```sh
bundle exec rspec    # feature specs need Chrome
bin/rubocop
bin/brakeman
bin/bundler-audit
```

## Where things go

| Folder              | What it holds                                                                  |
| ------------------- | ------------------------------------------------------------------------------ |
| `app/actions/`      | Business logic, one Interactor per action. `*_flow.rb` chains several          |
| `app/services/`     | Calls to AoE4 World. They always return an object from `app/responses/`        |
| `app/responses/`    | What services and actions hand back: players, games, the rivalry               |
| `app/dictionaries/` | Fixed lists of values: the heraldic tinctures and ordinaries                   |
| `app/models/`       | Plain objects that draw the shields: `CoatOfArms`, `Battering`, `Dent`         |
| `app/components/`   | Every piece of UI (Phlex)                                                      |
| `app/views/`        | Pages only                                                                     |
| `config/locales/`   | All the text, one file per top-level key                                       |

`docker compose up --build` runs the production image and needs `RAILS_MASTER_KEY` in your shell or in `.env`.

The Grenze and Grenze Gotisch fonts are under the SIL Open Font License; the licenses are in `app/assets/fonts/`.

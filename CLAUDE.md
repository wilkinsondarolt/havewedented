# CLAUDE.md

Have we dented? is a Rails 8.1 app with no database that shows the games two Age of Empires IV players fought against each other, read from the AoE4 World API. Folder layout and commands are in README.md.

## Architecture

- Controllers call an action and render a Phlex view or component. No logic there.
- Business logic lives in actions (`app/actions/<domain>/`, Interactor). Actions don't call actions: chain them in a `*_flow.rb` organizer. Each starts with a YARD header (summary, `@!attribute [r]` per input, `@example`).
- `app/services/` return objects from `app/responses/`, never a bare Hash, Array or `nil`. The response answers `found?`, `unavailable?`. Objects that belong to a response get their own file in a folder named after it.
- Fixed value lists are `Dictionary` classes in `app/dictionaries/`.
- `app/views/` holds only pages; every other piece of UI is a component in `app/components/`. No `render_*` methods.
- Text lives in `config/locales/`, looked up with the lazy `t(".key")` from `Translatable`.

## Code style

- No comments in views, components, services or specs.
- Ruby follows `.rubocop.yml`, including the `Havewedented/*` cops in `lib/rubocop/cop/havewedented/`; when a convention changes, change its cop. JS follows neostandard (single quotes, no semicolons).
- Specs: one condition per `context`, expectations only in `it`, no `def` helpers in spec files.

## Design

The page is a coat of arms: blue against red with a battlement between them, on heraldic yellow. A dent is always a real lost game, never decoration.

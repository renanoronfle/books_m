# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

  **RSpec:** `bundle exec rspec`

  Test data uses **Factory Bot** (no fixtures). Factories live in `spec/factories/`. In tests you can use `create(:book)`, `build(:book)`, etc. See [factory_bot_rails](https://github.com/thoughtbot/factory_bot_rails).

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

## Reservas (Reservations) e estado (state machine)

O model `Reservation` associa usuário e livro e usa a gem **state_machines** para o atributo `status`.

### Estados

| Estado      | Descrição              |
|------------|------------------------|
| `pending`  | Reserva solicitada     |
| `confirmed`| Reserva confirmada     |
| `borrowed` | Livro emprestado       |
| `returned` | Livro devolvido        |
| `cancelled`| Reserva cancelada      |

### Eventos e transições

- **confirm**: `pending` → `confirmed`
- **borrow**: `confirmed` → `borrowed`
- **return_book**: `borrowed` → `returned`
- **cancel**: `pending` ou `confirmed` → `cancelled`

### Uso no código

```ruby
reservation = user.reservations.create!(book: book)  # status: pending
reservation.confirm   # pending -> confirmed (persiste no banco)
reservation.borrow    # confirmed -> borrowed
reservation.return_book  # borrowed -> returned
reservation.cancel    # cancela se pending ou confirmed
```

Predicados: `reservation.pending?`, `reservation.confirmed?`, etc.  
Scopes: `Reservation.with_status(:pending)`, `Reservation.without_status(:cancelled)`.

**Segurança:** ao expor transições via controller, valide autorização (ex.: só o dono da reserva ou um admin pode confirmar/cancelar) e não confie em parâmetros de status vindos do cliente; use apenas os eventos (`confirm`, `borrow`, etc.).

### Interface de reservas (views e controllers)

- **Rotas:** `resources :reservations` — listagem, show, new, create, edit, update; **member** `patch :transition` para transição de status.
- **Controller:** `ReservationsController` — usa `Reservations::CreateProcessor` para criação; update direto no controller; **transition** usa `Reservations::TransitionStatusProcessor` e parâmetro `event` (confirm, borrow, return_book, cancel).
- **Service/Processor:** `Reservations::CreateService` e `Reservations::CreateProcessor` para criar reservas (user_id, book_id; status inicia em `pending`). **Reservations::TransitionStatusService** e **TransitionStatusProcessor** para transicionar status (evento permitido e estado atual validados; apenas eventos na whitelist são aceitos).
- **Views:** `app/views/reservations/` — index, show, new, edit e partial `_form`. Na **show**, botões para transicionar status (apenas eventos permitidos para o estado atual).
- **Testes:** `spec/services/reservations/create_service_spec.rb`, `spec/processors/reservations/create_processor_spec.rb`, `spec/requests/reservations_spec.rb`; para transição: `spec/services/reservations/transition_status_service_spec.rb`, `spec/processors/reservations/transition_status_processor_spec.rb` e exemplos em `spec/requests/reservations_spec.rb` (PATCH transition).

* ...

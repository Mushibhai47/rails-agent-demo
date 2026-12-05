# Agent Guide for `rails-agent-demo`

This repository is a Ruby on Rails application. Follow these rules on every task.

## 1. Architecture & Key Directories
- `app/models/` — ActiveRecord models (`Coupon`, `Order`)
- `app/services/` — Domain business logic (`CheckoutPricingService`)
- `app/controllers/` — HTTP controllers (`OrdersController`)
- `test/` — Minitest suite (`test/models/`, `test/services/`)
- `config/` — Rails configuration and routes

## 2. How to Run Tests
Run the full test suite before and after making changes:
```bash
bundle exec rails test
```
All tests must pass with zero failures and zero errors before opening a Pull Request.

## 3. Coding Conventions
- Keep business logic inside `app/services/` or model domain methods rather than controllers.
- Write clear, minimal diffs focused only on the requested ticket.
- Always add or update Minitest unit/service tests to cover the bug fix and edge cases.
- Use `Time.current` (not `Time.now`) for time-sensitive checks so Rails time helpers and timezones work consistently.

## 4. Forbidden Files & Guardrails
- **NEVER** modify `config/master.key`, `config/credentials*`, `.env*`, or production deployment settings.
- **NEVER** push directly to `main`, merge a PR, or run destructive database commands (`db:drop`, `db:reset` in shared environments).
- **NEVER** include secrets, tokens, or credentials in code, commits, or PR descriptions.

## 5. Pull Request Expectations
Every PR must include:
1. Root cause explanation
2. Summary of files changed
3. Verified `bundle exec rails test` output
4. Rollback note (e.g., `git revert <commit>`)

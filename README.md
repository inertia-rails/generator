# Inertia Rails Generator

[![Test](https://github.com/inertia-rails/generator/actions/workflows/test.yml/badge.svg)](https://github.com/inertia-rails/generator/actions/workflows/test.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

> **Beta:** This generator will replace the built-in `rails generate inertia_rails:install`
> command in a future release of [inertia_rails](https://github.com/inertia-rails/inertia_rails).

Interactive Rails application template for setting up
[Inertia Rails](https://inertia-rails.dev) with React, Vue, or Svelte.

You can choose between two setup paths:

- **Foundation** — a modular setup where you pick features individually
  (TypeScript, Tailwind, shadcn, ESLint, SSR, and more).
- **Starter Kit** — a batteries-included app with authentication, dashboard,
  settings pages, dark mode, and sidebar/header layouts (similar to
  [Laravel Breeze](https://laravel.com/docs/starter-kits)).

## Usage

### New app

Create a new Rails app with Inertia pre-configured:

```sh
rails new myapp -m https://inertia-rails.dev
```

### Existing app

Run the generator against an existing Rails app. It auto-detects your
framework, TypeScript, Tailwind, Vite, and package manager:

```sh
rails app:template LOCATION=https://inertia-rails.dev
```

### Non-interactive mode

Set environment variables to skip prompts. This is useful for CI and scripting:

```sh
INERTIA_FRAMEWORK=react \
INERTIA_STARTER_KIT=1 \
rails new myapp -m https://inertia-rails.dev
```

When there is no TTY, the generator never waits for input: any option that is
neither set via env nor auto-detected fails fast with a message naming the
missing variable.

Two extra switches exist for existing-app runs:

- `INERTIA_ALLOW_DIRTY=1` — proceed despite uncommitted git changes (by
  default the generator refuses, so a failed install can be rolled back with git).
- `INERTIA_FRESH_APP=0|1` — override fresh-vs-existing app detection (rarely
  needed; detection is based on whether a booted Rails app is present).

## Setup paths

### Foundation

Pick individual features for your project. The following options are available:

| Option            | Env variable             | Values                          | Default     |
|-------------------|--------------------------|---------------------------------|-------------|
| Framework         | `INERTIA_FRAMEWORK`      | `react`, `vue`, `svelte`        | `react`     |
| Vite integration  | `INERTIA_VITE`           | `rails_vite`, `vite_rails`      | `rails_vite` |
| TypeScript        | `INERTIA_TS`             | `1` / `0`                       | prompted    |
| Tailwind CSS v4   | `INERTIA_TAILWIND`       | `1` / `0`                       | prompted    |
| shadcn/ui         | `INERTIA_SHADCN`         | `1` / `0` (requires Tailwind + TS) | prompted |
| ESLint + Prettier | `INERTIA_ESLINT`         | `1` / `0`                       | prompted    |
| SSR               | `INERTIA_SSR`            | `1` / `0`                       | prompted    |
| Typelizer         | `INERTIA_TYPELIZER`      | `1` / `0`                       | prompted    |
| Alba serializers  | `INERTIA_ALBA`           | `1` / `0`                       | prompted    |
| Test framework    | `INERTIA_TEST_FRAMEWORK` | `minitest`, `rspec`             | `minitest`  |
| System tests      | `INERTIA_SYSTEM_TESTS`   | `1` / `0`                       | prompted    |

Foundation generates a welcome page with a `HomeController` and a root route
to get you started.

### Starter Kit

The Starter Kit forces TypeScript, Tailwind, shadcn/ui, ESLint, and Typelizer
on, asks about SSR and browser system tests (default: yes for both), offers
teams (default: no), and adds full authentication:

```sh
INERTIA_FRAMEWORK=react INERTIA_STARTER_KIT=1 \
rails new myapp -m https://inertia-rails.dev
```

The Starter Kit includes:

- Authentication (register, login, forgot/reset password, email verification)
- Dashboard with sidebar and header layout variants
- Settings pages (profile, password, email, appearance, sessions)
- Dark mode with system/light/dark preferences
- Controller and mailer test suites (Minitest or RSpec)
- Flake-free browser system tests with capybara-lockstep (optional)
- Alba + Typelizer for typed serializers (optional)
- Teams (optional, see below)

Pre-built starter kit apps are also available as standalone repos:

- [inertia-rails/react-starter-kit](https://github.com/inertia-rails/react-starter-kit)
- [inertia-rails/vue-starter-kit](https://github.com/inertia-rails/vue-starter-kit)
- [inertia-rails/svelte-starter-kit](https://github.com/inertia-rails/svelte-starter-kit)

Each repo has a `teams` branch with the teams variant.

#### Teams

Answer yes to the teams prompt, or set `INERTIA_TEAMS=1`:

```sh
INERTIA_FRAMEWORK=react INERTIA_STARTER_KIT=1 INERTIA_TEAMS=1 \
rails new myapp -m https://inertia-rails.dev
```

This adds:

- A personal team for every user, plus any number of shared teams
- Three roles, checked with [Action Policy](https://actionpolicy.evilmartians.io):
  owner (everything), admin (rename, invite), member (view, leave)
- Email invitations: the email links to the sign in page, and the invitation
  is accepted or declined from the dashboard; expired ones are deleted daily
- Deleting an account is refused while it owns a team other people belong to
- A team switcher, and team settings under Settings → Teams
- Team pages under `/:team_id/...`, so links and browser tabs keep pointing
  at the same team; `/dashboard` redirects to the current team

To put a page of your own under a team, add its route to the
`scope ":team_id"` block and include `TeamScoped` in the controller.

## Features

Both setup paths share the following features:

- **Auto-detection** — detects existing Vite, framework, TypeScript, Tailwind,
  and package manager in existing apps
- **Package managers** — npm, yarn, pnpm, and bun
- **Live props** — apps using Action Cable and Inertia Rails 3.24 or newer get
  an `InertiaChannel` and a browser transport that connects when a page first
  subscribes. [Live props guide](https://inertia-rails.dev/guide/live-props)
- **Conflict cleanup** — removes `importmap-rails`, `turbo-rails`, and
  `stimulus-rails` in fresh apps. Blocks if `jsbundling-rails` or
  `cssbundling-rails` are present (they conflict with the Vite setup this
  generator installs)
- **Rails Vite** — sets up [rails_vite](https://github.com/skryukov/rails_vite)
  with HMR, SSR support, and framework-specific plugins
  (`@vitejs/plugin-react`, `@vitejs/plugin-vue`, `@sveltejs/vite-plugin-svelte`).
  Apps can use [vite_rails](https://vite-ruby.netlify.app) instead: pick it
  for a fresh app (same `app/javascript` folder, assets served straight from
  the Vite dev server), or keep it in an app that already has it
- **shadcn/ui** — React
  ([shadcn](https://ui.shadcn.com)), Vue
  ([shadcn-vue](https://www.shadcn-vue.com)), Svelte
  ([shadcn-svelte](https://www.shadcn-svelte.com))
- **Dockerfile** — generates a production Dockerfile with Node.js, your
  package manager, and SSR support when `--docker` is used
- **CI workflow** — generates a GitHub Actions workflow with lint, type check,
  and test jobs. Adds a separate `lint_js` workflow for existing apps
- **Dependabot** — adds the `npm` ecosystem to your existing
  `.github/dependabot.yml`
- **Node version** — writes a `.node-version` file (stamped from your local
  Node unless one already exists); CI workflows and the Dockerfile read the
  same value, so there is a single place to bump it
- **`Procfile.dev` and `bin/dev`** — starts Vite dev server alongside Rails

## Tips

You can combine the generator with standard `rails new` flags:

```sh
# PostgreSQL + Docker
rails new myapp --database=postgresql --docker \
  -m https://inertia-rails.dev

# With devcontainer
rails new myapp --devcontainer -m https://inertia-rails.dev

# Skip default Rails extras
rails new myapp --skip-action-mailbox --skip-action-text \
  --skip-active-storage -m https://inertia-rails.dev
```

For existing apps, the Foundation path is recommended. If you need
authentication, add
[authentication-zero](https://github.com/lazaronixon/authentication-zero)
separately after running the generator.

### TypeScript version

Generated apps pin `typescript@~6.0` rather than TypeScript 7. On React this
is a hard requirement: `typescript-eslint` currently declares a peer range of
`>=4.8.4 <6.1.0`, so bumping TypeScript past 6.0.x breaks `npm install`. Vue
and Svelte have no upper cap (`vue-tsc` and `svelte-check` accept `>=5.0.0`),
but share the pin for a consistent, tested toolchain. Feel free to loosen the
pin once your linting stack supports newer TypeScript.

## Development

Install dependencies and run the default task (compile, test, lint):

```sh
bundle install
bundle exec rake
```

Run the end-to-end tests. These are slow because each test runs `rails new`:

```sh
bundle exec rake test:e2e
```

Generate starter kit apps locally:

```sh
bundle exec rake starter:react   # tmp/react-starter-kit/
bundle exec rake starter:vue     # tmp/vue-starter-kit/
bundle exec rake starter:svelte  # tmp/svelte-starter-kit/
bundle exec rake starter:all     # all three
```

Set `INERTIA_TEAMS=1` to generate the teams variant.

Run the detect + prompts phase without making changes (useful for debugging):

```sh
bundle exec rake detect              # against a fresh app
bundle exec rake detect APP=path/to  # against an existing app
```

Test a specific matrix of configurations:

```sh
ruby test/matrix_test.rb                  # Round 1: 6 configs
ruby test/matrix_test.rb --round 2        # Rounds 1-2: 15 configs
ruby test/matrix_test.rb --round 5        # All rounds: 27+ configs
ruby test/matrix_test.rb --only react_max # Re-run one config
```

## License

MIT

# AGENTS.md

## Project Summary

This is a small Ruby gem and CLI for sending Feishu app notifications. The installed command is `feishu-notifier`; do not reintroduce the old `feishu-notify` command or compatibility alias.

## Ruby Version

- Always read `.ruby-version` before running Ruby, Bundler, gem, or test commands.
- Current project Ruby is `ruby-3.4.7`.
- When RVM is available, run commands through:

```bash
source /usr/local/rvm/scripts/rvm && rvm use ruby-3.4.7 && <command>
```

## Common Commands

Install dependencies:

```bash
source /usr/local/rvm/scripts/rvm && rvm use ruby-3.4.7 && bundle install
```

Run tests:

```bash
source /usr/local/rvm/scripts/rvm && rvm use ruby-3.4.7 && bundle exec rake test
```

Build the gem:

```bash
source /usr/local/rvm/scripts/rvm && rvm use ruby-3.4.7 && gem build feishu_notifier.gemspec
```

Dry-run the CLI:

```bash
source /usr/local/rvm/scripts/rvm && rvm use ruby-3.4.7 && bin/feishu-notifier --dry-run --level info --text "Hello"
```

## Configuration and Secrets

- `.env` contains real Feishu credentials and is intentionally ignored by git.
- Never commit `.env`, generated credentials, access tokens, app secrets, or command output that includes secrets.
- Keep `.env.example` safe for git by using placeholders for secrets.
- The default recipient uses `receive_id_type=user_id`.

## Implementation Notes

- The Feishu client calls `auth/v3/tenant_access_token/internal` first, then `im/v1/messages`.
- Text messages use `msg_type=text` and `content={"text": ...}`.
- Custom cards use `msg_type=interactive` and are built in `FeishuNotifier::Card.custom`.
- Built-in custom card levels are `info`, `debug`, and `error`.
- Existing CardKit cards and templates are still supported through `Card.by_id` and `Card.template`, but the preferred path is custom cards.

## Release Notes

- Bump `lib/feishu_notifier/version.rb` when changing packaged behavior.
- Run tests and `gem build feishu_notifier.gemspec` before committing release-related changes.
- Generated `.gem` files are ignored and should not be committed.

## Git Workflow

- Commit completed feature changes.
- Do not revert unrelated user changes if the worktree is dirty.

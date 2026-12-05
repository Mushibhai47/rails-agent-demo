# Rails Agent Demo

Sample Ruby on Rails application used to demonstrate an autonomous coding agent fixing a ticket end-to-end (branch -> code & regression test -> passing Rails test suite -> Pull Request for human review).

## Running Tests
```bash
bundle install
bundle exec rails test
```

See `AGENT_GUIDE.md` for repository conventions and agent safety rules.

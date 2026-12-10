# SkillSwap

SkillSwap is a Ruby on Rails SaaS app for the **Peer Learning Centre**. Students offer skills they can teach and ask for help with skills they need. Centre staff match each request with a peer tutor and track the sessions until they are completed.

**Team:** Saud Alshdayyid (202304096, Product Owner), Muteb Alrshdan (202304115, Scrum Master), Bshr Alshammari (202304088, Developer). All three members also write code.

**Course:** SENG 361 Team Project, Option 3 (SkillSwap)

## Features

| Who | What they can do |
|---|---|
| Student | Sign up and log in; offer skills (level, description, availability); browse offers by skill; ask for help; see their matches; schedule sessions; rate a completed session 1–5 with a comment |
| Tutor (a student) | Mark a session as completed |
| Centre staff (admin) | See open requests; see suggested tutors for the same skill; create matches; complete or cancel matches; manage the skill list; see a report of completed sessions, hours and ratings by tutor and skill |

The **session rating** feature was added in Sprint 2 after the client changed the requirements.

## Requirements

- Ruby 3.3
- Bundler (`gem install bundler`)
- SQLite 3 (used for development and tests)

## Setup

```bash
git clone <repository-url> skillswap
cd skillswap
bundle install
bin/rails db:setup     # creates the database, loads the schema and the demo data
bin/rails server
```

Then open http://localhost:3000

### Demo accounts (password for all: `password`)

| Role | Email |
|---|---|
| Centre staff (admin) | centre@skillswap.test |
| Student / tutor | sara@skillswap.test |
| Student / learner | nora@skillswap.test |

Other students: omar@, fahad@, reem@ (all `@skillswap.test`).

To reset the demo data: `bin/rails db:reset`

## Running the tests

```bash
bin/rails test
```

There are 12 tests: model rules (unique email, no duplicate offers, same-skill matching, no self-matching, rating rules) and full flows (sign up, permissions, admin match → tutor completes → learner rates → report).

## Data model

```
User ──< Offer >── Skill ──< HelpRequest >── User
           │                     │
           └──────< Match >──────┘
                     │
                     └──< TutoringSession (scheduled_at, duration, location, status, rating, feedback)
```

- **Matching rule:** a request is matched with an active offer for the same skill from a different student. The centre picks the tutor from the suggested list.
- **Statuses:** HelpRequest `open → matched → closed`; Match `active → completed / cancelled`; TutoringSession `scheduled → completed / cancelled`.

## How we worked

- Branches: one `feature/...` branch per user story, merged into `main` by pull request only.
- Every pull request was checked by the Product Owner against the story's acceptance criteria, with a review comment, before merging.
- Two one-week sprints; see the final report for the backlog, sprint notes and retrospective.

# Scattergories

Scattergories is a small Ruby on Rails API for playing a Scattergories-style word game.
Players join a room, get a starting letter, and write words for categories like name,
animal, food, and object. The app scores answers automatically.

Setup
- Ruby: 3.4, Rails: 8.1, DB: PostgreSQL 16
- Install dependencies:
	- `bundle install`
- Create and migrate the database:
	- `bin/rails db:create db:migrate`
- Start the server:
	- `bin/rails server` (open http://localhost:3000)

Scoring (short)
- Unique valid answer → 10 points
- Valid but duplicated answer → 5 points
- Invalid or empty answer → 0 points

Where to look
- Scoring logic: [app/services/score_calculator.rb](app/services/score_calculator.rb)
- Models: [app/models](app/models)

Status
Small learning project — core scoring and data model are working.

# Campus Desk

## Project Description

Campus Desk is a web application for reporting and managing classroom equipment problems.

Students can create repair tickets, and university staff can manage rooms and update ticket status.

## Technologies

- Ruby 3.4.13
- Ruby on Rails 8.1.4.1
- SQLite3
- Hotwire Turbo
- HTML and CSS

## Main Entities

### Room
- id
- name

### Ticket
- id
- title
- description
- status
- room_id

One room can have many tickets.
Each ticket belongs to one room.

## User Stories

- As a student, I want to report equipment problems so that staff can repair them.
- As a staff member, I want to manage tickets so that I can organize repairs.
- As a student, I want to check ticket status so that I can follow repair progress.

## Frontend Choice

I chose Rails with Turbo because it is simple to develop and allows the frontend and backend to work in one application.

## Prerequisites

- Ruby 3.4.13
- Bundler
- SQLite3
- Git

## Installation

Clone the repository and enter the project directory.

```bash
bundle install
bin/rails db:setup
```

## Running the Application

```bash
bin/rails server
```

Open http://localhost:3000

## Testing

```bash
bin/rails test
```

## Health Check

http://localhost:3000/up

Expected response: HTTP 200 OK.
## Task 6 - Database Improvements

- Added NOT NULL constraints.
- Added a default ticket status.
- Added indexes for status and created_at.
- Added Room and Ticket associations.
- Added model validations.
- Added six model tests.

### Test Results

- Rails tests: 20 tests, 28 assertions.
- System tests: 1 test, 2 assertions.
- No failures or errors.
## Task 7 - Search, Filtering and Pagination

- Added room search by name.
- Added ticket search by title.
- Added ticket status filtering.
- Added sorting for rooms and tickets.
- Added pagination with five records per page.
- Displayed ticket counts for each room.
- Improved the user interface with CSS.
- Added responsive page layouts.
- Enabled GitHub Actions for the task7 branch.
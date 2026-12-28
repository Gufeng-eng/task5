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
## Task 8 - Final Project

### Project Description

Campus Desk is a Ruby on Rails web application
for managing campus rooms and maintenance tickets.

### Technologies

- Ruby 3.4.13
- Ruby on Rails 8.1.4.1
- SQLite
- HTML and CSS
- Git and GitHub
- GitHub Actions

### Installation

```bash
git clone https://github.com/Gufeng-eng/task5.git
cd task5
bundle install
bin/rails db:prepare
bin/rails db:seed
bin/rails server
```

Open http://localhost:3000 in your browser.

### Main Features

- Create, view, edit and delete rooms.
- Create, view, edit and delete tickets.
- Search rooms by name.
- Search tickets by title.
- Filter tickets by status.
- Sort rooms and tickets.
- Pagination with five records per page.
- Display the number of tickets for each room.
- Database constraints and model validations.
- Responsive user interface.

### Database ER Diagram

```mermaid
erDiagram
    ROOMS ||--o{ TICKETS : has

    ROOMS {
        integer id PK
        string name
        datetime created_at
        datetime updated_at
    }

    TICKETS {
        integer id PK
        integer room_id FK
        string title
        text description
        string status
        datetime created_at
        datetime updated_at
    }
```

One room can have many tickets.
Each ticket belongs to one room.

### Route Reference

| Method | Route | Description |
|--------|-------|-------------|
| GET | / | Home page |
| GET | /rooms | List rooms |
| GET | /rooms/new | New room form |
| POST | /rooms | Create room |
| GET | /rooms/:id | Show room |
| GET | /rooms/:id/edit | Edit room form |
| PATCH | /rooms/:id | Update room |
| DELETE | /rooms/:id | Delete room |
| GET | /tickets | List tickets |
| GET | /tickets/new | New ticket form |
| POST | /tickets | Create ticket |
| GET | /tickets/:id | Show ticket |
| GET | /tickets/:id/edit | Edit ticket form |
| PATCH | /tickets/:id | Update ticket |
| DELETE | /tickets/:id | Delete ticket |
| GET | /up | Health check |

### Testing

```bash
bin/rubocop
bin/rails test
bin/rails test:system
```

### Continuous Integration

GitHub Actions runs the following checks:

- Ruby security scan
- JavaScript security scan
- Code style checks
- Rails tests
- System tests

### Environment Configuration

SQLite is used for local development.
See `.env.example` for environment configuration.

### Video Demonstration

The project demonstration video is submitted separately
as an MP4 file.

File name: Campus_Desk_Task8_Demo.mp4

### Author

Gufeng-eng
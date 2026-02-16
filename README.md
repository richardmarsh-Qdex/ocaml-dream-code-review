# Code Review Platform - OCaml + Dream

A code review platform built with OCaml and Dream framework.

## Features

- Code review creation and management
- Comment system
- Review status tracking
- RESTful API endpoints

## Installation

```bash
opam install . --deps-only
dune build
```

## Running

```bash
dune exec ./main.exe
```

The server will listen on `http://localhost:3000`

## API Endpoints

- GET /api/reviews - Get all reviews
- POST /api/reviews - Create review
- GET /api/reviews/:id - Get review by ID
- POST /api/reviews/:id/comments - Add comment to review

## Tech Stack

- OCaml
- Dream Framework
- Lwt

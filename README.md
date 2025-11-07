# clean_architecture_exampol

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

Clean Architecture Flutter Example

Simple Flutter app demonstrating a tiny Clean Architecture split (data/domain/presentation).

What it does

- Fetches posts from JSONPlaceholder (GET /posts)
- Creates a new post via JSONPlaceholder (POST /posts) and prepends it to the list

Project structure (minimal)

- lib/data: models, datasources, repository implementations
- lib/domain: entities, repository interfaces, usecases
- lib/presentation: provider and UI pages

Run

1. Ensure Flutter is installed and on PATH.
2. From project root run:

   flutter pub get
   flutter run

How to test

- The app opens a list of posts fetched from https://jsonplaceholder.typicode.com/posts
- At the bottom there is a simple form (title/body). Fill it and press "Create Post" to POST to the API. The created post will show at top.

Notes

- This is a minimal educational sample for students. It focuses on separation of concerns.
- Next steps: add error handling, caching, unit tests, and input validation.

# clean_architecture_exampol

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

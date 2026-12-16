# Community Hub Directory Management System

## Project Description
The **Community Hub Directory Management System** is a command-line Dart application built for the Community Hub project to manage local businesses and community services. It demonstrates structured object-oriented design, collection processing, asynchronous data loading, null safety, searching, filtering, and sorting.

## Concepts Used
- **Classes & Encapsulation:** Modeling business records via `Listing` and encapsulating state and operations inside `DirectoryService`.
- **Lists & Maps:** Storing listings in a `List<Listing>` and aggregating category counts using `Map<String, int>`.
- **Null Safety:** Using nullable types (`String?`) and null-coalescing operators (`??`) for optional fields such as `website`, `phoneNumber`, and `description`.
- **Asynchronous Programming:** Simulating external data retrieval with `Future<void>`, `async`, `await`, and `Future.delayed`.
- **Collection Operations & Loops:** Iterating with `for` loops and `forEach`, filtering with `.where()`, and ordering records with `.sort()` on a copied list.

## Features Implemented
- **Listing Model:** Represents local businesses (`id`, `name`, `category`, `neighborhood`, `rating`, `monthlyFee`, `isVerified`, plus optional `website`, `phoneNumber`, and `description`).
- **Sample Community Listings:** Includes local businesses across categories such as Food & Cafe, Auto & Mobility, Health & Wellness, and Education & Tech.
- **Simulated Data Loading:** Asynchronously loads sample directory entries after a short delay.
- **Directory Report Generation:** Computes total listings, verified count, average rating, total monthly fees, and category counts.
- **Filtering:** Filters listings by `category`, `neighborhood`, `minRating`, and `onlyVerified`.
- **Name Searching:** Performs case-insensitive partial matching on business names.
- **Sorting:** Sorts listings by `rating`, `name`, or `fee` in ascending or descending order without mutating the source list.

## Challenges Encountered
- **Package Resolution & SDK Constraint:** Resolving `package:community_hub_directory/...` imports required setting a valid `sdk` lower bound in `pubspec.yaml` and running `dart pub get` to generate `.dart_tool/package_config.json`.
- **Safe Optional Fields & Non-Mutating Sort:** Providing sensible fallback strings when optional fields are `null`, and copying `_listings` before `.sort()` so sorting does not alter the underlying list order.

## Lessons Learned
- Separating data models (`lib/models/listing.dart`), business logic (`lib/services/directory_service.dart`), and entry points (`bin/main.dart`) keeps Dart CLI projects modular and easy to maintain.
- Combining `??` fallbacks with defensive list copies prevents subtle null or state-mutation bugs as features grow.

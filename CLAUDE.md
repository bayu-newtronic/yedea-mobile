# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Toolchain

Flutter is pinned to **3.27.3 via FVM** (`.fvmrc`). Always prefix `flutter`/`dart` with `fvm`. The Dart package name is `boilerplate` (imports are `package:boilerplate/...`); the app ID is `com.newtronic.boilerplate`. Only **Android and iOS** are targeted — the web/desktop platform folders were removed on purpose; don't regenerate them.

`.env` (copied from `.env.example`, provides `BASE_URL`) is bundled as a Flutter asset and loaded in `main()` — the app fails to start without it.

## Commands

```bash
fvm flutter pub get
fvm flutter run
fvm flutter analyze                                   # lints: flutter_lints defaults
fvm flutter test                                      # all tests
fvm flutter test test/widget_test.dart                # single file
fvm flutter test --plain-name "App opens on the Welcome"   # single test by name
```

## Architecture

Feature-first clean architecture: `lib/core/` (shared infrastructure) and `lib/features/<feature>/{data,domain,presentation}`. No feature currently implements the full data/domain/presentation flow (the `posts` example was removed); new features should still follow that shape. Dependency direction is `presentation → domain ← data`; `domain` is pure Dart.

**Dependency injection — no `get_it`.** Everything is wired through widgets:
- App-wide singletons (`ApiClient`, `DownloadService`, data sources, repositories) are `RepositoryProvider`s in the `MultiRepositoryProvider` in `lib/main.dart`, each built from `context.read<...>()` of the providers above it. Register a new feature's data source + repository there, typed by the abstract interface.
- Blocs are created at page level via `BlocProvider`, constructing use cases from `context.read<Repository>()`.
- `ThemeCubit` sits at the root and receives the `SharedPreferences` instance awaited in `main()`.

**Error flow (two-tier):**
1. `core/network/ApiClient` wraps **Dio** and translates every `DioException` into data-layer exceptions from `core/error/exceptions.dart` (`NetworkException`, `ApiTimeoutException`, `ServerException`, `ParsingException`). Data sources must go through `ApiClient`, never Dio directly.
2. Repository impls catch those exceptions and **throw** domain `Failure`s (`core/error/failures.dart`) — they don't return Either/Result types.
3. Blocs catch `Failure` and emit a single state class with a status enum (`loading/success/error`) plus `errorMessage`, via `copyWith`.

`DownloadService` shares the same exception types and `LoggingInterceptor`; it saves to the Downloads dir with a fallback to app documents.

**Routing:** a single static `GoRouter` in `core/router/app_router.dart` with named routes. `/` is A1 · Selamat datang; route names live in `core/router/route_names.dart`. Pass entities to detail pages via `state.extra` (navigate with the object, not just the id). Navigation is logged through `AppLogger.routing`.

**Logging:** use `AppLogger` (`core/utils/app_logger.dart`, wraps `dart:developer` `log` with named channels) rather than `print`.

## Testing notes

Widget tests that pump `MyApp` must call `dotenv.testLoad(...)` and `SharedPreferences.setMockInitialValues({})` first, and end with `await tester.pump(Duration.zero)` to flush Dio's internal timer (see `test/widget_test.dart`).

## Project skills

`.claude/skills/` contains `rename-flutter-project` (Dart name / app ID rename script) and `jira-implement-ticket`. The project is **not a git repository**, so destructive bulk changes can't be reverted — confirm before running them.

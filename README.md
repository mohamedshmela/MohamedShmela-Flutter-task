# it_legend_task - Flutter App

A friendly, a Flutter demo app that showcases product listings, local persistence (likes, cart) and filter selections — powered by sqflite and flutter_bloc (Cubit).

# Project overview

This project is a Flutter mobile app built with Arabic / RTL in mind. It displays a list of offers (products) and provides local features such as:

* Save product state (liked / in cart) locally

* Add / remove user plans (custom text entries)

* Store filter selections (persisted locally)

* Custom UI elements (ribbon labels, custom nav bar indicator, product cards)

* Uses Cubit (from flutter_bloc) for app state management and sqflite for local persistence

# Tech stack

* Flutter (Dart)

* State management: flutter_bloc (Cubit)

* Local DB: sqflite

* Path utilities: path

* Fonts: google_fonts (Tajawal is used in the app theme)

* SVG support: flutter_svg (used for vector icons/assets)

* Other: standard Flutter widgets and Material 3 NavigationBar (with custom indicator styling)

(These packages are referenced in the project pubspec.yaml.)

# Architecture

* The app uses a simple and pragmatic architecture:

* UI layer: lib/screens/* and lib/components/* contain visual widgets (cards, banners, navigation items).

* State layer: lib/cubit/* (three main Cubits)

    * ProductsCubit — manages product states (liked, inCart) and synchronizes with the database.

    * PlansCubit — manages user plans (add/delete/list) persisted in the plans table.

    * FiltersCubit — manages available / selected filters saved in the filters table.

* Persistence layer: lib/services/database_service.dart — central DatabaseService (singleton) that:

    * Initializes SQLite database and tables

    * Provides CRUD methods for products, plans, and filters tables

* Assets & styling: google_fonts text theme, custom paint / clipper components for ribbons and shapes, custom navigation bar styling.

* The app follows the Cubit pattern: UI dispatches actions to the Cubit, Cubit performs DB operations via DatabaseService, then emits states to which UI reacts.

# Features

* RTL-ready UI (app locale set to Arabic)

* Product list with per-product persisted flags:

    * isLiked (0 or 1)

    * inCart (0 or 1)

    * Products themselves are part of the app assets/list; their state is persisted (product index stored in DB)

* Plans management: add/delete custom plan text (persisted)

* Filters management: save selected filters (persisted)

* Custom components:

    * Ad/product cards

    * Category / subcategory lists (including horizontal lists inside a vertical ListView)

    * Ribbon-like label (custom ClipPath / CustomPainter)

    * Navigation bar with custom underline indicator

* Uses TextPainter in some components to measure text and create custom-width underlines

* Uses RichText/TextSpan for precise text styling (currency, strike-through, colored ellipsis workaround)

# Database (tables summary)

* DatabaseService creates and manages three tables:

    * products

        * id (autoincrement primary key)

        * productIndex (unique index for product identity)

        * isLiked (0 / 1)

        * inCart (0 / 1)

    * plans

        * id (autoincrement)

        * planText (string) — user added plans, supports add/delete

    * filters

        * id (single row expected)

        * many columns (e.g., kind, roomsNum, payment, status)

## Screenshots
* Screenshots for this project found in this path: it_legend_task\screenshots

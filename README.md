# kingprice
A Flutter app for browsing Pokémon with login functionality, favorites, pagination, search, and theme toggling (light/dark mode).

## Setup Instructions

**Clone the repository**
git clone https://github.com/yourusername/kingprice.git

**Navigate to directory**
cd kingprice

**Install Dependancy**
flutter pub get

**Tech Stack**
Flutter & Dart
Firebase (Auth, Core)
BLoC (flutter_bloc) for state management
HTTP package for Pokémon API calls

**Architectural Decisions**
State management: flutter_bloc for centralized state handling, including Pokémon data, favorites, and theme toggling.
A single HomeBloc manages the state across Home and FavoritesScreen.
Theme management: Theme is toggled globally using isDark state in HomeLoadedState.
Network layer: Simple HTTP calls to Pokémon API. 

# Flutter Social Media Feed App

A Flutter project that replicates a **social media feed experience** with posts, images, and videos.  
It integrates APIs, displays cached data, and provides interactive UI for users.

---

## Features
- Fetch and display posts (images + videos) from API
- Infinite scrolling feed
- Video playback support
- View comments modal
- Clean architecture with separation of concerns
- Optimized with caching (images, API responses)

---

## Setup Instructions

1. **Clone the repository**
   git clone https://github.com/your-username/social-feed-app.git
   cd social-feed-app

2. **Install dependencies**
   flutter pub get

3. **Run the project**
   flutter run

Folder Structure

lib/
│
├── data/
│   ├── models/         # Data models (Post, User, Comment, etc.)
│   ├── datasources/    # API services (Dio integration)
│   └── repositories/   # Data layer repositories
│
├── domain/
│   ├── entities/       # Core business entities
│   ├── repositories/   # Abstract repository interfaces
│   └── usecases/       # Business logic (use cases)
│
├── presentation/
│   ├── screens/        # UI Screens (Feed, Comments)
│   ├── widgets/        # Reusable widgets (PostCard, VideoPlayer, etc.)
│   └── state/          # State management (Cubit/Bloc)
│
└── main.dart           # App entry point

**Architecture**

The project follows Clean Architecture + MVVM pattern:

    Data Layer -> API integration, models, repositories
    Domain Layer -> Business entities & use cases
    Presentation Layer -> Flutter UI with state management

**Packages Used**

dio -> API calls

flutter_bloc -> State management

hive -> Local database for offline storage

hive_flutter -> Hive Flutter bindings

path_provider -> File system paths

cached_network_image -> Image caching

video_player -> Video playback

visibility_detector -> Detect widget visibility for video play/pause

connectivity_plus -> Network connectivity checks

flutter_cache_manager -> Cache management for media

intl -> Date/number formatting


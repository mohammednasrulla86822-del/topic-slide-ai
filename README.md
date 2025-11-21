lib/
│
├── config/           # App colors, themes, API constants, Supabase config
├── error/            # Error handling, network exceptions
├── feature/          # Core app features
│   ├── auth/         # Login, Signup, Splash screens
│   ├── common/       # Shared UI components (snackbar, loaders)
│   ├── home/         # Home screen + repository
│   ├── result/       # PDF viewer and result handling
│   └── widgets/      # Buttons, text fields, headers, cards
│
├── global/           # Global configuration and shared utilities
├── models/           # Data models (PPT response, user, session)
├── providers/        # Providers for app state (auth, home, theme)
├── repository/       # Data repositories (auth, PPT, file handling)
├── routes/           # Route definitions & navigation
├── screens/          # High-level UI screens
├── services/         # API service, downloader, local storage, network, Supabase
├── utils/            # Validators, logger, helper functions
│
├── main.dart         # App entry point
└── topslide_app.dart # Root widget + route setup + themes

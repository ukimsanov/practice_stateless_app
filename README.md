# 🎬 Ular's Marvel Collection

> A beautifully crafted Flutter app showcasing my favorite Marvel movies with modern UI/UX design and interactive features.

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)

## ✨ Features

### 🏠 **About Me Tab**
- **Personal Introduction Card** with gradient profile picture
- **Animated Statistics** showing movie count, favorites, and average rating
- **Bio Section** with personal information and interests
- **Hero Animations** for smooth transitions

### 🎭 **Movies Tab**
- **Interactive Movie Cards** with poster images and ratings
- **Search Functionality** - Find movies by title, director, or year
- **Pull-to-Refresh** for smooth user experience
- **Hero Animations** when navigating to movie details
- **Favorite Toggle** with animated heart icons

### ❤️ **Favorites Tab**
- **Dynamic Favorite Movies** with real-time updates
- **Badge Counter** on navigation showing favorite count
- **Empty State Design** with call-to-action buttons
- **Smooth Animations** when adding/removing favorites

### 🎨 **Advanced UI/UX**
- **Dark Theme** with modern color scheme
- **Bottom Navigation** following current app design trends
- **Floating Action Button** with interactive feedback
- **Snackbar Notifications** for user actions
- **Gradient Overlays** and smooth shadows
- **Responsive Design** for different screen sizes

## 🚀 Interactive Features

### 🎯 **Movie Detail Screen**
- **Full-screen movie posters** with hero animations
- **Detailed movie information** including plot, director, and rating
- **Interactive rating display** with star visualization
- **Floating action button** for favorite management
- **Custom app bar** with favorite toggle

### 💫 **State Management**
- **Real-time favorite updates** across all tabs
- **Search state management** with instant results
- **Navigation state persistence**
- **Smooth animations** for state changes

## 🛠️ Technical Implementation

### **Architecture**
```
lib/
├── models/
│   └── marvel_movie.dart          # Data model with favorite functionality
├── data/
│   └── movie_data.dart           # Static movie data
├── screens/
│   ├── about_me_tab.dart         # Personal introduction screen
│   ├── movies_tab.dart           # Movie list with search
│   ├── favorites_tab.dart        # Favorite movies screen
│   └── movie_detail_screen.dart  # Detailed movie view
├── widgets/
│   └── movie_card.dart           # Reusable movie card component
└── main.dart                     # App entry point with navigation
```

### **Key Technologies**
- **StatefulWidget** for interactive state management
- **Hero Animations** for smooth visual transitions
- **Bottom Navigation** for modern app navigation
- **Custom Widgets** for reusable components
- **Asset Management** for local images
- **Material Design 3** for modern UI components

## 🎨 Design Philosophy

This app follows **modern mobile design principles**:

- **Dark Theme** - Easy on the eyes and battery-friendly
- **Card-based Layout** - Clean separation of content
- **Consistent Typography** - Clear hierarchy and readability
- **Meaningful Animations** - Smooth, purposeful transitions
- **Intuitive Navigation** - Bottom navigation following iOS/Android standards
- **Visual Feedback** - Immediate response to user actions

## 📱 Screenshots

*Add screenshots here when you have them!*

## 🏗️ Getting Started

### Prerequisites
- Flutter SDK (>=3.9.0)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/ukimsanov/practice_stateless_app.git
   cd practice_stateless_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add your movie poster images**
   - Create `assets/images/` directory
   - Add movie poster images (see `lib/data/movie_data.dart` for required filenames)
   - Add your profile photo as `assets/images/ular_photo.jpg`

4. **Run the app**
   ```bash
   flutter run
   ```

## 📝 Development Journey

### **Learning Outcomes**
- **Widget Composition** - Building complex UIs from simple components
- **State Management** - Managing app state with StatefulWidget
- **Navigation Patterns** - Implementing modern bottom navigation
- **Asset Management** - Working with local images and resources
- **Animation Systems** - Creating smooth, meaningful transitions
- **Material Design** - Following modern UI/UX principles

### **Technical Challenges Solved**
- **Asset Path Management** - Proper folder structure and pubspec.yaml configuration
- **State Synchronization** - Keeping favorites in sync across multiple screens
- **Navigation Architecture** - Implementing bottom navigation with state preservation
- **Hero Animations** - Creating smooth transitions between screens
- **Responsive Design** - Ensuring great UX across different screen sizes

## 🤝 Contributing

This project started as a CS233 assignment but has evolved into a showcase of modern Flutter development. Feel free to:

- ⭐ **Star this repo** if you found it helpful
- 🐛 **Report bugs** or suggest improvements
- 💡 **Share ideas** for new features
- 🔀 **Submit pull requests** with enhancements

## 📄 License

This project is for educational purposes and personal portfolio showcase.


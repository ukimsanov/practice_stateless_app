# CS233 Assignment 3 - Stateless Widgets
## My Favorite Marvel Movies App

### Reflection

Through this assignment, I significantly deepened my understanding of several core Dart and Flutter concepts. The most impactful learning experience was mastering **widget composition** - understanding how to build complex UIs by combining simple widgets like Scaffold, AppBar, Column, ListView.builder, Card, and ListTile into a cohesive hierarchy. I reinforced my knowledge of **data structures** by creating a custom `MarvelMovie` class with properties like title, year, director, and imagePath, then populating a List with movie objects. The **ListView.builder** implementation was particularly valuable as I learned how it efficiently renders only visible items, making it ideal for scrollable lists.

The main challenges I encountered centered around **asset management** and **UI layout structure**. Initially, I struggled with image paths - learning that Flutter requires exact folder structure matching between code paths (`assets/images/movie.jpeg`) and actual file locations. I solved this by carefully organizing my assets folder and updating the pubspec.yaml file properly. Another challenge was restructuring the app layout to include both a personal introduction card and a scrollable movie list, which required understanding how to use Column with Expanded widgets effectively.

I used **GitHub Copilot** for assistance during this project, primarily for guidance on Flutter best practices and troubleshooting specific issues like asset path configurations. Rather than relying on it for complete solutions, I found it most helpful when asking targeted questions about widget composition and seeking explanations for why certain approaches work better than others. This helped me better understand concepts like proper ListView implementation and modern UI design principles, though most of the core development and problem-solving came from hands-on experimentation and applying class concepts.

The final result is a professional-looking app that showcases both technical skills and personal interests, demonstrating practical application of Flutter's stateless widget architecture.

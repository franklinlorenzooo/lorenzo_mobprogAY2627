# lorenzo_mobprog

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


Laboratory Activity 3: In this activity, I reused PostCard, CustomButton, and CustomInformation to create a personalized profile with Posts, About, and Photos tabs. I used GridView for photos and added support for asset and network images with fallbacks.
The main challenges were incorrect screen navigation and mismatched widget names and parameters. I fixed these by connecting the correct screens and updating the widget constructors while retaining the existing folder structure.

Laboratory Activity 4:
I used Navigator.push with MaterialPageRoute to open the detail screen and pass post information through constructor parameters. Named routes use registered route names instead.
A named constructor has an additional name. Dart provides a default constructor when none is declared. Our DetailScreen uses an unnamed constructor with named parameters.
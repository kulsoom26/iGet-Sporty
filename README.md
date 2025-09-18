# sporty_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

About the project
I have used flutter version 3.22.3 for this project

How the Model is Used?

The CardInfo model is used throughout the application to manage the state of the cards. For instance, when a new card is added, an instance of CardInfo is created and added to the state. Similarly, when displaying the list of cards, each card is represented by an instance of CardInfo.The model is also passed as an argument to the detail screen when a card is clicked, allowing for seamless data transfer between different parts of the application.

State Management

I have used BLoC for state management

Why I Used BLoC?
State management is a crucial aspect of any Flutter application, especially when dealing with dynamic data and UI elements. In this project, I chose to use the BLoC (Business Logic Component) pattern for state management because it allows the business logic to be separated from the UI, making the codebase more modular and easier to maintain.

Here’s a brief overview:

Events: Actions like adding or removing a card are dispatched as events (AddCard, RemoveCard). These events trigger changes in the state.
State: The state (CardLoadSuccess, CardOperationFailure, etc.) represents the current status of the UI. The state is updated based on the events and is used to render the UI accordingly.
BLoC: The core logic of handling events and updating the state is encapsulated in the CardBloc. This ensures that the UI remains responsive and consistent with the underlying data.

UI Design

Responsive Design
The project uses flutter_screenutil to achieve a responsive UI. This ensures that the app looks good on different screen sizes by scaling dimensions like padding, font sizes, and margins according to the screen size.

Dynamic Grid Layout
A staggered grid layout is implemented using flutter_staggered_grid_view. This allows for a dynamic display of cards, where cards can have different sizes and occupy varying amounts of space in the grid.

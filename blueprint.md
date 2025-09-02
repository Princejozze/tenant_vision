# Tenant Vision - Application Blueprint

## Overview

Tenant Vision is a mobile application designed for property owners and managers to efficiently track and manage their rental properties. The app provides a centralized platform to monitor property occupancy, manage tenant information, and keep track of financial records. With an intuitive and visually appealing interface, Tenant Vision aims to simplify the complexities of property management, making it easier for users to stay organized and informed.

## Implemented Features

- **Cross-Platform Compatibility**: Built with Flutter, the app is designed to run seamlessly on both Android and iOS devices.
- **Modern UI/UX**: The application features a clean and modern design, with a focus on user experience and ease of use.
- **Light/Dark Mode**: A theme provider has been implemented to allow users to switch between light and dark modes for optimal viewing comfort.
- **Property Management**: Users can add new properties, view a list of their current properties, and see key details such as occupancy rates.
- **Tenant & Financial Tracking**: The app includes dedicated sections for tracking tenant history and financial records, providing a comprehensive overview of property performance.
- **Scalable Navigation**: Navigation is powered by the `go_router` package, ensuring a robust and scalable routing solution that can accommodate future growth.

## Project Structure

The project is organized into the following directories:

- `lib/`
  - `main.dart`: The main entry point of the application, responsible for initializing the app and setting up the router.
  - `models/`: Contains the data models for the application, including `house.dart`, `room.dart`, and `tenant.dart`.
  - `providers/`: Includes the state management providers, such as `theme_provider.dart` and `property_provider.dart`.
  - `screens/`: Contains the different screens of the application, organized into subdirectories for tabs and other views.
  - `widgets/`: Includes reusable UI components, such as `house_card.dart`.

## Current Plan: Initial Setup and Navigation

I have successfully completed the initial setup of the application, which included the following steps:

1.  **Project Initialization**: Set up a new Flutter project and configured the necessary dependencies, including `provider`, `google_fonts`, `firebase_core`, `firebase_auth`, and `go_router`.
2.  **Data Modeling**: Created the data models for `House`, `Room`, and `Tenant` to represent the core entities of the application.
3.  **UI Scaffolding**: Developed the basic UI structure, including the main screens for properties, tenant history, and financials.
4.  **Theme Implementation**: Implemented a theme provider to support both light and dark modes, enhancing the user experience.
5.  **State Management**: Set up a `PropertyProvider` to manage the application's state and handle data related to properties and tenants.
6.  **Routing with `go_router`**: Replaced the initial `MaterialPageRoute`-based navigation with the `go_router` package to create a more scalable and declarative routing solution.

With the foundation in place, the application is now ready for further development, including the implementation of features such as adding and editing properties, managing tenant information, and displaying financial data.

# Salary & Expense Tracker

A comprehensive Flutter mobile application for tracking personal salary and expenses with intelligent notifications and analytics.

## Features

### 🏦 Salary Management
- **Monthly Salary Input**: Set your monthly salary with recurring options
- **Salary History**: Track salary changes over time
- **Salary Reminders**: Get notified to enter your salary on the 1st of each month

### 💰 Expense Tracking
- **Add Expenses**: Log expenses with amount, category, date, and notes
- **Category Management**: Pre-defined categories with custom colors
- **Receipt Attachment**: Optional photo attachments for expenses
- **Edit & Delete**: Modify or remove existing expenses

### 📊 Live Balance & Analytics
- **Real-time Balance**: See remaining salary in real-time
- **Visual Progress**: Progress bar showing spending vs. salary
- **Category Breakdown**: Pie chart showing expenses by category
- **Monthly History**: Navigate between months to view historical data

### 🔔 Smart Notifications
- **Low Balance Alerts**: Get notified when balance falls below threshold
- **Percentage Warnings**: Alerts when spending reaches certain percentage
- **Salary Reminders**: Monthly reminders to enter salary
- **Customizable Thresholds**: Set your own alert levels

### ⚙️ Settings & Customization
- **Currency Support**: Default EGP with customizable currency
- **Notification Preferences**: Control which alerts you receive
- **Dark Mode**: Automatic theme switching
- **Threshold Configuration**: Set low balance and percentage thresholds

## Tech Stack

- **Framework**: Flutter 3.8+
- **State Management**: flutter_bloc
- **Local Storage**: Hive
- **Charts**: Syncfusion Flutter Charts
- **Notifications**: flutter_local_notifications
- **Date/Time**: intl package
- **File Handling**: path_provider, image_picker
- **PDF Generation**: pdf package
- **Sharing**: share_plus

## Architecture

The app follows Clean Architecture principles with BLoC pattern:

```
lib/
├── core/
│   ├── constants/
│   ├── services/
│   └── theme/
└── features/
    └── salary_tracker/
        ├── data/
        │   ├── models/
        │   └── repositories/
        └── presentation/
            ├── bloc/
            ├── pages/
            └── widgets/
```

## Getting Started

### Prerequisites

- Flutter SDK 3.8.0 or higher
- Dart SDK 3.0.0 or higher
- Android Studio / VS Code
- Android SDK (for Android development)
- Xcode (for iOS development, macOS only)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/salary_expense_tracker.git
   cd salary_expense_tracker
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   flutter pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Building for Production

#### Android APK
```bash
flutter build apk --release
```

#### Android App Bundle
```bash
flutter build appbundle --release
```

#### iOS
```bash
flutter build ios --release
```

## Usage Guide

### First Time Setup

1. **Launch the app** - The app will initialize with default settings
2. **Add your salary** - Tap "Add Salary" to enter your monthly salary
3. **Set preferences** - Go to Settings to configure notifications and thresholds
4. **Start tracking** - Use the + button to add your first expense

### Adding Expenses

1. Tap the floating action button (+)
2. Enter the expense amount
3. Select a category from the dropdown
4. Choose the date (defaults to today)
5. Add an optional note
6. Tap "Save Expense"

### Managing Categories

- Default categories are provided: Food, Rent, Transportation, etc.
- Categories are color-coded for easy identification
- Each category has a unique icon and color

### Viewing Analytics

- **Balance Card**: Shows salary, spent amount, and remaining balance
- **Progress Bar**: Visual indicator of spending progress
- **Category Chart**: Pie chart showing spending distribution
- **Expense List**: Chronological list of all expenses

### Settings Configuration

- **Currency**: Change currency symbol and format
- **Notifications**: Enable/disable different alert types
- **Thresholds**: Set low balance and percentage warning levels
- **Salary Reminders**: Configure reminder day of the month

## Data Storage

The app uses Hive for local data storage, ensuring:
- **Privacy**: All data stays on your device
- **Performance**: Fast local database operations
- **Reliability**: Data persists between app sessions
- **Offline Support**: No internet connection required

## Notifications

The app provides several types of notifications:

1. **Low Balance Alert**: When remaining balance falls below threshold
2. **Percentage Warning**: When spending reaches configured percentage
3. **Salary Reminder**: Monthly reminder to enter salary
4. **Custom Alerts**: Based on daily spending patterns

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

If you encounter any issues or have questions:

1. Check the [Issues](https://github.com/yourusername/salary_expense_tracker/issues) page
2. Create a new issue with detailed description
3. Include device information and steps to reproduce

## Roadmap

### Planned Features
- [ ] Budget planning with category limits
- [ ] Export reports to PDF/Excel
- [ ] Widget for home screen
- [ ] Cloud backup and sync
- [ ] Multiple currency support
- [ ] AI spending insights
- [ ] Receipt OCR scanning
- [ ] Expense sharing with family members

### Version History

#### v1.0.0 (Current)
- Basic expense tracking
- Salary management
- Local notifications
- Category management
- Basic analytics
- Settings configuration

## Acknowledgments

- Flutter team for the amazing framework
- Hive team for the local database solution
- Syncfusion for the chart components
- All contributors and testers

---

**Note**: This app is designed for personal use and does not connect to any external services. All data is stored locally on your device for maximum privacy and security.

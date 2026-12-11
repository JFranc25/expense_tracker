# Chapter 5 Expense Tracker

Open this folder in VS Code. Install the Flutter extension (it also installs Dart).
Choose a device in the bottom status bar (Chrome works without a phone), then press F5.

Or run in VS Code's terminal:

```sh
flutter pub get
flutter run -d chrome
```

## Following the notes

- `lib/main.dart`: global light/dark themes.
- `lib/models/expense.dart`: Expense, Category, categoryIcons, formattedDate, ExpenseBucket.
- `lib/widgets/expenses.dart`: sample data, modal, add/remove, Undo, empty state.
- `lib/widgets/expenses_list/`: ListView.builder, Dismissible, expense cards.
- `lib/widgets/new_expense.dart`: controllers, date picker, dropdown, validation dialog.
- `lib/widgets/chart/`: category chart matching the reference image.

The chapter allows a second sample expense of your choice; this uses Flutter Course.
The separate chart files mentioned as being on Canvas were not included in the supplied folder;
these chart files recreate the screenshot and use the chapter's ExpenseBucket model.
Current Flutter uses CardThemeData instead of CardTheme, and withValues instead of withOpacity.
Obvious incomplete snippets/typos in the lesson are resolved so the final app compiles.
Cancel is a TextButton as pictured in the reference. Theme shades can differ by Flutter version.
Expenses are held in memory and reset when the app restarts, as in the notes.

## Responsive layout

The form scrolls above the keyboard and stacks controls on narrow screens. At 600 logical pixels, amount/date controls share a row and the main screen places chart/list side by side. SafeArea avoids system insets, while Wrap keeps action buttons and card details from overflowing.

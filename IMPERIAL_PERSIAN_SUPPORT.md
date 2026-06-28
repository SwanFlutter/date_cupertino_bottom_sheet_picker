# Imperial Persian (Shahanshahi) Calendar Support

This document describes the new Imperial Persian (Shahanshahi) calendar support added to the `date_cupertino_bottom_sheet_picker` package.

## Overview

The Imperial Persian calendar (گاه‌شماری شاهنشاهی) was officially adopted on March 14, 1976 (24 Esfand 1354 Shamsi). It uses the same solar calendar structure as the Shamsi calendar but with a different epoch:

- Year 1 Imperial = 559 BCE (Coronation of Cyrus the Great)
- Conversion Formula: Imperial Year = Shamsi Year + 1180
- Year 2500 Imperial = 1942 CE (Beginning of Mohammad Reza Pahlavi's reign)

## Installation

Add the `imperial_persian_date` package to your `pubspec.yaml`:

```yaml
dependencies:
  date_cupertino_bottom_sheet_picker: ^0.1.1
  imperial_persian_date: ^0.0.2
```

Then run:
```bash
flutter pub get
```

## Usage

### Imperial Persian Date Picker

```dart
DateCupertinoBottomSheetPicker.datePickerImperialPersian(
  selectedDate: ImperialPersianDate.now(),
  firstDate: ImperialPersianDate(2500, 1, 1),
  lastDate: ImperialPersianDate(2600, 1, 1),
  onChanged: (imperialDate, formatted, formattedWithDay) {
    debugPrint('Selected date: $formatted');
    debugPrint('With day name: $formattedWithDay');
  },
);
```

### Imperial Persian Date & Time Picker

```dart
DateCupertinoBottomSheetPicker.dateTimePickerImperialPersian(
  selectedDate: ImperialPersianDate.now(),
  firstDate: ImperialPersianDate(2500, 1, 1),
  lastDate: ImperialPersianDate(2600, 1, 1),
  onDateAndTimeChanged: (
    imperialDate,
    formattedDate,
    formattedWithDay,
    timeOfDay,
    timeOfDayString,
    timeOfDayPersianString,
  ) {
    debugPrint('Date: $formattedDate');
    debugPrint('Time: $timeOfDayPersianString');
  },
);
```

## Features

### Date Formatting

The package supports extensive formatting options for Imperial Persian dates:

```dart
final date = ImperialPersianDate(2584, 12, 5);

// Standard formats
print(date.format('YYYY/MM/DD')); // 2584/12/05
print(date.format('YYYY-MM-DD')); // 2584-12-05

// Full Persian format
print(date.format('WWWW DD MMMM YYYY')); // سه‌شنبه 05 اسفند 2584

// English format
print(date.format('WWWE DD MMME YYYY')); // Tuesday 05 Esfand 2584
```

### Date Arithmetic

```dart
final date = ImperialPersianDate(2584, 12, 5);

// Add/subtract years
final nextYear = date.addYears(1); // 2585/12/5
final lastYear = date.addYears(-1); // 2583/12/5

// Add/subtract months
final nextMonth = date.addMonths(1); // 2585/1/5
final lastMonth = date.addMonths(-1); // 2584/11/5

// Add/subtract days
final tomorrow = date.addDays(1); // 2584/12/6
final yesterday = date.addDays(-1); // 2584/12/4
```

### Date Conversion

```dart
// Convert from Gregorian
final gregorianDate = DateTime(2026, 2, 24);
final imperialDate = ImperialPersianDate.fromGregorian(gregorianDate);
print(imperialDate); // 2584/12/5

// Convert back to Gregorian
final backToGregorian = imperialDate.toGregorian();
print(backToGregorian); // 2026-02-24 00:00:00.000

// Convert from Shamsi (Solar Hijri)
final fromShamsi = ImperialPersianDate.fromShamsi(1404, 12, 5);
print(fromShamsi.year); // 2584 (1404 + 1180)

// Convert to Shamsi
final shamsiDate = imperialDate.toShamsi();
print(shamsiDate); // [1404, 12, 5]
```

## API Reference

### Constructors

- `ImperialPersianDate(int year, int month, int day, {int hour, int minute, int second, int millisecond})` - Creates a date
- `ImperialPersianDate.now()` - Current date and time
- `ImperialPersianDate.fromGregorian(DateTime dateTime)` - From Gregorian calendar
- `ImperialPersianDate.fromShamsi(int year, int month, int day, {...})` - From Shamsi calendar
- `ImperialPersianDate.fromJulianDayNumber(int jdn, {...})` - From Julian Day Number

### Properties

- `year`, `month`, `day` - Date components
- `hour`, `minute`, `second`, `millisecond` - Time components
- `weekDay` - Day of week (0-6)
- `weekDayName`, `weekDayNameEn` - Weekday names
- `monthName`, `monthNameEn` - Month names
- `monthLength` - Days in current month

### Methods

- `toGregorian()` - Convert to DateTime
- `toShamsi()` - Convert to Shamsi date
- `toJulianDayNumber()` - Convert to JDN
- `format(String pattern)` - Format date
- `addYears(int years)` - Add years
- `addMonths(int months)` - Add months
- `addDays(int days)` - Add days
- `difference(ImperialPersianDate other)` - Days difference
- `isBefore(ImperialPersianDate other)` - Before comparison
- `isAfter(ImperialPersianDate other)` - After comparison
- `isAtSameMomentAs(ImperialPersianDate other)` - Equality check
- `isLeapYear()` - Leap year check
- `copyWith({...})` - Create modified copy
- `compareTo(ImperialPersianDate other)` - Comparable implementation

## Web Compatibility

The package now includes improved web compatibility through the `WebOneStepMouseWheel` widget, which ensures that the pickers work correctly on web platforms.

## Month Names (Persian)

1. فروردین (Farvardin)
2. اردیبهشت (Ordibehesht)
3. خرداد (Khordad)
4. تیر (Tir)
5. مرداد (Mordad)
6. شهریور (Shahrivar)
7. مهر (Mehr)
8. آبان (Aban)
9. آذر (Azar)
10. دی (Dey)
11. بهمن (Bahman)
12. اسفند (Esfand)

## Weekday Names (Persian)

1. شنبه (Saturday)
2. یکشنبه (Sunday)
3. دوشنبه (Monday)
4. سه‌شنبه (Tuesday)
5. چهارشنبه (Wednesday)
6. پنج‌شنبه (Thursday)
7. جمعه (Friday)

## Example

Check out the example directory for a complete Flutter application demonstrating all features of the Imperial Persian calendar support.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License.

import 'package:date_cupertino_bottom_sheet_picker/src/date_picker_logger.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/date_time_picker_persian.dart';
import 'package:imperial_persian_date/imperial_persian_date.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shamsi_date/shamsi_date.dart';

extension DefaultExtension on Object {
  /// Convert a number to Persian digits
  String convertToPersianDigitsForNew(String number) {
    final persianDigits = [
      '\u06f0',
      '\u06f1',
      '\u06f2',
      '\u06f3',
      '\u06f4',
      '\u06f5',
      '\u06f6',
      '\u06f7',
      '\u06f8',
      '\u06f9',
    ];
    return number.replaceAllMapped(RegExp(r'\d'), (match) {
      return persianDigits[int.parse(match.group(0)!)];
    });
  }

  String convertTimeToPersianForNew(TimeOfDay time) {
    final hour = time.hour == 0
        ? 12
        : (time.hour > 12 ? time.hour - 12 : time.hour);
    final period = time.hour < 12
        ? '\u0635\u0628\u062d'
        : '\u0628\u0639\u062f \u0627\u0632 \u0638\u0647\u0631';
    final persianHour = convertToPersianDigitsForNew(
      hour.toString().padLeft(2, '0'),
    );
    final persianMinute = convertToPersianDigitsForNew(
      time.minute.toString().padLeft(2, '0'),
    );
    return '$persianHour:$persianMinute $period';
  }

  String convertToPersianDigits(int number) {
    final persianDigits = [
      '\u06f0',
      '\u06f1',
      '\u06f2',
      '\u06f3',
      '\u06f4',
      '\u06f5',
      '\u06f6',
      '\u06f7',
      '\u06f8',
      '\u06f9',
    ];
    return number.toString().replaceAllMapped(RegExp(r'\d'), (match) {
      return persianDigits[int.parse(match.group(0)!)];
    });
  }

  String convertToEnglishDigits(int number) {
    final englishDigits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    return number.toString().replaceAllMapped(RegExp(r'\d'), (match) {
      return englishDigits[int.parse(match.group(0)!)];
    });
  }

  String convertTimeToStringEnglish(TimeOfDay time) {
    final hour = time.hour == 0
        ? 12
        : (time.hour > 12 ? time.hour - 12 : time.hour);
    final period = time.hour < 12 ? 'AM' : 'PM';
    final englishHour = hour.toString().padLeft(2, '0');
    final englishMinute = time.minute.toString().padLeft(2, '0');
    return '$englishHour:$englishMinute $period';
  }

  String viewFormatDateTimeFor(DateTime dateTime, TimeOfDay time) {
    final formattedTime = convertTimeToStringEnglish(time);
    final formattedDate = dateTime.formatFullDate();
    return '$formattedDate  -  $formattedTime';
  }

  /// Convert a TimeOfDay to Persian formatted time
  String convertTimeToPersian(TimeOfDay time) {
    final persianHour = convertToPersianDigits(time.hour);
    final persianMinute = convertToPersianDigits(time.minute);
    return '$persianHour:${persianMinute.padLeft(2, '0')}';
  }

  TimeOfDay stringToTimeOfDay(String timeString) {
    timeString = timeString.trim().toLowerCase();
    DatePickerLogger.log('Converting time string: "$timeString"');

    List<String> parts = timeString.split(' ');
    String timePart = parts[0];
    String? period = parts.length > 1 ? parts[1].toLowerCase() : null;

    List<String> timeComponents = timePart.split(':');
    int hour = int.parse(timeComponents[0]);
    int minute = int.parse(timeComponents[1]);

    DatePickerLogger.log(
      'Parsed time components: hour=$hour, minute=$minute, period=$period',
    );

    if (period != null) {
      if (period == 'pm' ||
          period == '\u0628\u0639\u062f' ||
          period == '\u0628\u0639\u062f \u0627\u0632 \u0638\u0647\u0631') {
        if (hour < 12) {
          hour += 12;
        }
      } else if (period == 'am' || period == '\u0635\u0628\u062d') {
        if (hour == 12) {
          hour = 0;
        }
      }
    }

    DatePickerLogger.log(
      'Converted to 24-hour format: hour=$hour, minute=$minute',
    );
    return TimeOfDay(hour: hour, minute: minute);
  }

  String formatDateTimeForIran(Jalali jalaliDate, TimeOfDay time) {
    final formattedTime = convertTimeToPersian(time);
    final formattedDate = jalaliDate.formatFullDate();
    return '$formattedDate -  $formattedTime';
  }

  String formatDateTimeForIranNew(Jalali jalaliDate, TimeOfDay time) {
    final formattedTime = convertTimeToPersianForNew(time);
    final formattedDate = jalaliDate.formatFullDate();
    return '$formattedDate -  $formattedTime';
  }

  String formatDateTimeForImperialIranNew(
    ImperialPersianDate date,
    TimeOfDay time,
  ) {
    final formattedTime = convertTimeToPersianForNew(time);
    final formattedDate = date.formatImperialFullDate();
    return '$formattedDate -  $formattedTime';
  }

  /// Convert Imperial Persian Date to Persian digits
  String formatImperialDate(ImperialPersianDate date) {
    return '${convertToPersianDigits(date.year)} / ${convertToPersianDigits(date.month)} / ${convertToPersianDigits(date.day)}';
  }
}

extension ImperialPersianDateExtensions on ImperialPersianDate {
  String formatImperialFullDate() {
    final f = NumberFormat('##', 'fa');
    return '${f.format(year)} / ${f.format(month)} / ${f.format(day)}';
  }

  String formatImperialFullDateWithDay() {
    final persianDayNames = [
      '\u0634\u0646\u0628\u0647',
      '\u06cc\u06a9\u200c\u0634\u0646\u0628\u0647',
      '\u062f\u0648\u0634\u0646\u0628\u0647',
      '\u0633\u0647\u200c\u0634\u0646\u0628\u0647',
      '\u0686\u0647\u0627\u0631\u0634\u0646\u0628\u0647',
      '\u067e\u0646\u062c\u200c\u0634\u0646\u0628\u0647',
      '\u062c\u0645\u0639\u0647',
    ];
    final persianMonthNames = [
      '\u0641\u0631\u0648\u0631\u062f\u06cc\u0646',
      '\u0627\u0631\u062f\u06cc\u0628\u0647\u0634\u062a',
      '\u062e\u0631\u062f\u0627\u062f',
      '\u062a\u06cc\u0631',
      '\u0645\u0631\u062f\u0627\u062f',
      '\u0634\u0647\u0631\u06cc\u0648\u0631',
      '\u0645\u0647\u0631',
      '\u0622\u0628\u0627\u0646',
      '\u0622\u0630\u0631',
      '\u062f\u06cc',
      '\u0628\u0647\u0645\u0646',
      '\u0627\u0633\u0641\u0646\u062f',
    ];
    final f = NumberFormat('00', 'fa');
    return '${persianDayNames[weekDay]} ${f.format(day)} ${persianMonthNames[month - 1]} ${f.format(year % 100)}';
  }
}

extension DateTimeExtension on DateTime {
  String formatFullDateWithDay() {
    final englishDayNames = [
      'Saturday',
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
    ];
    final englishMonthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final dayOfWeek = weekday % 7;
    final f = NumberFormat("00", "en");
    return '${englishDayNames[dayOfWeek]} ${f.format(day)} ${englishMonthNames[month - 1]} ${f.format(year % 100)}';
  }

  String formatFullDate() {
    final f = NumberFormat("00", "en");
    return '${f.format(year)} / ${f.format(month)} / ${f.format(day)}';
  }
}

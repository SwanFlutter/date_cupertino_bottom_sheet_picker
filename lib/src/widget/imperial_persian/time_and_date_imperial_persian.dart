// ignore_for_file: must_be_immutable, duplicate_import

import 'package:date_cupertino_bottom_sheet_picker/src/extensions/default.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/imperial_persian/imperial_persian_calendar_view.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/persian/persian_calendar_and_time_view.dart';
import 'package:fade_animation_delayed/fade_animation_delayed.dart';
import 'package:imperial_persian_date/imperial_persian_date.dart';
import 'package:material_ui/material_ui.dart';

/// [TimeAndDateImperialPersian] is the second page of the imperial date+time
/// bottom sheet: a live date+time header, a 12-hour time picker and the
/// imperial date wheels. Mirrors the Jalali [TimeAndDatePersian].
class TimeAndDateImperialPersian extends StatefulWidget {
  /// The current date.
  late ImperialPersianDate currentDate;

  /// The selected time.
  late TimeOfDay selectedTime;

  /// The selected date.
  final ImperialPersianDate selectedDate;

  /// The first date that can be selected.
  final ImperialPersianDate firstDate;

  /// The last date that can be selected.
  final ImperialPersianDate lastDate;

  /// The minimum age that can be selected.
  final num minAge;

  /// The color of the divider.
  final Color dividerColor;

  /// A callback function that is called when the time is changed.
  final Function(TimeOfDay) onTimeChanged;

  /// A callback function that is called when the date is changed.
  final Function(ImperialPersianDate)? onDateChanged;

  /// The date and time combined.
  final String timeAndDate;

  TimeAndDateImperialPersian({
    super.key,
    required this.currentDate,
    required this.selectedTime,
    required this.selectedDate,
    required this.firstDate,
    required this.lastDate,
    required this.minAge,
    required this.dividerColor,
    required this.onTimeChanged,
    this.onDateChanged,
    required this.timeAndDate,
  });

  @override
  State<TimeAndDateImperialPersian> createState() =>
      _TimeAndDateImperialPersianState();
}

class _TimeAndDateImperialPersianState
    extends State<TimeAndDateImperialPersian> {
  late String displayTimeAndDate;
  late ImperialPersianDate _currentDate;
  late TimeOfDay _selectedTime;
  static bool animationHasRunOnce = false;

  @override
  void initState() {
    super.initState();
    _currentDate = widget.currentDate;
    _selectedTime = widget.selectedTime;
    displayTimeAndDate = formatDateTimeForImperialIranNew(
      _currentDate,
      _selectedTime,
    );
  }

  @override
  void didUpdateWidget(TimeAndDateImperialPersian oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentDate != oldWidget.currentDate ||
        widget.selectedTime != oldWidget.selectedTime) {
      _currentDate = widget.currentDate;
      _selectedTime = widget.selectedTime;
      displayTimeAndDate = formatDateTimeForImperialIranNew(
        _currentDate,
        _selectedTime,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    Widget dateTimeWidget;
    if (!animationHasRunOnce) {
      dateTimeWidget = FadeAnimationDelayed(
        delay: const Duration(milliseconds: 700),
        slideDirection: SlideDirection.rightToLeft,
        child: buildDateTimeText(theme),
      );
    } else {
      dateTimeWidget = buildDateTimeText(theme);
    }

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          dateTimeWidget,
          SizedBox(height: 10),
          Divider(
            thickness: 1,
            color: theme.colorScheme.primary,
            indent: 0,
            endIndent: 0,
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 120,
            child: PersianTimePicker(
              dividerColor: theme.colorScheme.primary,
              onTimeChanged: (String timeString) {
                TimeOfDay time = stringToTimeOfDay(timeString);
                widget.onTimeChanged(time);
                if (mounted) {
                  setState(() {
                    _selectedTime = time;
                    displayTimeAndDate = formatDateTimeForImperialIranNew(
                      _currentDate,
                      time,
                    );
                  });
                }
              },
              initialTime:
                  "${_selectedTime.hour}:${_selectedTime.minute.toString().padLeft(2, '0')} ${_selectedTime.period == DayPeriod.am ? 'صبح' : 'بعد از ظهر'}",
            ),
          ),
          SizedBox(height: 10),
          Divider(
            thickness: 1,
            color: theme.colorScheme.primary,
            indent: 0,
            endIndent: 0,
          ),
          SizedBox(height: 10),
          ImperialPersianDatePicker(
            selectedDate: _currentDate,
            firstDate: widget.firstDate,
            lastDate: widget.lastDate,
            minAge: widget.minAge,
            dividerColor: widget.dividerColor,
            onDateChanged: (ImperialPersianDate date) {
              if (mounted) {
                setState(() {
                  _currentDate = date;
                  widget.currentDate = date;
                  displayTimeAndDate = formatDateTimeForImperialIranNew(
                    date,
                    _selectedTime,
                  );
                });
                // Notify parent widget about the date change
                widget.onDateChanged?.call(date);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget buildDateTimeText(ThemeData theme) {
    return Text(
      displayTimeAndDate,
      style: TextStyle(
        fontSize: theme.textTheme.headlineSmall!.fontSize,
        fontWeight: FontWeight.w600,
        color: theme.colorScheme.primary,
      ),
      textAlign: TextAlign.center,
    );
  }
}

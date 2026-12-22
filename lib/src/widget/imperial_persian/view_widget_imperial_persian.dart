// ignore_for_file: must_be_immutable

import 'package:date_cupertino_bottom_sheet_picker/src/date_time_picker_imperial_persian.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/extensions/default.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/imperial_persian/imperial_persian_calendar_view.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/imperial_persian/time_and_date_imperial_persian.dart';
import 'package:fade_animation_delayed/fade_animation_delayed.dart';
import 'package:imperial_persian_date/imperial_persian_date.dart';
import 'package:material_ui/material_ui.dart';

/// The two-page animated bottom-sheet content for the imperial date+time
/// picker. Mirrors the Jalali `ViewWidgetPersian`.
class ViewWidgetImperialPersian extends StatefulWidget {
  ImperialPersianDate currentDate;
  TimeOfDay selectedTime;
  String timeAndDate;
  DateTimePickerImperialPersian widget;

  ViewWidgetImperialPersian({
    super.key,
    required this.widget,
    required this.currentDate,
    required this.selectedTime,
    required this.timeAndDate,
  });

  @override
  State<ViewWidgetImperialPersian> createState() =>
      _ViewWidgetImperialPersianState();
}

class _ViewWidgetImperialPersianState extends State<ViewWidgetImperialPersian> {
  late PageController _pageController;
  late String displayTimeAndDate;
  late ImperialPersianDate _currentDate;
  late TimeOfDay _selectedTime;
  double _progress = 0;

  @override
  void initState() {
    super.initState();
    _currentDate = widget.currentDate;
    _selectedTime = widget.selectedTime;
    displayTimeAndDate = formatDateTimeForImperialIranNew(
      _currentDate,
      _selectedTime,
    );
    _pageController = PageController()
      ..addListener(() {
        final p = _pageController.hasClients ? (_pageController.page ?? 0) : 0;
        if (p != _progress) {
          setState(() => _progress = p.toDouble());
        }
      });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData themeData = Theme.of(context);
    var widgets = widget.widget;
    Size size = MediaQuery.of(context).size;

    double buttonHeight;
    double minWidth;
    if (size.width <= 346) {
      buttonHeight = 35.0;
      minWidth = 100.0;
    } else if (size.width <= 460) {
      buttonHeight = 45.0;
      minWidth = 150.0;
    } else if (size.width >= 585) {
      buttonHeight = 60.0;
      minWidth = 270.0;
    } else {
      buttonHeight = size.width * 0.1;
      minWidth = size.width * 0.45;
    }

    return SizedBox(
      height: 400 + _progress * 160,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            children: [
              const SizedBox(height: 16),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    ImperialPersianDatePicker(
                      selectedDate: _currentDate,
                      firstDate:
                          widgets.firstDate ?? ImperialPersianDate(2500, 1, 1),
                      lastDate:
                          widgets.lastDate ?? ImperialPersianDate(2600, 1, 1),
                      minAge: widgets.minAge,
                      dividerColor: widgets.dividerColor,
                      onDateChanged: (ImperialPersianDate date) {
                        _currentDate = date;
                        widget.currentDate = date;
                        displayTimeAndDate = formatDateTimeForImperialIranNew(
                          date,
                          _selectedTime,
                        );
                      },
                    ),
                    TimeAndDateImperialPersian(
                      timeAndDate: displayTimeAndDate,
                      selectedTime: _selectedTime,
                      currentDate: _currentDate,
                      dividerColor: widgets.dividerColor,
                      selectedDate: _currentDate,
                      firstDate:
                          widgets.firstDate ?? ImperialPersianDate(2500, 1, 1),
                      lastDate:
                          widgets.lastDate ?? ImperialPersianDate(2600, 1, 1),
                      minAge: widgets.minAge,
                      onTimeChanged: (TimeOfDay newTime) {
                        _selectedTime = newTime;
                        widget.selectedTime = newTime;
                        displayTimeAndDate = formatDateTimeForImperialIranNew(
                          _currentDate,
                          newTime,
                        );
                      },
                      onDateChanged: (ImperialPersianDate newDate) {
                        _currentDate = newDate;
                        widget.currentDate = newDate;
                        displayTimeAndDate = formatDateTimeForImperialIranNew(
                          newDate,
                          _selectedTime,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (_progress == 0)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: GestureDetector(
                onTap: () {
                  _pageController.animateToPage(
                    1,
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.ease,
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 24,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: widgets.timeColorBottom ?? themeData.primaryColor,
                  ),
                  child: Center(
                    child: Text(
                      widgets.timeText ?? 'دریافت زمان',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (_progress == 1)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: FadeAnimationDelayed(
                  delay: const Duration(milliseconds: 0),
                  slideDirection: SlideDirection.rightToLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      MaterialButton(
                        minWidth:
                            widgets.cancelButtonConfig?.minWidth ?? minWidth,
                        height:
                            widgets.cancelButtonConfig?.height ?? buttonHeight,
                        color: widgets.cancelButtonConfig?.color ?? Colors.red,
                        shape:
                            widgets.cancelButtonConfig?.shape ??
                            const StadiumBorder(),
                        onPressed: () {
                          _pageController.animateToPage(
                            0,
                            duration: const Duration(milliseconds: 700),
                            curve: Curves.ease,
                          );
                        },
                        child: Text(
                          widgets.cancelButtonConfig?.text ?? 'بازگشت',
                          style:
                              widgets.cancelButtonConfig?.style ??
                              const TextStyle(color: Colors.white),
                        ),
                      ),
                      MaterialButton(
                        minWidth:
                            widgets.confirmButtonConfig?.minWidth ?? minWidth,
                        height:
                            widgets.confirmButtonConfig?.height ?? buttonHeight,
                        color:
                            widgets.confirmButtonConfig?.color ?? Colors.blue,
                        shape:
                            widgets.confirmButtonConfig?.shape ??
                            const StadiumBorder(),
                        onPressed: () {
                          Navigator.of(
                            context,
                          ).pop({'date': _currentDate, 'time': _selectedTime});
                        },
                        child: Text(
                          widgets.confirmButtonConfig?.text ?? 'انتخاب',
                          style:
                              widgets.confirmButtonConfig?.style ??
                              const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

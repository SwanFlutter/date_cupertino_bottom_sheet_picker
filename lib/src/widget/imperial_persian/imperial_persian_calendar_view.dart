import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/extensions/default.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/global/web_one_step_mouse_wheel.dart';
import 'package:imperial_persian_date/imperial_persian_date.dart';

/// Imperial Persian (Shahanshahi) date picker with year/month/day wheels.
///
/// Mirrors the Jalali `PersianDatePicker` so the imperial date+time flow shares
/// the exact same look and behaviour.
class ImperialPersianDatePicker extends StatefulWidget {
  final ImperialPersianDate selectedDate;
  final ImperialPersianDate firstDate;
  final ImperialPersianDate lastDate;
  final Function(ImperialPersianDate) onDateChanged;
  final num minAge;
  final Color dividerColor;

  const ImperialPersianDatePicker({
    super.key,
    required this.selectedDate,
    required this.firstDate,
    required this.lastDate,
    required this.onDateChanged,
    required this.minAge,
    required this.dividerColor,
  });

  @override
  State<ImperialPersianDatePicker> createState() =>
      _ImperialPersianDatePickerState();
}

class _ImperialPersianDatePickerState extends State<ImperialPersianDatePicker> {
  late ImperialPersianDate currentDate;
  late FixedExtentScrollController yearController;
  late FixedExtentScrollController monthController;
  late FixedExtentScrollController dayController;

  @override
  void initState() {
    super.initState();
    currentDate = widget.selectedDate;

    yearController = FixedExtentScrollController(
      initialItem: getSelectedYearIndex(currentDate),
    );
    monthController = FixedExtentScrollController(
      initialItem: getSelectedMonthIndex(currentDate),
    );
    dayController = FixedExtentScrollController(
      initialItem: getSelectedDayIndex(currentDate),
    );
  }

  @override
  void didUpdateWidget(ImperialPersianDatePicker oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Only resync the wheels when the incoming date differs from what this
    // picker already shows internally. Comparing against [currentDate] (not
    // oldWidget.selectedDate) is important: when the parent feeds our own
    // just-emitted value back as [selectedDate], the two already match, so we
    // skip the jump. Without this guard, jumpToItem runs mid-scroll on every
    // onSelectedItemChanged tick and fights the user's gesture, making the
    // wheels appear frozen on the initial date.
    if (widget.selectedDate != currentDate) {
      currentDate = widget.selectedDate;
      yearController.jumpToItem(getSelectedYearIndex(currentDate));
      monthController.jumpToItem(getSelectedMonthIndex(currentDate));
      dayController.jumpToItem(getSelectedDayIndex(currentDate));
    }
  }

  @override
  void dispose() {
    yearController.dispose();
    monthController.dispose();
    dayController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final yearItemCount = getYears().length;
    final monthItemCount = getMonths().length;
    final dayItemCount = getDays().length;

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      height: 200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: WebOneStepMouseWheel(
              controller: yearController,
              itemCount: yearItemCount,
              child: CupertinoPicker.builder(
                scrollController: yearController,
                itemExtent: 60,
                onSelectedItemChanged: (value) {
                  final y = getYears()[value];
                  final m = currentDate.month;

                  int dayCount = getDaysInMonth(y, m).length;
                  if (dayCount <= getSelectedDayIndex(currentDate)) {
                    final days = getDaysInMonth(y, m);
                    currentDate = ImperialPersianDate(
                      y,
                      m,
                      days[days.length - 1],
                    );
                  } else {
                    currentDate = ImperialPersianDate(y, m, currentDate.day);
                  }

                  widget.onDateChanged(currentDate);
                  setState(() {});
                },
                childCount: yearItemCount,
                itemBuilder: (context, index) {
                  return Center(
                    child: Text(
                      convertToPersianDigits(getYears()[index]),
                      style: const TextStyle(fontSize: 18),
                    ),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: WebOneStepMouseWheel(
              controller: monthController,
              itemCount: monthItemCount,
              child: CupertinoPicker.builder(
                scrollController: monthController,
                itemExtent: 60,
                onSelectedItemChanged: (value) {
                  final m = getMonths()[value];
                  final y = currentDate.year;

                  int dayCount = getDaysInMonth(y, m).length;
                  if (dayCount <= getSelectedDayIndex(currentDate)) {
                    final days = getDaysInMonth(y, m);
                    currentDate = ImperialPersianDate(
                      y,
                      m,
                      days[days.length - 1],
                    );
                  } else {
                    currentDate = ImperialPersianDate(y, m, currentDate.day);
                  }

                  widget.onDateChanged(currentDate);
                  setState(() {});
                },
                childCount: monthItemCount,
                itemBuilder: (context, index) {
                  return Center(
                    child: Text(
                      convertToPersianDigits(getMonths()[index]),
                      style: const TextStyle(fontSize: 18),
                    ),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: WebOneStepMouseWheel(
              controller: dayController,
              itemCount: dayItemCount,
              child: CupertinoPicker.builder(
                scrollController: dayController,
                itemExtent: 60,
                onSelectedItemChanged: (value) {
                  final d = getDays()[value];
                  final y = currentDate.year;
                  final m = currentDate.month;

                  currentDate = ImperialPersianDate(y, m, d);

                  widget.onDateChanged(currentDate);
                  setState(() {});
                },
                childCount: dayItemCount,
                itemBuilder: (context, index) {
                  return Center(
                    child: Text(
                      convertToPersianDigits(getDays()[index]),
                      style: const TextStyle(fontSize: 18),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<int> getYears() {
    return List<int>.generate(
      widget.lastDate.year - widget.firstDate.year + 1,
      (index) => widget.firstDate.year + index,
    );
  }

  int getSelectedYearIndex(ImperialPersianDate date) {
    return getYears().indexOf(date.year);
  }

  List<int> getMonths() {
    return List<int>.generate(12, (index) => index + 1);
  }

  int getSelectedMonthIndex(ImperialPersianDate date) {
    return getMonths().indexOf(date.month);
  }

  List<int> getDays() {
    return List<int>.generate(
      ImperialPersianDate(currentDate.year, currentDate.month, 1).monthLength,
      (index) => index + 1,
    );
  }

  int getSelectedDayIndex(ImperialPersianDate date) {
    return getDays().indexOf(date.day);
  }

  List<int> getDaysInMonth(int year, int month) {
    return List<int>.generate(
      ImperialPersianDate(year, month, 1).monthLength,
      (index) => index + 1,
    );
  }
}

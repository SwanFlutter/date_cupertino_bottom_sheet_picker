import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/extensions/default.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/global/cancel_buttom.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/global/confirm_button.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/global/text_feild_config.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/imperial_persian/view_widget_imperial_persian.dart';
import 'package:imperial_persian_date/imperial_persian_date.dart';
import 'package:material_ui/material_ui.dart';

import 'widget/global/web_one_step_mouse_wheel.dart';

/// A callback function that is called when the Imperial Persian date and time changes.
typedef OnImperialDateTimeChange = void Function(
  ImperialPersianDate dateTime,
  String formattedDate,
  String formattedDateWithDay,
  TimeOfDay timeOfDay,
  String timeOfDayString,
  String timeOfDayPersianString,
);

/// A widget that displays an Imperial Persian date and time picker.
class DateTimePickerImperialPersian extends StatefulWidget {
  /// The background color of the bottom sheet.
  final Color? backgroundColorBottomSheet;

  /// The configuration for the confirm button.
  final ConfirmButtonConfig? confirmButtonConfig;

  /// The configuration for the cancel button.
  final CancelButtonConfig? cancelButtonConfig;

  /// The color of the divider.
  final Color dividerColor;

  /// The elevation of the bottom sheet.
  final double? elevation;

  /// The first date that can be selected.
  final ImperialPersianDate? firstDate;

  /// The last date that can be selected.
  final ImperialPersianDate? lastDate;

  /// The minimum age that can be selected.
  final num minAge;

  /// A callback function that is called when the date and time changes.
  final OnImperialDateTimeChange? onDateAndTimeChanged;

  /// The horizontal padding of the bottom sheet.
  final double paddingHorizontal;

  /// The vertical padding of the bottom sheet.
  final double paddingVertical;

  /// The currently selected date.
  final ImperialPersianDate? selectedDate;

  /// The shape of the bottom sheet.
  final ShapeBorder? shapeBottomSheet;

  /// The minimum width of the bottom sheet.
  final double minWidth;

  /// The border for the text field.
  final InputBorder? border;

  /// The text displayed for the time picker.
  final String? timeText;

  /// The style of the time picker text.
  final TextStyle? timeTextStyle;

  /// The decoration for the text field.
  final TextFieldDecoration? textFieldDecoration;

  /// The color of the "get time" button on the first page of the bottom sheet.
  final Color? timeColorBottom;

  /// Creates a [DateTimePickerImperialPersian] widget.
  const DateTimePickerImperialPersian({
    super.key,
    this.backgroundColorBottomSheet,
    this.confirmButtonConfig,
    this.cancelButtonConfig,
    this.dividerColor = Colors.black,
    this.elevation = 20,
    this.firstDate,
    this.lastDate,
    this.minAge = 0,
    this.onDateAndTimeChanged,
    this.paddingHorizontal = 0,
    this.paddingVertical = 0,
    this.selectedDate,
    this.shapeBottomSheet,
    this.minWidth = 0.9,
    this.border = const OutlineInputBorder(),
    this.timeText = '\u0633\u0627\u0639\u062a \u0686\u0647 \u0633\u0646\u062c\u06cc\u062f\u0647\u06cc\u064f',
    this.timeTextStyle,
    this.textFieldDecoration,
    this.timeColorBottom,
  });

  @override
  State<DateTimePickerImperialPersian> createState() =>
      _DateTimePickerImperialPersianState();
}

class _DateTimePickerImperialPersianState
    extends State<DateTimePickerImperialPersian>
    with TickerProviderStateMixin {
  TextEditingController controller = TextEditingController();
  late ImperialPersianDate currentDate;
  late TimeOfDay currentTime;

  @override
  void initState() {
    super.initState();
    currentDate = widget.selectedDate ?? ImperialPersianDate.now();
    currentTime = TimeOfDay.now();
    controller.text = formatDateTimeForImperialIranNew(
      currentDate,
      currentTime,
    );
  }

  @override
  void didUpdateWidget(DateTimePickerImperialPersian oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Compare only the calendar date (year/month/day), NOT the time component.
    // ImperialPersianDate's == also compares the time-of-day, so a caller
    // passing `selectedDate: ImperialPersianDate.now()` produces a *different*
    // value on every rebuild (seconds advance). Without this, any parent
    // setState — including the one triggered by our own onDateAndTimeChanged
    // callback — would treat that as a date change and overwrite the user's
    // picked date back to today.
    final oldDate = oldWidget.selectedDate;
    final newDate = widget.selectedDate;
    final dateChanged =
        oldDate == null ||
        newDate == null ||
        newDate.year != oldDate.year ||
        newDate.month != oldDate.month ||
        newDate.day != oldDate.day;
    if (newDate != null && dateChanged) {
      setState(() {
        currentDate = newDate;
        controller.text = formatDateTimeForImperialIranNew(
          currentDate,
          currentTime,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget textField = TextField(
      readOnly: true,
      textAlignVertical: TextAlignVertical.center,
      textDirection: widget.textFieldDecoration?.textDirection,
      textAlign: widget.textFieldDecoration?.textAlign ?? TextAlign.start,
      controller: controller,
      style:
          widget.textFieldDecoration?.style ?? TextStyle(color: Colors.black),
      cursorColor: widget.textFieldDecoration?.cursorColor,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(
          vertical: widget.textFieldDecoration?.height ?? 15.0,
          horizontal: 10,
        ),
        isDense: widget.textFieldDecoration?.isDense ?? true,
        border:
            widget.textFieldDecoration?.border ??
            (widget.textFieldDecoration?.widthBorder == 0.0
                ? InputBorder.none
                : OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      widget.textFieldDecoration?.borderRadius ?? 12.0,
                    ),
                    borderSide: BorderSide(
                      color:
                          widget.textFieldDecoration?.borderColor ??
                          Colors.black,
                      width: widget.textFieldDecoration?.widthBorder ?? 1.0,
                    ),
                  )),
        focusedBorder: widget.textFieldDecoration?.widthFocusedBorder == 0.0
            ? InputBorder.none
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  widget.textFieldDecoration?.borderRadius ?? 12.0,
                ),
                borderSide: BorderSide(
                  color:
                      widget.textFieldDecoration?.focusedBorderColor ??
                      Colors.black,
                  width: widget.textFieldDecoration?.widthFocusedBorder ?? 1.0,
                ),
              ),
        enabledBorder: widget.textFieldDecoration?.widthEnabledBorder == 0.0
            ? InputBorder.none
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  widget.textFieldDecoration?.borderRadius ?? 12.0,
                ),
                borderSide: BorderSide(
                  color:
                      widget.textFieldDecoration?.enabledBorderColor ??
                      Colors.black,
                  width: widget.textFieldDecoration?.widthEnabledBorder ?? 1.0,
                ),
              ),
        fillColor: widget.textFieldDecoration?.fillColor ?? Colors.white,
        filled: widget.textFieldDecoration?.filled ?? true,
        errorStyle: TextStyle(color: widget.textFieldDecoration?.errorColor),
        hintText: widget.textFieldDecoration?.hintText,
        hintStyle: TextStyle(color: widget.textFieldDecoration?.hintColor),
        labelText: widget.textFieldDecoration?.labelText,
        labelStyle: TextStyle(color: widget.textFieldDecoration?.labelColor),
        errorText: widget.textFieldDecoration?.errorText,
        prefix: Text(widget.textFieldDecoration?.prefix ?? ''),
        prefixStyle:
            widget.textFieldDecoration?.prefixStyle ??
            TextStyle(fontSize: 20, color: Colors.black),
        suffixIcon: widget.textFieldDecoration?.suffixIcon != null
            ? GestureDetector(
                onTap:
                    widget.textFieldDecoration?.suffixIconOnTap ??
                    onShowCalendarClick,
                child: widget.textFieldDecoration!.suffixIcon,
              )
            : InkResponse(
                onTap: onShowCalendarClick,
                child: Icon(
                  widget.textFieldDecoration?.icon ?? Icons.calendar_month,
                  color: widget.textFieldDecoration?.iconColor ?? Colors.black,
                  size: widget.textFieldDecoration?.iconSize ?? 24.0,
                ),
              ),
      ),
    );

    // Wrap in container if decoration properties are provided
    if (widget.textFieldDecoration?.containerDecoration != null ||
        widget.textFieldDecoration?.gradient != null ||
        widget.textFieldDecoration?.containerColor != null ||
        widget.textFieldDecoration?.boxShadow != null ||
        widget.textFieldDecoration?.containerPadding != null ||
        widget.textFieldDecoration?.containerMargin != null ||
        widget.textFieldDecoration?.containerWidth != null ||
        widget.textFieldDecoration?.containerHeight != null) {
      textField = Container(
        width: widget.textFieldDecoration?.containerWidth,
        height: widget.textFieldDecoration?.containerHeight,
        padding: widget.textFieldDecoration?.containerPadding,
        margin: widget.textFieldDecoration?.containerMargin,
        decoration:
            widget.textFieldDecoration?.containerDecoration ??
            BoxDecoration(
              color: widget.textFieldDecoration?.containerColor,
              gradient: widget.textFieldDecoration?.gradient,
              borderRadius: BorderRadius.circular(
                widget.textFieldDecoration?.borderRadius ?? 12.0,
              ),
              boxShadow: widget.textFieldDecoration?.boxShadow,
            ),
        child: textField,
      );
    }

    return Container(
      alignment: Alignment.center,
      width: MediaQuery.of(context).size.width * widget.minWidth,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: widget.paddingVertical,
          horizontal: widget.paddingHorizontal,
        ),
        child: textField,
      ),
    );
  }

  void onShowCalendarClick() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      isDismissible: true,
      elevation: widget.elevation,
      backgroundColor:
          widget.backgroundColorBottomSheet ??
          Theme.of(context).colorScheme.inversePrimary,
      shape:
          widget.shapeBottomSheet ??
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
      builder: (BuildContext context) {
        return ViewWidgetImperialPersian(
          widget: widget,
          currentDate: currentDate,
          selectedTime: currentTime,
          timeAndDate: controller.text,
        );
      },
    );

    if (result != null &&
        result.containsKey('date') &&
        result.containsKey('time')) {
      ImperialPersianDate returnedDate = result['date'] as ImperialPersianDate;
      TimeOfDay returnedTime = result['time'] as TimeOfDay;

      setState(() {
        currentDate = returnedDate;
        currentTime = returnedTime;
        controller.text = formatDateTimeForImperialIranNew(
          currentDate,
          currentTime,
        );

        widget.onDateAndTimeChanged?.call(
          currentDate,
          currentDate.formatImperialFullDate(),
          currentDate.formatImperialFullDateWithDay(),
          currentTime,
          currentTime.format(context),
          convertTimeToPersianForNew(currentTime),
        );
      });
    }
  }
}

/// [ImperialPersianDateTimeView] is a widget that displays an Imperial Persian date and time view.
class ImperialPersianDateTimeView extends StatefulWidget {
  /// The minimum age that can be selected.
  final num minAge;

  /// The currently selected date.
  final ImperialPersianDate selectedDate;

  /// The currently selected time.
  final TimeOfDay selectedTime;

  /// The first date that can be selected.
  final ImperialPersianDate firstDate;

  /// The last date that can be selected.
  final ImperialPersianDate lastDate;

  /// The [DateTimePickerImperialPersian] widget.
  final DateTimePickerImperialPersian widget;

  /// A callback function that is called when the date or time is changed.
  final Function(ImperialPersianDate, TimeOfDay) onChanged;

  /// Creates a [ImperialPersianDateTimeView] widget.
  const ImperialPersianDateTimeView({
    super.key,
    required this.minAge,
    required this.selectedDate,
    required this.selectedTime,
    required this.firstDate,
    required this.lastDate,
    required this.widget,
    required this.onChanged,
  });

  @override
  State<ImperialPersianDateTimeView> createState() =>
      _ImperialPersianDateTimeViewState();
}

class _ImperialPersianDateTimeViewState
    extends State<ImperialPersianDateTimeView> {
  late FixedExtentScrollController yearController;
  late FixedExtentScrollController monthController;
  late FixedExtentScrollController dayController;
  late FixedExtentScrollController hourController;
  late FixedExtentScrollController minuteController;
  late ImperialPersianDate currentDate;
  late TimeOfDay currentTime;

  @override
  void initState() {
    super.initState();
    currentDate = widget.selectedDate;
    currentTime = widget.selectedTime;
    yearController = FixedExtentScrollController(
      initialItem: getSelectedYearIndex(currentDate),
    );
    monthController = FixedExtentScrollController(
      initialItem: getSelectedMonthIndex(currentDate),
    );
    dayController = FixedExtentScrollController(
      initialItem: getSelectedDayIndex(currentDate),
    );
    hourController = FixedExtentScrollController(initialItem: currentTime.hour);
    minuteController = FixedExtentScrollController(
      initialItem: currentTime.minute,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Text(
              '${currentDate.formatImperialFullDate()} - ${convertToPersianDigits(currentTime.hour)}:${convertToPersianDigits(currentTime.minute)}',
              style: const TextStyle(
                fontSize: 22.0,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 10),
          Divider(
            thickness: 1,
            color: widget.widget.dividerColor,
            indent: 20,
            endIndent: 20,
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 200,
            child: Row(
              children: [
                Expanded(
                  child: buildCupertinoPicker(
                    yearController,
                    getYears(),
                    (value) => onYearChanged(value),
                  ),
                ),
                Expanded(
                  child: buildCupertinoPicker(
                    monthController,
                    getMonths(),
                    (value) => onMonthChanged(value),
                  ),
                ),
                Expanded(
                  child: buildCupertinoPicker(
                    dayController,
                    getDays(),
                    (value) => onDayChanged(value),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Divider(
            thickness: 1,
            color: widget.widget.dividerColor,
            indent: 20,
            endIndent: 20,
          ),
          const SizedBox(height: 10),
          Text(
            widget.widget.timeText ?? '\u0633\u0627\u0639\u062a \u0686\u0647 \u0633\u0646\u062c\u06cc\u062f\u0647\u06cc\u064f',
            style:
                widget.widget.timeTextStyle ??
                const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 150,
            child: Row(
              children: [
                Expanded(
                  child: buildCupertinoPicker(
                    hourController,
                    List<int>.generate(24, (index) => index),
                    (value) => onHourChanged(value),
                  ),
                ),
                Expanded(
                  child: buildCupertinoPicker(
                    minuteController,
                    List<int>.generate(60, (index) => index),
                    (value) => onMinuteChanged(value),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Divider(
            thickness: 1,
            color: widget.widget.dividerColor,
            indent: 20,
            endIndent: 20,
          ),
          const SizedBox(height: 20),
          buildButtonRow(context),
        ],
      ),
    );
  }

  // Function for building Cupertino pickers
  Widget buildCupertinoPicker(
    FixedExtentScrollController controller,
    List<int> items,
    Function(int) onSelectedItemChanged,
  ) {
    return WebOneStepMouseWheel(
      controller: controller,
      itemCount: items.length,
      child: CupertinoPicker.builder(
        scrollController: controller,
        diameterRatio: 1.0,
        itemExtent: 60,
        onSelectedItemChanged: onSelectedItemChanged,
        childCount: items.length,
        itemBuilder: (context, index) {
          return Center(
            child: Text(
              convertToPersianDigits(items[index]).toString(),
              style: const TextStyle(fontSize: 18),
            ),
          );
        },
      ),
    );
  }

  void onYearChanged(int value) {
    final y = getYears()[value];
    final m = currentDate.month;
    currentDate = updateDateWithNewYearOrMonth(y, m);
    setState(() {});
  }

  void onMonthChanged(int value) {
    final m = getMonths()[value];
    final y = currentDate.year;
    currentDate = updateDateWithNewYearOrMonth(y, m);
    setState(() {});
  }

  void onDayChanged(int value) {
    final d = getDays()[value];
    currentDate = ImperialPersianDate(currentDate.year, currentDate.month, d);
    widget.onChanged(currentDate, currentTime);
    setState(() {});
  }

  void onHourChanged(int value) {
    currentTime = TimeOfDay(hour: value, minute: currentTime.minute);
    widget.onChanged(currentDate, currentTime);
    setState(() {});
  }

  void onMinuteChanged(int value) {
    currentTime = TimeOfDay(hour: currentTime.hour, minute: value);
    widget.onChanged(currentDate, currentTime);
    setState(() {});
  }

  ImperialPersianDate updateDateWithNewYearOrMonth(int y, int m) {
    int dayCount = getDaysInMonth(y, m).length;
    if (dayCount <= currentDate.day) {
      final days = getDaysInMonth(y, m);
      return ImperialPersianDate(y, m, days[days.length - 1]);
    } else {
      return ImperialPersianDate(y, m, currentDate.day);
    }
  }

  // Button row
  Widget buildButtonRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0, right: 10.0, left: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 3,
            child: MaterialButton(
              shape:
                  widget.widget.cancelButtonConfig?.shape ??
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
              height: widget.widget.cancelButtonConfig?.height ?? 50,
              minWidth:
                  widget.widget.cancelButtonConfig?.minWidth ?? double.infinity,
              color: widget.widget.cancelButtonConfig?.color,
              child: Text(
                widget.widget.cancelButtonConfig?.text ??
                    '\u0628\u0627\u0632\u06af\u0634\u062a',
                style:
                    widget.widget.cancelButtonConfig?.style ??
                    const TextStyle(color: Colors.black),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: MaterialButton(
              shape:
                  widget.widget.confirmButtonConfig?.shape ??
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
              color:
                  widget.widget.confirmButtonConfig?.color ??
                  Theme.of(context).primaryColor,
              height: widget.widget.confirmButtonConfig?.height ?? 50,
              minWidth:
                  widget.widget.confirmButtonConfig?.minWidth ??
                  double.infinity,
              child: Text(
                widget.widget.confirmButtonConfig?.text ??
                    '\u0627\u0646\u062a\u062e\u0627\u0628',
                style:
                    widget.widget.confirmButtonConfig?.style ??
                    const TextStyle(color: Colors.white),
              ),
              onPressed: () =>
                  Navigator.pop(context, [currentDate, currentTime]),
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

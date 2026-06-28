import 'package:date_cupertino_bottom_sheet_picker/src/extensions/default.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/global/cancel_buttom.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/global/confirm_button.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/global/text_feild_config.dart';
import 'package:date_cupertino_bottom_sheet_picker/src/widget/global/web_one_step_mouse_wheel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:imperial_persian_date/imperial_persian_date.dart';

/// Extensions for the [ImperialPersianDate] class.
extension ImperialPersianDateExtensions on ImperialPersianDate {
  /// Formats the date as a string in the format "year / month / day" with Persian digits.
  String formatImperialFullDate() {
    final f = NumberFormat("##", "fa");
    return '${f.format(year)} / ${f.format(month)} / ${f.format(day)}';
  }

  /// Formats the date with day name in Persian.
  String formatImperialFullDateWithDay() {
    final persianDayNames = [
      '\u0634\u0646\u0628\u0647', // Saturday
      '\u06cc\u06a9\u200c\u0634\u0646\u0628\u0647', // Sunday
      '\u062f\u0648\u0634\u0646\u0628\u0647', // Monday
      '\u0633\u0647\u200c\u0634\u0646\u0628\u0647', // Tuesday
      '\u0686\u0647\u0627\u0631\u0634\u0646\u0628\u0647', // Wednesday
      '\u067e\u0646\u062c\u200c\u0634\u0646\u0628\u0647', // Thursday
      '\u062c\u0645\u0639\u0647', // Friday
    ];
    final persianMonthNames = [
      '\u0641\u0631\u0648\u0631\u062f\u06cc\u0646', // Farvardin
      '\u0627\u0631\u062f\u06cc\u0628\u0647\u0634\u062a', // Ordibehesht
      '\u062e\u0631\u062f\u0627\u062f', // Khordad
      '\u062a\u06cc\u0631', // Tir
      '\u0645\u0631\u062f\u0627\u062f', // Mordad
      '\u0634\u0647\u0631\u06cc\u0648\u0631', // Shahrivar
      '\u0645\u0647\u0631', // Mehr
      '\u0622\u0628\u0627\u0646', // Aban
      '\u0622\u0630\u0631', // Azar
      '\u062f\u06cc', // Dey
      '\u0628\u0647\u0645\u0646', // Bahman
      '\u0627\u0633\u0641\u0646\u062f', // Esfand
    ];
    final f = NumberFormat("00", "fa");
    return '${persianDayNames[weekDay]} ${f.format(day)} ${persianMonthNames[month - 1]} ${f.format(year % 100)}';
  }

  /// Returns a number formatter for Farsi numbers.
  NumberFormat farsiNumberFormatter() {
    return NumberFormat("##", "fa");
  }
}

/// A callback function that is called when the Imperial Persian date changes.
typedef OnImperialDateChange = void Function(
    ImperialPersianDate dateTime, String formattedDate, String formattedDateWithDay);

/// A widget that displays an Imperial Persian date picker.
class DatePickerImperialPersian extends StatefulWidget {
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
  final ImperialPersianDate firstDate;

  /// The last date that can be selected.
  final ImperialPersianDate lastDate;

  /// The minimum age that can be selected.
  final num minAge;

  /// A callback function that is called when the date changes.
  final OnImperialDateChange? onDateChanged;

  /// The horizontal padding of the bottom sheet.
  final double paddingHorizontal;

  /// The vertical padding of the bottom sheet.
  final double paddingVertical;

  /// The currently selected date.
  final ImperialPersianDate selectedDate;

  /// The shape of the bottom sheet.
  final ShapeBorder? shapeBottomSheet;

  /// The configuration for the text field.
  final TextFieldDecoration textFieldStyle;

  /// The minimum width of the bottom sheet.
  final double minWidth;

  /// Creates a [DatePickerImperialPersian] widget.
  ///
  /// Optional parameters:
  /// - [backgroundColorBottomSheet]: The background color of the bottom sheet.
  /// - [confirmButtonConfig]: The configuration for the confirm button.
  /// - [cancelButtonConfig]: The configuration for the cancel button.
  /// - [dividerColor]: The color of the divider.
  /// - [elevation]: The elevation of the bottom sheet.
  /// - [minAge]: The minimum age that can be selected.
  /// - [onDateChanged]: A callback function that is called when the date changes.
  /// - [paddingHorizontal]: The horizontal padding of the bottom sheet.
  /// - [paddingVertical]: The vertical padding of the bottom sheet.
  /// - [minWidth]: The minimum width of the bottom sheet.
  /// - [textFieldConfig]: The configuration for the text field.
  DatePickerImperialPersian({
    super.key,
    ShapeBorder? shapeBottomSheet,
    ImperialPersianDate? firstDate,
    ImperialPersianDate? lastDate,
    ImperialPersianDate? selectedDate,
    this.backgroundColorBottomSheet,
    this.confirmButtonConfig,
    this.cancelButtonConfig,
    this.dividerColor = Colors.black,
    this.elevation = 20,
    this.minAge = 0,
    this.onDateChanged,
    this.paddingHorizontal = 0,
    this.paddingVertical = 0,
    this.minWidth = 1,
    TextFieldDecoration? textFieldConfig,
  })  : selectedDate = selectedDate ?? ImperialPersianDate.now(),
        firstDate = firstDate ?? ImperialPersianDate(2500, 1, 1),
        lastDate = lastDate ?? ImperialPersianDate(2600, 1, 1),
        shapeBottomSheet = shapeBottomSheet ??
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
        textFieldStyle = textFieldConfig ?? TextFieldDecoration(),
        super();

  @override
  State<DatePickerImperialPersian> createState() => _DatePickerImperialPersianState();

  static bool _isInitialized = false;

  static Future<void> initializeDateFormattingIfNeeded() async {
    if (!_isInitialized) {
      await initializeDateFormatting('fa', null);
      _isInitialized = true;
    }
  }
}

class _DatePickerImperialPersianState extends State<DatePickerImperialPersian>
    with TickerProviderStateMixin {
  TextEditingController controller = TextEditingController();
  late ImperialPersianDate currentDate;

  @override
  void initState() {
    super.initState();
    currentDate = widget.selectedDate;
    DatePickerImperialPersian.initializeDateFormattingIfNeeded().then((_) {
      controller.text = currentDate.formatImperialFullDate();
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget textField = TextField(
      readOnly: true,
      textAlignVertical: TextAlignVertical.center,
      textDirection: widget.textFieldStyle.textDirection,
      textAlign: widget.textFieldStyle.textAlign ?? TextAlign.start,
      controller: controller,
      style: widget.textFieldStyle.style,
      cursorColor: widget.textFieldStyle.cursorColor,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(
            vertical: widget.textFieldStyle.height, horizontal: 10),
        isDense: widget.textFieldStyle.isDense,
        border: widget.textFieldStyle.border ??
            (widget.textFieldStyle.widthBorder == 0.0
                ? InputBorder.none
                : OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        widget.textFieldStyle.borderRadius),
                    borderSide: BorderSide(
                        color: widget.textFieldStyle.borderColor,
                        width: widget.textFieldStyle.widthBorder),
                  )),
        focusedBorder: widget.textFieldStyle.widthFocusedBorder == 0.0
            ? InputBorder.none
            : OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(widget.textFieldStyle.borderRadius),
                borderSide: BorderSide(
                    color: widget.textFieldStyle.focusedBorderColor,
                    width: widget.textFieldStyle.widthFocusedBorder),
              ),
        enabledBorder: widget.textFieldStyle.widthEnabledBorder == 0.0
            ? InputBorder.none
            : OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(widget.textFieldStyle.borderRadius),
                borderSide: BorderSide(
                    color: widget.textFieldStyle.enabledBorderColor,
                    width: widget.textFieldStyle.widthEnabledBorder),
              ),
        fillColor: widget.textFieldStyle.fillColor,
        filled: widget.textFieldStyle.filled,
        errorStyle: TextStyle(color: widget.textFieldStyle.errorColor),
        hintText: widget.textFieldStyle.hintText,
        hintStyle: TextStyle(color: widget.textFieldStyle.hintColor),
        labelText: widget.textFieldStyle.labelText,
        labelStyle: TextStyle(color: widget.textFieldStyle.labelColor),
        errorText: widget.textFieldStyle.errorText,
        prefix: Text(
          widget.textFieldStyle.prefix.toString(),
        ),
        prefixStyle: widget.textFieldStyle.prefixStyle,
        suffixIcon: widget.textFieldStyle.suffixIcon != null
            ? GestureDetector(
                onTap: widget.textFieldStyle.suffixIconOnTap ??
                    onShowCalendarClick,
                child: widget.textFieldStyle.suffixIcon,
              )
            : InkResponse(
                onTap: onShowCalendarClick,
                child: Icon(
                  widget.textFieldStyle.icon,
                  color: widget.textFieldStyle.iconColor,
                  size: widget.textFieldStyle.iconSize,
                ),
              ),
      ),
    );

    // Wrap in container if decoration properties are provided
    if (widget.textFieldStyle.containerDecoration != null ||
        widget.textFieldStyle.gradient != null ||
        widget.textFieldStyle.containerColor != null ||
        widget.textFieldStyle.boxShadow != null ||
        widget.textFieldStyle.containerPadding != null ||
        widget.textFieldStyle.containerMargin != null ||
        widget.textFieldStyle.containerWidth != null ||
        widget.textFieldStyle.containerHeight != null) {
      textField = Container(
        width: widget.textFieldStyle.containerWidth,
        height: widget.textFieldStyle.containerHeight,
        padding: widget.textFieldStyle.containerPadding,
        margin: widget.textFieldStyle.containerMargin,
        decoration: widget.textFieldStyle.containerDecoration ??
            BoxDecoration(
              color: widget.textFieldStyle.containerColor,
              gradient: widget.textFieldStyle.gradient,
              borderRadius:
                  BorderRadius.circular(widget.textFieldStyle.borderRadius),
              boxShadow: widget.textFieldStyle.boxShadow,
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
    final aCtr = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
      reverseDuration: const Duration(seconds: 1),
    );

    final res = await showModalBottomSheet(
      isScrollControlled: true,
      transitionAnimationController: aCtr,
      elevation: widget.elevation,
      backgroundColor: widget.backgroundColorBottomSheet ??
          Theme.of(context).colorScheme.inversePrimary,
      shape: widget.shapeBottomSheet,
      context: context,
      builder: (BuildContext context) {
        return ImperialPersianCalendarView(
          minAge: widget.minAge,
          selectedDate: currentDate,
          firstDate: widget.firstDate,
          lastDate: widget.lastDate,
          widget: widget,
          onChanged: (newDate) {
            setState(() {
              currentDate = newDate;
              controller.text = currentDate.formatImperialFullDate();
            });
          },
        );
      },
    );
    if (res is ImperialPersianDate) {
      setState(() {
        currentDate = res;
        controller.text = currentDate.formatImperialFullDate();
      });
      widget.onDateChanged?.call(
          currentDate,
          currentDate.formatImperialFullDate(),
          currentDate.formatImperialFullDateWithDay());
    }
  }
}

/// [ImperialPersianCalendarView] is a widget that displays an Imperial Persian calendar view.
class ImperialPersianCalendarView extends StatefulWidget {
  /// The minimum age that can be selected.
  final num minAge;

  /// The currently selected date.
  final ImperialPersianDate selectedDate;

  /// The first date that can be selected.
  final ImperialPersianDate firstDate;

  /// The last date that can be selected.
  final ImperialPersianDate lastDate;

  /// The [DatePickerImperialPersian] widget.
  final DatePickerImperialPersian widget;

  /// A callback function that is called when the date is changed.
  final Function(ImperialPersianDate) onChanged;

  /// Creates a [ImperialPersianCalendarView] widget.
  const ImperialPersianCalendarView({
    super.key,
    required this.minAge,
    required this.selectedDate,
    required this.firstDate,
    required this.lastDate,
    required this.widget,
    required this.onChanged,
  });

  @override
  State<ImperialPersianCalendarView> createState() => _ImperialPersianCalendarViewState();
}

class _ImperialPersianCalendarViewState extends State<ImperialPersianCalendarView> {
  late FixedExtentScrollController yearController;
  late FixedExtentScrollController monthController;
  late FixedExtentScrollController dayController;
  late ImperialPersianDate currentDate;

  @override
  void initState() {
    super.initState();
    currentDate = widget.selectedDate;
    yearController = FixedExtentScrollController(
        initialItem: getSelectedYearIndex(currentDate));
    monthController = FixedExtentScrollController(
        initialItem: getSelectedMonthIndex(currentDate));
    dayController = FixedExtentScrollController(
        initialItem: getSelectedDayIndex(currentDate));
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
              currentDate.formatImperialFullDate(),
              style: const TextStyle(
                fontSize: 25.0,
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
    widget.onChanged(currentDate);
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
            child: buildMaterialButton(
              height: widget.widget.cancelButtonConfig?.height ?? 55,
              minWidth:
                  widget.widget.cancelButtonConfig?.minWidth ?? double.infinity,
              color: widget.widget.cancelButtonConfig?.color ?? Colors.red,
              text: widget.widget.cancelButtonConfig?.text ?? '\u0628\u0627\u0632\u06af\u0634\u062a',
              onPressed: () => Navigator.of(context).pop(),
              shape: widget.widget.cancelButtonConfig?.shape ??
                  const StadiumBorder(),
              style: widget.widget.cancelButtonConfig?.style ??
                  const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: buildMaterialButton(
              height: widget.widget.confirmButtonConfig?.height ?? 55,
              minWidth: widget.widget.confirmButtonConfig?.minWidth ??
                  double.infinity,
              color: widget.widget.confirmButtonConfig?.color ?? Colors.blue,
              text: widget.widget.confirmButtonConfig?.text ?? '\u0627\u0646\u062a\u062e\u0627\u0628',
              onPressed: () => Navigator.of(context).pop(currentDate),
              shape: widget.widget.confirmButtonConfig?.shape ??
                  const StadiumBorder(),
              style: widget.widget.confirmButtonConfig?.style ??
                  const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // Button builder
  Widget buildMaterialButton(
      {required double height,
      required double minWidth,
      required Color color,
      required String text,
      required Function() onPressed,
      required TextStyle? style,
      required ShapeBorder? shape}) {
    return MaterialButton(
      height: height,
      minWidth: minWidth,
      color: color,
      shape: shape ?? const StadiumBorder(),
      onPressed: onPressed,
      child: Text(
        text,
        style: style,
      ),
    );
  }

  List<int> getYears() {
    return List<int>.generate(
        widget.lastDate.year - widget.firstDate.year + 1,
        (index) => widget.firstDate.year + index);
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
        (index) => index + 1);
  }

  int getSelectedDayIndex(ImperialPersianDate date) {
    return getDays().indexOf(date.day);
  }

  List<int> getDaysInMonth(int year, int month) {
    return List<int>.generate(
        ImperialPersianDate(year, month, 1).monthLength, (index) => index + 1);
  }
}

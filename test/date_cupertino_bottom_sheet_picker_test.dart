import 'package:date_cupertino_bottom_sheet_picker/date_cupertino_bottom_sheet_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('DateCupertinoBottomSheetPicker renders correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DateCupertinoBottomSheetPicker(
            selectedDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2030),
          ),
        ),
      ),
    );

    expect(find.byType(DateCupertinoBottomSheetPicker), findsOneWidget);
  });
}

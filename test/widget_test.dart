import 'package:dev_card/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows developer card and toggles the theme', (tester) async {
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const DevCardApp());

    expect(find.text('Візитівка'), findsOneWidget);
    expect(find.text('Тарас Романюк'), findsOneWidget);
    expect(find.text('t.romanyk@istu.edu.ua'), findsOneWidget);
    expect(find.text('+380 00 000 00 00'), findsOneWidget);

    final avatarSize = tester.getSize(find.byType(ClipOval));
    expect(avatarSize.width, avatarSize.height);

    var app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.light);

    await tester.tap(find.text('Змінити тему'));
    await tester.pumpAndSettle();

    app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });
}

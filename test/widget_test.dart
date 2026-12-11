import 'package:flutter_test/flutter_test.dart';
import 'package:dalil_alawamer/main.dart';

void main() {
  testWidgets('يعرض التطبيق الاسم الرئيسي والتنقل السفلي', (WidgetTester tester) async {
    await tester.pumpWidget(const DalilApp());
    expect(find.text('دليل الأوامر الذكية'), findsWidgets);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('منشئ الأوامر'), findsOneWidget);
    expect(find.text('حول التطبيق'), findsOneWidget);
  });
}

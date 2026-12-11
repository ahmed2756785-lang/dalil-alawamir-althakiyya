import 'package:flutter_test/flutter_test.dart';
import 'package:dalil_alawamer/main.dart';

void main() {
  testWidgets('يعرض التطبيق الاسم الرئيسي', (WidgetTester tester) async {
    await tester.pumpWidget(const DalilApp());
    expect(find.text('دليل الأوامر الذكية'), findsWidgets);
    expect(find.text('أحمد علي الأحرق'), findsWidgets);
  });
}

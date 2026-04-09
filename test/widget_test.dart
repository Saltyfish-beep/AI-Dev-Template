import 'package:flutter_template/src/app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('模板首页能够正常渲染基础中文文案并跳转到个人中心', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const App());

    expect(find.text('Flutter 3.27.4 通用开发模板'), findsOneWidget);
    expect(find.text('内置演示功能'), findsOneWidget);
    expect(find.text('开发约束'), findsOneWidget);
    expect(find.text('下一步建议'), findsOneWidget);

    await tester.tap(find.text('进入个人中心'));
    await tester.pumpAndSettle();

    expect(find.text('个人中心'), findsOneWidget);
    expect(find.text('模拟个人资料'), findsOneWidget);

    await tester.ensureVisible(find.text('返回首页'));
    await tester.tap(find.text('返回首页'));
    await tester.pumpAndSettle();

    expect(find.text('内置演示功能'), findsOneWidget);
  });
}

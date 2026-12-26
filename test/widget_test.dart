import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easyauth/main.dart';
import 'package:easyauth/providers/locale_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    // 用内存实现替换安全存储平台层，避免测试进程里调用原生存储导致阻塞
    FlutterSecureStorage.setMockInitialValues(<String, String>{});
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    final localeProvider = LocaleProvider();
    await localeProvider.loadLocale();

    await tester.pumpWidget(MyApp(localeProvider: localeProvider));
    await tester.pump();

    expect(find.byType(MyApp), findsOneWidget);
  });
}

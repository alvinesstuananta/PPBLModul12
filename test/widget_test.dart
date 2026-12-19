import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mobile11/main.dart';
import 'package:mobile11/services/api_service.dart';

void main() {
  testWidgets('App renders HomePage smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final mockClient = MockClient((request) async {
      return http.Response('[]', 200);
    });
    final api = ApiService(client: mockClient);

    await tester.pumpWidget(MyApp(api: api));
    await tester.pumpAndSettle();

    expect(find.text('Halo, Tamu 👋'), findsOneWidget);
    expect(find.text('Tulis Post'), findsOneWidget);
  });
}

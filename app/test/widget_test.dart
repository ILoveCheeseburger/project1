import 'package:flutter_test/flutter_test.dart';
import 'package:sky/main.dart';

void main() {
  testWidgets('앱을 켜면 지도 탭이 보인다', (tester) async {
    await tester.pumpWidget(const SkyApp());

    expect(find.text('지도'), findsWidgets);
  });
}

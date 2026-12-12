import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';

void main() {
  testWidgets('Mini Katalog Discover ekrani baslik testi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniKatalogApp());
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Find your perfect device.'), findsOneWidget);
  });
}

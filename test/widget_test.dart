import 'package:flutter_application_tp/main.dart';
import 'package:flutter_test/flutter_test.dart';


void main() {
  testWidgets('App démarre et affiche le titre', (WidgetTester tester) async {
    await tester.pumpWidget(const HabiTrackApp());

    expect(find.text('HabiTrack'), findsOneWidget);
  });
}

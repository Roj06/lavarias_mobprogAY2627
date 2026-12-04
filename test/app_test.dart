import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lavarias_mobprog_1/main.dart';

void main() {
  testWidgets('renders home feed and navigates between tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LavariasLabAct2AApp());
    await tester.pumpAndSettle();

    expect(find.text('Facebook'), findsOneWidget);
    expect(find.text('Cyrus Robles'), findsWidgets);
    expect(find.text('Notifications'), findsWidgets);

    await tester.tap(find.text('Notifications').last);
    await tester.pumpAndSettle();
    expect(find.text('Ava Martin'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Cyrus Robles'), findsWidgets);
    expect(find.text('Welcome to my social profile!'), findsOneWidget);
  });

  testWidgets('shows all seven supplied images in the newsfeed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LavariasLabAct2AApp());
    await tester.pumpAndSettle();

    final visibleAssets = <String>{};
    for (var scroll = 0; scroll < 20 && visibleAssets.length < 7; scroll++) {
      for (final image in tester.widgetList<Image>(find.byType(Image))) {
        final provider = image.image;
        if (provider is AssetImage &&
            provider.assetName.startsWith('lib/widgets/')) {
          visibleAssets.add(provider.assetName);
        }
      }

      await tester.drag(find.byType(ListView).first, const Offset(0, -600));
      await tester.pumpAndSettle();
    }

    expect(
      visibleAssets,
      Set<String>.from(
        List<String>.generate(7, (index) => 'lib/widgets/${index + 1}.jpg'),
      ),
    );
  });
}

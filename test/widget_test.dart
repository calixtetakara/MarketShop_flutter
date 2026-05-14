import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marketshop_flutter/main.dart';

void main() {
  testWidgets('MarketShop app launches', (WidgetTester tester) async {
    // Build our app with a default theme (light mode)
    await tester.pumpWidget(MyApp(isDark: false));

    // Vérifier que l'écran de catalogue est bien affiché (par exemple un texte "Catalogue" n'existe pas, mais on peut vérifier la présence de la barre de navigation)
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.text('MarketShop'), findsOneWidget); // le titre dans l'appBar
  });
}
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiny_authors/app.dart';
import 'package:tiny_authors/services/local_storage_service.dart';
import 'package:tiny_authors/services/story_repository.dart';
import 'package:tiny_authors/state/app_state.dart';

Future<AppState> _createInitializedState() async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final storage = await LocalStorageService.create();
  final state = AppState(repository: StoryRepository(storage));
  await state.initialize();
  return state;
}

void main() {
  testWidgets('Welcome onboarding flows into Home dashboard and persists theme',
      (WidgetTester tester) async {
    final appState = await _createInitializedState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const TinyAuthorsApp(),
      ),
    );
    await tester.pumpAndSettle();

    // First launch shows WelcomeScreen.
    expect(find.text('Welcome to TinyAuthors!'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Maya');
    await tester.tap(find.text('Start My Adventure'));
    await tester.pumpAndSettle();

    // Home dashboard renders personalized greeting, stats, and seed stories.
    expect(find.text('Hi, Maya!'), findsOneWidget);
    expect(find.text('Your Writing Stats'), findsOneWidget);
    expect(find.text('Teacher Feedback'), findsOneWidget);
    expect(find.text('Pip the Dragon Baker'), findsOneWidget);

    // Quick theme toggle switches to dark mode.
    await tester.tap(find.byTooltip('Switch to Bedtime Cozy (Dark)'));
    await tester.pumpAndSettle();
    expect(appState.themeMode, ThemeMode.dark);

    // Open Profile & Settings screen from the Home header.
    await tester.tap(find.byTooltip('Profile & Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Profile & Settings'), findsOneWidget);
    expect(find.text('Reading Theme'), findsOneWidget);
  });

  testWidgets('Responsive shell uses NavigationBar on phone and Rail on wide',
      (WidgetTester tester) async {
    final appState = await _createInitializedState();
    await appState.completeWelcome(authorName: 'Aria', avatarId: 'owl');

    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const TinyAuthorsApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    // Resize to desktop web width >= 840 px.
    tester.view.physicalSize = const Size(1200, 800);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}

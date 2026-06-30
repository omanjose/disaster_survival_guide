import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:disaster_survival_guide/app.dart';
import 'package:disaster_survival_guide/data/datasources/local_storage_service.dart';
import 'package:disaster_survival_guide/data/datasources/secure_storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Disaster Survival Guide App Tests', () {
    late LocalStorageService localStorageService;
    late SecureStorageService secureStorageService;

    setUp(() async {
      // Initialize SharedPreferences with mock data
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      localStorageService = LocalStorageService(prefs);

      // Initialize Secure Storage
      const secureStorage = FlutterSecureStorage();
      secureStorageService = const SecureStorageService(secureStorage);
    });

    testWidgets('App initializes and shows splash screen',
            (WidgetTester tester) async {
          // Build our app and trigger a frame
          await tester.pumpWidget(MyApp(
            localStorageService: localStorageService,
            secureStorageService: secureStorageService,
          ));

          // Verify that splash screen shows
          expect(find.text('Disaster Survival'), findsOneWidget);
          expect(find.text('Guide'), findsOneWidget);
          expect(find.byType(CircularProgressIndicator), findsOneWidget);
        });

    testWidgets('App navigates to login screen when unauthenticated',
            (WidgetTester tester) async {
          // Build our app
          await tester.pumpWidget(MyApp(
            localStorageService: localStorageService,
            secureStorageService: secureStorageService,
          ));

          // Wait for splash screen to complete
          await tester.pumpAndSettle(const Duration(seconds: 2));

          // Verify login screen is shown
          expect(find.text('Welcome Back'), findsOneWidget);
          expect(find.text('Sign in to access your survival guides'), findsOneWidget);
        });

    testWidgets('Login form validation works', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp(
        localStorageService: localStorageService,
        secureStorageService: secureStorageService,
      ));

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find and tap the sign in button without entering credentials
      final signInButton = find.text('Sign In');
      await tester.tap(signInButton);
      await tester.pump();

      // Verify validation errors appear
      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('Can navigate to signup screen', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp(
        localStorageService: localStorageService,
        secureStorageService: secureStorageService,
      ));

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find and tap the Sign Up button
      final signUpButton = find.text('Sign Up');
      expect(signUpButton, findsOneWidget);
      await tester.tap(signUpButton);
      await tester.pumpAndSettle();

      // Verify signup screen is shown
      expect(find.text('Create Account'), findsOneWidget);
      expect(find.text('Sign up to get started with disaster preparedness'),
          findsOneWidget);
    });

    testWidgets('Signup form has all required fields',
            (WidgetTester tester) async {
          await tester.pumpWidget(MyApp(
            localStorageService: localStorageService,
            secureStorageService: secureStorageService,
          ));

          await tester.pumpAndSettle(const Duration(seconds: 2));

          // Navigate to signup
          await tester.tap(find.text('Sign Up'));
          await tester.pumpAndSettle();

          // Verify all form fields exist
          expect(find.text('Full Name'), findsOneWidget);
          expect(find.text('Email'), findsOneWidget);
          expect(find.text('Password'), findsOneWidget);
          expect(find.text('Confirm Password'), findsOneWidget);
        });

    testWidgets('Email validation works correctly', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp(
        localStorageService: localStorageService,
        secureStorageService: secureStorageService,
      ));

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Enter invalid email
      final emailField = find.widgetWithText(TextFormField, 'Enter your email');
      await tester.enterText(emailField, 'invalid-email');

      // Tap sign in to trigger validation
      await tester.tap(find.text('Sign In'));
      await tester.pump();

      // Verify error message
      expect(find.text('Please enter a valid email'), findsOneWidget);
    });

    testWidgets('Password visibility toggle works', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp(
        localStorageService: localStorageService,
        secureStorageService: secureStorageService,
      ));

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find password field
      final passwordField = find.widgetWithText(TextFormField, 'Enter your password');
      expect(passwordField, findsOneWidget);

      // Find visibility toggle button
      final visibilityToggle = find.byIcon(Icons.visibility_off);
      expect(visibilityToggle, findsAtLeastNWidgets(1));

      // Tap to show password
      await tester.tap(visibilityToggle.first);
      await tester.pump();

      // Verify icon changed
      expect(find.byIcon(Icons.visibility), findsAtLeastNWidgets(1));
    });

    testWidgets('Bottom navigation has all tabs', (WidgetTester tester) async {
      // First, create a user account
      await localStorageService.setString('user_id', 'test-user-123');
      await localStorageService.setString('user_email', 'test@example.com');
      await localStorageService.setString('user_name', 'Test User');
      await localStorageService.setBool('is_logged_in', true);
      await secureStorageService.write('user_password', 'password123');

      await tester.pumpWidget(MyApp(
        localStorageService: localStorageService,
        secureStorageService: secureStorageService,
      ));

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify bottom navigation items
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Guides'), findsOneWidget);
      expect(find.text('Checklists'), findsOneWidget);
      expect(find.text('Contacts'), findsOneWidget);
    });

    testWidgets('Dashboard shows welcome message', (WidgetTester tester) async {
      // Setup authenticated user
      await localStorageService.setString('user_id', 'test-user-123');
      await localStorageService.setString('user_email', 'test@example.com');
      await localStorageService.setString('user_name', 'John Doe');
      await localStorageService.setBool('is_logged_in', true);

      await tester.pumpWidget(MyApp(
        localStorageService: localStorageService,
        secureStorageService: secureStorageService,
      ));

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify welcome message with user name
      expect(find.textContaining('Welcome, John Doe'), findsOneWidget);
      expect(find.text('Stay prepared, stay safe'), findsOneWidget);
    });

    testWidgets('Can navigate between tabs', (WidgetTester tester) async {
      // Setup authenticated user
      await localStorageService.setString('user_id', 'test-user-123');
      await localStorageService.setString('user_email', 'test@example.com');
      await localStorageService.setString('user_name', 'Test User');
      await localStorageService.setBool('is_logged_in', true);

      await tester.pumpWidget(MyApp(
        localStorageService: localStorageService,
        secureStorageService: secureStorageService,
      ));

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Tap on Guides tab
      await tester.tap(find.text('Guides'));
      await tester.pumpAndSettle();
      expect(find.text('Disaster Guides'), findsOneWidget);

      // Tap on Checklists tab
      await tester.tap(find.text('Checklists'));
      await tester.pumpAndSettle();
      expect(find.text('Emergency Checklists'), findsOneWidget);

      // Tap on Contacts tab
      await tester.tap(find.text('Contacts'));
      await tester.pumpAndSettle();
      expect(find.text('Emergency Contacts'), findsOneWidget);

      // Tap back to Home
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      expect(find.text('Quick Stats'), findsOneWidget);
    });
  });

  group('Widget Tests', () {
    testWidgets('Stat cards display correctly', (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final localStorage = LocalStorageService(prefs);
      const secureStorage = SecureStorageService(FlutterSecureStorage());

      // Setup authenticated user
      await localStorage.setString('user_id', 'test-user-123');
      await localStorage.setString('user_email', 'test@example.com');
      await localStorage.setString('user_name', 'Test User');
      await localStorage.setBool('is_logged_in', true);

      await tester.pumpWidget(MyApp(
        localStorageService: localStorage,
        secureStorageService: secureStorage,
      ));

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify stat cards are shown
      expect(find.text('Guides'), findsOneWidget);
      expect(find.text('Checklists'), findsOneWidget);
      expect(find.text('Ready'), findsOneWidget);
    });
  });
}
import 'package:appwrite_taskboard_mobile/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the sign-in form', (tester) async {
    await tester.pumpWidget(const TaskboardMobileApp());

    expect(find.text('Appwrite Taskboard'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}

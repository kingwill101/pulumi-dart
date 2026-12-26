import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:test/test.dart';

void main() {
  group('UserProfile', () {
    test('round-trips through JSON', () {
      const user = UserProfile(id: 'u1', name: 'Ada', email: 'ada@example.com');
      expect(UserProfile.fromJson(user.toJson()), user);
    });
  });

  group('Task', () {
    test('parses Appwrite document JSON', () {
      final task = Task.fromJson({
        '\$id': 't1',
        'title': 'Write the scaffold',
        'completed': true,
        'userId': 'u1',
      });
      expect(task.id, 't1');
      expect(task.title, 'Write the scaffold');
      expect(task.completed, isTrue);
      expect(task.userId, 'u1');
    });

    test('defaults completed to false', () {
      final task = Task.fromJson({'\$id': 't2', 'title': 'Later'});
      expect(task.completed, isFalse);
    });
  });
}

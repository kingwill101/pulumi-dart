import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:property_testing/property_testing.dart';
import 'package:test/test.dart';

void main() {
  test('Task JSON round-trips for arbitrary field values', () async {
    final taskGen = Gen.string(maxLength: 30).flatMap(
      (title) => Gen.string(maxLength: 20).flatMap(
        (userId) => Gen.boolean().map(
          (completed) =>
              Task(id: 'id-1', title: title, userId: userId, completed: completed),
        ),
      ),
    );
    final result = await PropertyTestRunner<Task>(
      taskGen,
      (task) => expect(Task.fromJson(task.toJson()), task),
      PropertyConfig(numTests: 100, seed: 42),
    ).run();
    expect(result.success, isTrue, reason: result.report);
  });

  test('UserProfile JSON round-trips for arbitrary field values', () async {
    final profileGen = Gen.string(maxLength: 20).flatMap(
      (id) => Gen.string(maxLength: 20).flatMap(
        (name) => Gen.string(maxLength: 30).map(
          (email) => UserProfile(id: id, name: name, email: email),
        ),
      ),
    );
    final result = await PropertyTestRunner<UserProfile>(
      profileGen,
      (profile) => expect(UserProfile.fromJson(profile.toJson()), profile),
      PropertyConfig(numTests: 100, seed: 42),
    ).run();
    expect(result.success, isTrue, reason: result.report);
  });
}

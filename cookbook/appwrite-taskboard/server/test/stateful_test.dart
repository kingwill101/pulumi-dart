import 'dart:convert';
import 'dart:math';

import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:property_testing/property_testing.dart';
import 'package:routed_core/routed_core.dart';
import 'package:routed_testing/routed_testing.dart';
import 'package:server_testing/server_testing.dart';

import 'support/fakes.dart';

/// The system under test: a routed test client + its engine.
typedef TaskSut = (TestClient, Engine);

Future<List<Task>> _fetchTasks(TestClient client) async {
  final response = await client.get('/api/tasks', headers: authHeaders());
  response.assertStatus(200);
  final body = jsonDecode(response.body) as Map<String, dynamic>;
  return (body['tasks'] as List<dynamic>)
      .map((t) => Task.fromJson(t as Map<String, dynamic>))
      .toList();
}

Future<void> _expectMatchesModel(List<Task> model, TaskSut sut) async {
  final actual = await _fetchTasks(sut.$1);
  expect(actual, model);
}

class CreateTaskCommand extends Command<List<Task>, TaskSut> {
  CreateTaskCommand(this.title);

  final String title;
  String? createdId;

  @override
  Future<void> run(TaskSut sut) async {
    final response = await sut.$1.post(
      '/api/tasks',
      jsonEncode({'title': title}),
      headers: {
        ...authHeaders(),
        'content-type': ['application/json'],
      },
    );
    response.assertStatus(201);
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    createdId = body['\$id'] as String;
    expect(body['title'], title.trim());
  }

  @override
  List<Task> update(List<Task> model) => createdId == null
      ? model
      : [...model, Task(id: createdId!, title: title.trim(), userId: 'u1')];

  @override
  Future<void> postcondition(List<Task> model, TaskSut sut) =>
      _expectMatchesModel(model, sut);

  @override
  String toString() => 'CreateTask($title)';
}

class ToggleTaskCommand extends Command<List<Task>, TaskSut> {
  ToggleTaskCommand(this.index);

  final int index;

  @override
  Future<void> run(TaskSut sut) async {
    final tasks = await _fetchTasks(sut.$1);
    if (index < 0 || index >= tasks.length) return;
    final task = tasks[index];
    final response = await sut.$1.patch(
      '/api/tasks/${task.id}',
      jsonEncode({'completed': !task.completed}),
      headers: {
        ...authHeaders(),
        'content-type': ['application/json'],
      },
    );
    response.assertStatus(200);
  }

  @override
  List<Task> update(List<Task> model) {
    if (index < 0 || index >= model.length) return model;
    return [
      for (var i = 0; i < model.length; i++)
        i == index
            ? model[i].copyWith(completed: !model[i].completed)
            : model[i],
    ];
  }

  @override
  Future<void> postcondition(List<Task> model, TaskSut sut) =>
      _expectMatchesModel(model, sut);

  @override
  String toString() => 'ToggleTask($index)';
}

class DeleteTaskCommand extends Command<List<Task>, TaskSut> {
  DeleteTaskCommand(this.index);

  final int index;

  @override
  Future<void> run(TaskSut sut) async {
    final tasks = await _fetchTasks(sut.$1);
    if (index < 0 || index >= tasks.length) return;
    final response = await sut.$1.delete(
      '/api/tasks/${tasks[index].id}',
      headers: authHeaders(),
    );
    response.assertStatus(204);
  }

  @override
  List<Task> update(List<Task> model) {
    if (index < 0 || index >= model.length) return model;
    return [...model]..removeAt(index);
  }

  @override
  Future<void> postcondition(List<Task> model, TaskSut sut) =>
      _expectMatchesModel(model, sut);

  @override
  String toString() => 'DeleteTask($index)';
}

class InvalidCreateCommand extends Command<List<Task>, TaskSut> {
  InvalidCreateCommand(this.title);

  final String title;

  @override
  Future<void> run(TaskSut sut) async {
    final response = await sut.$1.post(
      '/api/tasks',
      jsonEncode({'title': title}),
      headers: {
        ...authHeaders(),
        'content-type': ['application/json'],
      },
    );
    response.assertStatus(422);
  }

  @override
  List<Task> update(List<Task> model) => model;

  @override
  Future<void> postcondition(List<Task> model, TaskSut sut) =>
      _expectMatchesModel(model, sut);

  @override
  String toString() => 'InvalidCreate(${title.length} spaces)';
}

final _titleGen = Gen.string(minLength: 1, maxLength: 40).where(
  (s) => s.trim().isNotEmpty && s.codeUnits.every((c) => c >= 32 && c < 127),
);

void main() {
  test('random task command sequences match the model', () async {
    final result =
        await StatefulPropertyBuilder.create<List<Task>, TaskSut>(
              initialModel: () => <Task>[],
              setupSut: () async {
                final engine = testEngine();
                return (TestClient(RoutedRequestHandler(engine)), engine);
              },
              teardownSut: (sut) async {
                await sut.$1.close();
                await sut.$2.close();
              },
            )
            .withCommands(_titleGen.map(CreateTaskCommand.new))
            .withCommands(
              Gen.integer(min: 0, max: 3).map(ToggleTaskCommand.new),
            )
            .withCommands(
              Gen.integer(min: 0, max: 3).map(DeleteTaskCommand.new),
            )
            .withCommands(
              Gen.integer(
                min: 0,
                max: 4,
              ).map((n) => InvalidCreateCommand(' ' * n)),
            )
            .withConfig(
              StatefulPropertyConfig(
                numTests: 25,
                maxCommandSequenceLength: 12,
                random: Random(42),
              ),
            )
            .run();
    expect(result.success, isTrue, reason: result.report);
  });
}

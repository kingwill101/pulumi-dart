import 'package:pulumi/pulumi.dart' as pulumi;

/// The default value is Pool. If the pool is running Windows a value of Task should be specified if stricter isolation between tasks is required. For example, if the task mutates the registry in a way which could impact other tasks, or if certificates have been specified on the pool which should not be accessible by normal tasks but should be accessible by start tasks.
enum AutoUserScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  task("Task"),
  pool("Pool");

  static AutoUserScope fromValue(String value) => switch (value) {
    "Task" => .task,
    "Pool" => .pool,
    _ => throw ArgumentError('Unknown AutoUserScope value: $value'),
  };
}

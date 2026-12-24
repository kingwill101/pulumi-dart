import 'package:pulumi/pulumi.dart' as pulumi;

enum DependencyCondition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  succeeded("Succeeded"),
  failed("Failed"),
  skipped("Skipped"),
  completed("Completed");

  static DependencyCondition fromValue(String value) => switch (value) {
    "Succeeded" => .succeeded,
    "Failed" => .failed,
    "Skipped" => .skipped,
    "Completed" => .completed,
    _ => throw ArgumentError('Unknown DependencyCondition value: $value'),
  };
}

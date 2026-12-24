import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum SnapshotState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  completed("completed"),
  error("error"),
  pending("pending"),
  recoverable("recoverable"),
  recovering("recovering");

  static SnapshotState fromValue(String value) => switch (value) {
    "completed" => .completed,
    "error" => .error,
    "pending" => .pending,
    "recoverable" => .recoverable,
    "recovering" => .recovering,
    _ => throw ArgumentError('Unknown SnapshotState value: $value'),
  };
}

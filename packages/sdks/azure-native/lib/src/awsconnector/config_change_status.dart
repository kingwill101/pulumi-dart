import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ConfigChangeStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  applyingChanges("ApplyingChanges"),
  cancelled("Cancelled"),
  completed("Completed"),
  initializing("Initializing"),
  pending("Pending"),
  pendingUserInput("PendingUserInput"),
  validating("Validating"),
  validationFailed("ValidationFailed");

  static ConfigChangeStatus fromValue(String value) => switch (value) {
    "ApplyingChanges" => .applyingChanges,
    "Cancelled" => .cancelled,
    "Completed" => .completed,
    "Initializing" => .initializing,
    "Pending" => .pending,
    "PendingUserInput" => .pendingUserInput,
    "Validating" => .validating,
    "ValidationFailed" => .validationFailed,
    _ => throw ArgumentError('Unknown ConfigChangeStatus value: $value'),
  };
}

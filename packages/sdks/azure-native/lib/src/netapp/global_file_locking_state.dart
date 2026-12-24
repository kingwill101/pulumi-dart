import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag indicating whether the global file lock is enabled for the cache.
enum GlobalFileLockingState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static GlobalFileLockingState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown GlobalFileLockingState value: $value'),
  };
}
